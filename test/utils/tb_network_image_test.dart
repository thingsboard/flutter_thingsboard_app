// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jovial_svg/jovial_svg.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/tb_network_image.dart';

import '../helpers/mock_image_cache.dart';

const _url = 'https://tb.example.com/api/images/tenant/logo.png';
const _key = 'user-1|$_url';
const _headers = {'X-Authorization': 'Bearer token'};

final _gif = base64.decode(
  'R0lGODlhAQABAAAAACH5BAEKAAEALAAAAAABAAEAAAICTAEAOw==',
);
const _svg =
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1 1"> '
    '<rect width="1" height="1"/></svg>';

final _files = MemoryCacheSystem();

Future<FileInfo> _fileInfo(
  String name, {
  List<int>? bytes,
  String? text,
  FileSource source = FileSource.Cache,
  int statusCode = 200,
}) async {
  final file = await _files.createFile(name);
  if (text != null) {
    await file.writeAsString(text);
  } else {
    await file.writeAsBytes(bytes ?? _gif);
  }
  return FileInfo(file, source, DateTime(2026), _url, statusCode: statusCode);
}

void main() {
  late MockCacheManager manager;
  late TbImageCache cache;

  setUp(() {
    manager = MockCacheManager();
    when(() => manager.getFileFromCache(any())).thenAnswer((_) async => null);
    cache = TbImageCache(manager);
  });

  void serve(Stream<FileResponse> Function() responses) {
    when(
      () => manager.getFileStream(
        any(),
        key: any(named: 'key'),
        headers: any(named: 'headers'),
      ),
    ).thenAnswer((_) => responses());
  }

  group('TbImageCache', () {
    test(
      'the first load returns the cached file, then the revalidated one',
      () async {
        final cached = await _fileInfo('a.png');
        final fresh = await _fileInfo('b.png', source: FileSource.Online);
        serve(
          () => Stream.fromIterable([
            cached,
            const DownloadProgress(_url, 10, 5),
            fresh,
          ]),
        );

        final files = await cache
            .load(_url, key: _key, headers: _headers)
            .toList();

        expect(files, [cached, fresh]);
        verify(() => manager.getFileStream(_url, key: _key, headers: _headers))
            .called(1);
      },
    );

    test(
      'a key loaded before is read from the disk without a request',
      () async {
        final cached = await _fileInfo('a.png', source: FileSource.Online);
        serve(() => Stream.value(cached));
        await cache.load(_url, key: _key).toList();
        when(() => manager.getFileFromCache(_key))
            .thenAnswer((_) async => cached);

        final files = await cache.load(_url, key: _key).toList();

        expect(files, [cached]);
        verify(
          () => manager.getFileStream(
            any(),
            key: any(named: 'key'),
            headers: any(named: 'headers'),
          ),
        ).called(1);
      },
    );

    test(
      'a key loaded before but gone from the disk is downloaded again',
      () async {
        final fresh = await _fileInfo('a.png', source: FileSource.Online);
        serve(() => Stream.value(fresh));
        await cache.load(_url, key: _key).toList();

        final files = await cache.load(_url, key: _key).toList();

        expect(files, [fresh]);
        verify(
          () => manager.getFileStream(
            any(),
            key: any(named: 'key'),
            headers: any(named: 'headers'),
          ),
        ).called(2);
      },
    );

    test('another key for the same URL is revalidated on its own', () async {
      final cached = await _fileInfo('a.png');
      serve(() => Stream.value(cached));
      await cache.load(_url, key: _key).toList();

      await cache.load(_url, key: 'user-2|$_url').toList();

      verify(() => manager.getFileStream(_url, key: 'user-2|$_url')).called(1);
    });

    test('a revalidation the server did not answer is tried again', () async {
      final cached = await _fileInfo('a.png');
      serve(() => Stream.value(cached));
      await cache.load(_url, key: _key).toList();

      await cache.load(_url, key: _key).toList();

      verify(
        () => manager.getFileStream(
          any(),
          key: any(named: 'key'),
          headers: any(named: 'headers'),
        ),
      ).called(2);
      verifyNever(() => manager.getFileFromCache(any()));
    });

    test('clear empties the disk and forgets what the run loaded', () async {
      final fresh = await _fileInfo('a.png', source: FileSource.Online);
      serve(() => Stream.value(fresh));
      when(manager.emptyCache).thenAnswer((_) async {});
      await cache.load(_url, key: _key).toList();

      await cache.clear();
      expect(cache.lastFile(_key), isNull);
      await cache.load(_url, key: _key).toList();

      verify(manager.emptyCache).called(1);
      verifyNever(() => manager.getFileFromCache(any()));
      verify(
        () => manager.getFileStream(
          any(),
          key: any(named: 'key'),
          headers: any(named: 'headers'),
        ),
      ).called(2);
    });

    test('clear deletes the cache folder with files it no longer tracks', () {
      final folder = Directory.systemTemp.createTempSync('tb_image_cache');
      addTearDown(() {
        if (folder.existsSync()) folder.deleteSync(recursive: true);
      });
      File('${folder.path}/untracked.png').writeAsBytesSync(_gif);
      when(manager.emptyCache).thenAnswer((_) async {});

      return TbImageCache(
        manager,
        folder: () async => folder,
      ).clear().then((_) => expect(folder.existsSync(), isFalse));
    });

    test('remembers the last file it returned until a load fails', () async {
      final fresh = await _fileInfo('a.png', source: FileSource.Online);
      serve(() => Stream.value(fresh));
      await cache.load(_url, key: _key).toList();

      expect(cache.lastFile(_key)?.path, fresh.file.path);

      when(() => manager.getFileFromCache(_key)).thenAnswer((_) async => null);
      serve(() => Stream.error(const HttpExceptionWithStatus(404, 'gone')));
      await expectLater(
        cache.load(_url, key: _key),
        emitsError(isA<HttpExceptionWithStatus>()),
      );

      expect(cache.lastFile(_key), isNull);
    });
  });

  group('TbNetworkImage', () {
    setUp(() {
      getIt.registerSingleton(cache);
      addTearDown(() => getIt.unregister<TbImageCache>());
    });

    /// Pumps the image and returns the controller that feeds its load.
    Future<StreamController<FileResponse>> pumpImage(
      WidgetTester tester, {
      String key = _key,
    }) async {
      final responses = StreamController<FileResponse>();
      addTearDown(responses.close);
      serve(() => responses.stream);
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: TbNetworkImage(
              url: _url,
              cacheKey: key,
              headers: _headers,
              width: 64,
              height: 64,
              errorBuilder: (_) => const Text('no image'),
            ),
          ),
        ),
      );
      return responses;
    }

    /// Feeds [response] to the image and draws the frame it causes: the event
    /// lands after the first pump's frame, so a second pump draws it.
    Future<void> deliver(
      WidgetTester tester,
      StreamController<FileResponse> responses,
      FileResponse response,
    ) async {
      responses.add(response);
      await tester.pump();
      await tester.pump();
    }

    String? shownFile(WidgetTester tester) {
      final image = tester.widget<Image>(find.byType(Image)).image;
      return image is FileImage ? image.file.path : null;
    }

    testWidgets('loads the image with the key and headers it was given', (
      tester,
    ) async {
      await pumpImage(tester);

      verify(() => manager.getFileStream(_url, key: _key, headers: _headers))
          .called(1);
    });

    testWidgets('a raster file is drawn as an image', (tester) async {
      final responses = await pumpImage(tester);
      final info = await tester.runAsync(() => _fileInfo('a.png'));
      await deliver(tester, responses, info!);

      expect(shownFile(tester), info.file.path);
    });

    testWidgets('a file the server sent as SVG is drawn as SVG', (
      tester,
    ) async {
      final responses = await pumpImage(tester);
      final info = await tester.runAsync(() => _fileInfo('a.svg', text: _svg));
      await deliver(tester, responses, info!);

      expect(
        find.byWidgetPredicate((widget) => widget is ScalableImageWidget),
        findsWidgets,
      );
      expect(find.byType(Image), findsNothing);
    });

    testWidgets('a changed image replaces the cached one', (tester) async {
      final responses = await pumpImage(tester);
      final cached = await tester.runAsync(() => _fileInfo('a.png'));
      final fresh = await tester.runAsync(
        () => _fileInfo('b.png', source: FileSource.Online),
      );
      await deliver(tester, responses, cached!);
      await deliver(tester, responses, fresh!);

      expect(shownFile(tester), fresh.file.path);
    });

    testWidgets('an unchanged image keeps the cached one', (tester) async {
      final responses = await pumpImage(tester);
      final cached = await tester.runAsync(() => _fileInfo('a.png'));
      await deliver(tester, responses, cached!);
      final shown = tester.widget<Image>(find.byType(Image)).image;
      await deliver(
        tester,
        responses,
        FileInfo(
          cached.file,
          FileSource.Online,
          DateTime(2026),
          _url,
          statusCode: 304,
        ),
      );

      expect(tester.widget<Image>(find.byType(Image)).image, same(shown));
    });

    testWidgets('a failed load shows the error widget', (tester) async {
      final responses = await pumpImage(tester);
      responses.addError(const HttpExceptionWithStatus(404, 'Not found'));
      await tester.pump();

      expect(find.text('no image'), findsOneWidget);
    });

    testWidgets('nothing is drawn while the image loads', (tester) async {
      await pumpImage(tester);

      expect(find.byType(Image), findsNothing);
      expect(find.text('no image'), findsNothing);
      expect(tester.getSize(find.byType(TbNetworkImage)), const Size(64, 64));
    });

    testWidgets('an image shown before is drawn on its first frame', (
      tester,
    ) async {
      final responses = await pumpImage(tester);
      final info = await tester.runAsync(() => _fileInfo('a.png'));
      await deliver(tester, responses, info!);
      await tester.pumpWidget(const SizedBox());

      await pumpImage(tester);

      expect(shownFile(tester), info.file.path);
    });

    testWidgets('a file that fails to decode as a raster is drawn as SVG', (
      tester,
    ) async {
      final responses = await pumpImage(tester);
      final info = await tester.runAsync(() => _fileInfo('a.png', text: _svg));
      await deliver(tester, responses, info!);
      final image = tester.widget<Image>(find.byType(Image));

      final fallback = image.errorBuilder!(
        tester.element(find.byType(Image)),
        Exception('Invalid image data'),
        null,
      );

      expect((fallback as SizedBox).child, isA<ScalableImageWidget>());
      verify(
        () => manager.getFileStream(
          any(),
          key: any(named: 'key'),
          headers: any(named: 'headers'),
        ),
      ).called(1);
    });

    testWidgets('a new key loads its own image instead of the old one', (
      tester,
    ) async {
      final responses = await pumpImage(tester);
      final info = await tester.runAsync(() => _fileInfo('a.png'));
      await deliver(tester, responses, info!);

      await pumpImage(tester, key: 'user-2|$_url');

      verify(
        () =>
            manager.getFileStream(_url, key: 'user-2|$_url', headers: _headers),
      ).called(1);
      expect(find.byType(Image), findsNothing);
      expect(find.text('no image'), findsNothing);
    });

    testWidgets('a new key after a failed load shows the empty box again', (
      tester,
    ) async {
      final responses = await pumpImage(tester);
      responses.addError(const HttpExceptionWithStatus(404, 'Not found'));
      await tester.pump();

      await pumpImage(tester, key: 'user-2|$_url');

      expect(find.text('no image'), findsNothing);
      expect(tester.getSize(find.byType(TbNetworkImage)), const Size(64, 64));
    });

    testWidgets('an SVG shown before is drawn on its first frame', (
      tester,
    ) async {
      Finder svgWidgets() =>
          find.byWidgetPredicate((widget) => widget is ScalableImageWidget);
      final responses = await pumpImage(tester);
      final info = await tester.runAsync(() => _fileInfo('c.svg', text: _svg));
      await deliver(tester, responses, info!);
      expect(svgWidgets(), findsNWidgets(2));
      await tester.pumpWidget(const SizedBox());

      await pumpImage(tester);

      expect(svgWidgets(), findsNWidgets(2));
    });
  });
}
