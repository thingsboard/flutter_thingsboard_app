// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:jovial_svg/jovial_svg.dart';
import 'package:path_provider/path_provider.dart';
import 'package:thingsboard_app/locator.dart';

/// Keeps network images on disk with their ETag.
///
/// A cached image is returned at once. Once its `max-age` has passed (at once
/// for `no-cache`, the server's default) it is revalidated with
/// `If-None-Match`. Loads that start while that request is running share its
/// answer. Once a new file or a 304 has arrived for a key, later loads of it
/// read the disk only until the app restarts or [clear] runs. Anything else,
/// such as no connection or an error status, is asked again on the next load.
class TbImageCache {
  /// [folder] is where the files are kept; [clear] deletes it when given.
  TbImageCache(this._manager, {this._folder});

  /// The app's cache, in its own folder; files unused for 30 days are dropped.
  TbImageCache.disk()
    : this(
        CacheManager(
          Config(
            _cacheKey,
            stalePeriod: const Duration(days: 30),
            maxNrOfCacheObjects: 500,
            fileService: TbImageFileService(),
          ),
        ),
        folder: () async =>
            Directory('${(await getTemporaryDirectory()).path}/$_cacheKey'),
      );

  static const _cacheKey = 'tbImageCache';

  final BaseCacheManager _manager;
  final Future<Directory> Function()? _folder;
  final _revalidated = <String>{};
  final _lastFiles = <String, File>{};

  /// The file [load] last returned for [key] while the app runs, so an image
  /// can be drawn on its first frame without waiting for the disk.
  File? lastFile(String key) => _lastFiles[key];

  /// Removes every cached image from disk and forgets what this run loaded.
  Future<void> clear() async {
    _revalidated.clear();
    _lastFiles.clear();
    await _manager.emptyCache();
    // A download that finished after an earlier clear can leave a file the
    // cache manager no longer tracks, so emptyCache would not delete it.
    final folder = await _folder?.call();
    if (folder != null && await folder.exists()) {
      await folder.delete(recursive: true);
    }
  }

  /// The cached file, if there is one, then the file the server returned when
  /// it was revalidated.
  ///
  /// Fails when nothing is cached and the download fails, or when the server
  /// answers 404 for a cached file.
  Stream<FileInfo> load(
    String url, {
    required String key,
    Map<String, String>? headers,
  }) async* {
    if (_revalidated.contains(key)) {
      final cached = await _manager.getFileFromCache(key);
      if (cached != null) {
        _lastFiles[key] = cached.file;
        yield cached;
        return;
      }
    }
    var answered = false;
    try {
      await for (final response in _manager.getFileStream(
        url,
        key: key,
        headers: headers,
      )) {
        if (response is FileInfo) {
          answered |= response.source == FileSource.Online;
          _lastFiles[key] = response.file;
          yield response;
        }
      }
    } catch (_) {
      _lastFiles.remove(key);
      rethrow;
    } finally {
      if (answered) {
        _revalidated.add(key);
      }
    }
  }
}

/// Downloads for [TbImageCache]: a 304 leaves the cached file stale, so it is
/// revalidated again on the next run.
///
/// The server sends 304 without `Cache-Control`, and the cache manager reads a
/// missing header as fresh for 7 days.
class TbImageFileService extends FileService {
  TbImageFileService([FileService? http]) : _http = http ?? HttpFileService();

  final FileService _http;

  @override
  Future<FileServiceResponse> get(
    String url, {
    Map<String, String>? headers,
  }) async {
    final response = await _http.get(url, headers: headers);
    return response.statusCode == HttpStatus.notModified
        ? _StaleResponse(response)
        : response;
  }
}

class _StaleResponse implements FileServiceResponse {
  _StaleResponse(this._response);

  final FileServiceResponse _response;

  @override
  Stream<List<int>> get content => _response.content;

  @override
  int? get contentLength => _response.contentLength;

  @override
  int get statusCode => _response.statusCode;

  @override
  DateTime get validTill => DateTime.now();

  @override
  String? get eTag => _response.eTag;

  @override
  String get fileExtension => _response.fileExtension;
}

/// An image from [url], loaded through [TbImageCache].
///
/// A file the server sent as `image/svg+xml` is drawn as SVG; any other file is
/// decoded as a raster image first and drawn as SVG if that fails.
class TbNetworkImage extends StatefulWidget {
  const TbNetworkImage({
    required this.url,
    required this.errorBuilder,
    this.cacheKey,
    this.headers,
    this.color,
    this.width,
    this.height,
    this.semanticLabel,
    super.key,
  });

  final String url;

  /// Names the cached file; defaults to [url]. Must change with anything else
  /// the response depends on, such as the signed-in user.
  final String? cacheKey;

  final Map<String, String>? headers;
  final Color? color;
  final double? width;
  final double? height;
  final String? semanticLabel;
  final WidgetBuilder errorBuilder;

  @override
  State<TbNetworkImage> createState() => _TbNetworkImageState();
}

class _TbNetworkImageState extends State<TbNetworkImage> {
  StreamSubscription<FileInfo>? _subscription;
  File? _file;
  bool _failed = false;

  String _keyOf(TbNetworkImage widget) => widget.cacheKey ?? widget.url;

  TbImageCache get _cache => getIt<TbImageCache>();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(TbNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url || _keyOf(oldWidget) != _keyOf(widget)) {
      _failed = false;
      _load();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _load() {
    _subscription?.cancel();
    _file = _cache.lastFile(_keyOf(widget));
    _subscription = _cache
        .load(widget.url, key: _keyOf(widget), headers: widget.headers)
        .listen((info) {
          if (info.file.path != _file?.path) {
            setState(() {
              _file = info.file;
              _failed = false;
            });
          }
        }, onError: (Object _) => setState(() => _failed = true));
  }

  @override
  Widget build(BuildContext context) {
    final file = _file;
    if (_failed) {
      return widget.errorBuilder(context);
    }
    if (file == null) {
      return SizedBox(width: widget.width, height: widget.height);
    }
    if (file.path.toLowerCase().endsWith('.svg')) {
      return _svg(file);
    }
    return Image(
      image: FileImage(file),
      color: widget.color,
      width: widget.width,
      height: widget.height,
      semanticLabel: widget.semanticLabel,
      gaplessPlayback: true,
      errorBuilder: (context, error, stackTrace) => _svg(file),
    );
  }

  Widget _svg(File file) => tbSvgImage(
    ScalableImageSource.fromSvgFile(file.path, file.readAsString),
    onError: widget.errorBuilder,
    color: widget.color,
    width: widget.width,
    height: widget.height,
  );
}

final _svgCache = ScalableImageCache(size: 50);

/// An SVG from [source], tinted with [color] and sized like an [Image].
///
/// Parsed images are kept in a shared cache, so an SVG shown before is drawn
/// on its first frame.
Widget tbSvgImage(
  ScalableImageSource source, {
  required WidgetBuilder onError,
  Color? color,
  double? width,
  double? height,
}) {
  Widget image = ScalableImageWidget.fromSISource(
    si: source,
    cache: _svgCache,
    onError: onError,
  );
  if (color != null) {
    image = ColorFiltered(
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      child: image,
    );
  }
  if (width != null || height != null) {
    image = SizedBox(width: width, height: height, child: image);
  }
  return image;
}
