// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:io';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/utils/tb_network_image.dart';

const _url = 'https://tb.example.com/api/images/tenant/logo.png';
const _key = 'user-1|$_url';
const _etag = '"v1"';

class _Response implements FileServiceResponse {
  _Response(this.statusCode, {this.eTag, this.body = const []});

  final List<int> body;

  @override
  final int statusCode;

  @override
  final String? eTag;

  @override
  Stream<List<int>> get content => Stream.value(body);

  @override
  int? get contentLength => body.length;

  /// A new file comes with `no-cache`, as tenant images do; a 304 has no
  /// `Cache-Control`, which the cache manager reads as 7 days.
  @override
  DateTime get validTill => statusCode == HttpStatus.notModified
      ? DateTime.now().add(const Duration(days: 7))
      : DateTime.now();

  @override
  String get fileExtension => '.png';
}

/// Answers each request with the next scripted reply and records the headers.
class _Server extends FileService {
  final replies = <FileServiceResponse Function()>[];
  final requests = <Map<String, String>>[];

  @override
  Future<FileServiceResponse> get(
    String url, {
    Map<String, String>? headers,
  }) async {
    requests.add({...?headers});
    return replies.removeAt(0)();
  }
}

void main() {
  late _Server server;
  late CacheManager manager;
  var managers = 0;

  setUp(() {
    server = _Server();
    final dir = Directory.systemTemp.createTempSync('tb_image_cache');
    addTearDown(() => dir.deleteSync(recursive: true));
    manager = CacheManager(
      Config(
        'tbImageCacheTest${managers++}',
        repo: JsonCacheInfoRepository.withFile(File('${dir.path}/cache.json')),
        fileSystem: MemoryCacheSystem(),
        fileService: TbImageFileService(server),
      ),
    );
  });

  /// One app run: a new [TbImageCache] over the same disk cache. Describes
  /// each file as it arrives, as `<source> <bytes>`: the cache deletes a
  /// replaced file once the new one is saved.
  Future<List<String>> run() => TbImageCache(manager)
      .load(_url, key: _key)
      .asyncMap(
        (info) async =>
            '${info.source.name} ${(await info.file.readAsBytes()).join(',')}',
      )
      .toList();

  Future<void> cacheFirstVersion() async {
    server.replies.add(() => _Response(200, eTag: _etag, body: [1, 2, 3]));
    await run();
  }

  test('a 304 shows the cached file and the next run asks again', () async {
    await cacheFirstVersion();
    server.replies
      ..add(() => _Response(304))
      ..add(() => _Response(304));

    final second = await run();
    await run();

    expect(second, ['Cache 1,2,3', 'Online 1,2,3']);
    expect(
      server.requests.skip(1).map((h) => h[HttpHeaders.ifNoneMatchHeader]),
      [_etag, _etag],
    );
  });

  test('a changed image replaces the cached one', () async {
    await cacheFirstVersion();
    server.replies.add(() => _Response(200, eTag: '"v2"', body: [4, 5]));

    expect(await run(), ['Cache 1,2,3', 'Online 4,5']);
  });

  test('without a connection the cached file is still shown', () async {
    await cacheFirstVersion();
    server.replies.add(() => throw const SocketException('offline'));

    expect(await run(), ['Cache 1,2,3']);
  });

  test('an expired session keeps the cached file', () async {
    await cacheFirstVersion();
    server.replies.add(() => _Response(401));

    expect(await run(), ['Cache 1,2,3']);
  });

  test('an image deleted on the server is dropped from the cache', () async {
    await cacheFirstVersion();
    server.replies.add(() => _Response(404));

    await expectLater(
      TbImageCache(manager).load(_url, key: _key),
      emitsInOrder([
        isA<FileInfo>(),
        emitsError(isA<HttpExceptionWithStatus>()),
      ]),
    );
    expect(await manager.getFileFromCache(_key), isNull);
  });

  test('without a connection and nothing cached the load fails', () async {
    server.replies.add(() => throw const SocketException('offline'));

    await expectLater(
      TbImageCache(manager).load(_url, key: _key),
      emitsError(isA<SocketException>()),
    );
  });
}
