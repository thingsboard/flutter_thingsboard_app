// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/tb_network_image.dart';

class MockCacheManager extends Mock implements BaseCacheManager {}

/// Registers a [TbImageCache] with a mock manager in the locator until the
/// current test ends. Unless the test stubs it otherwise, nothing is cached
/// and downloads end without a file.
MockCacheManager useMockImageCache() {
  final manager = MockCacheManager();
  when(
    () => manager.getFileStream(
      any(),
      key: any(named: 'key'),
      headers: any(named: 'headers'),
    ),
  ).thenAnswer((_) => const Stream.empty());
  when(() => manager.getFileFromCache(any())).thenAnswer((_) async => null);
  getIt.registerSingleton(TbImageCache(manager));
  addTearDown(() {
    if (getIt.isRegistered<TbImageCache>()) {
      getIt.unregister<TbImageCache>();
    }
  });
  return manager;
}
