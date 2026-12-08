// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

final _importDirective = RegExp(r'^\s*(import|export)\s', multiLine: true);
final _routeListImport = RegExp(
  r'''^\s*import\s+'package:thingsboard_app/config/routes/v2/routes_config/''',
  multiLine: true,
);

void main() {
  test('route_paths.dart has no imports', () {
    final source = File('lib/config/routes/v2/route_paths.dart')
        .readAsStringSync();

    expect(_importDirective.hasMatch(source), isFalse);
  });

  test('only the router imports the route lists', () {
    final importers = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .map((f) => f.path.replaceAll(r'\', '/'))
        .where(
          (path) => !path.startsWith('lib/config/routes/v2/routes_config/'),
        )
        .where(
          (path) => _routeListImport.hasMatch(File(path).readAsStringSync()),
        )
        .toList();

    expect(importers, ['lib/config/routes/v2/router_2.dart']);
  });
}
