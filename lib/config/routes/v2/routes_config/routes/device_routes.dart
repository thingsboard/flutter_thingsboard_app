// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/routes/v2/router_2.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/modules/device/presentation/view/device_details_page.dart';
import 'package:thingsboard_app/modules/device/presentation/view/devices_list_page.dart';
import 'package:thingsboard_app/modules/device/presentation/view/devices_main_page.dart';
import 'package:thingsboard_app/modules/device/presentation/view/devices_page.dart';

// Device management routes
final deviceRoutes = [
  GoRoute(
    path: DeviceRoutes.devices,
    builder: (context, state) {
      return const DevicesMainPage();
    },
    routes: [
      GoRoute(
        path: DeviceRoutes.deviceList,
        parentNavigatorKey: globalNavigatorKey,
        builder: (context, state) {
          final searchMode = state.uri.queryParameters['search'] == 'true';
          final deviceType = state.uri.queryParameters['deviceType'];
          final activeStr = state.uri.queryParameters['active'];
          final bool? active = activeStr != null ? activeStr == 'true' : null;

          return DevicesListPage(
            searchMode: searchMode,
            deviceType: deviceType,
            active: active,
            sort: EntitySortOption.fromName(state.uri.queryParameters['sort']),
          );
        },
      ),
    ],
  ),
  GoRoute(
    path: DeviceRoutes.deviceList,

    builder: (context, state) {
      final searchMode = state.uri.queryParameters['search'] == 'true';
      final deviceType = state.uri.queryParameters['deviceType'];
      final activeStr = state.uri.queryParameters['active'];
      final bool? active = activeStr != null ? activeStr == 'true' : null;

      return DevicesListPage(
        searchMode: searchMode,
        deviceType: deviceType,
        active: active,
        sort: EntitySortOption.fromName(state.uri.queryParameters['sort']),
      );
    },
  ),
  GoRoute(
    path: DeviceRoutes.devicesPage,
    builder: (context, state) {
      return const DevicesPage();
    },
  ),

  GoRoute(
    path: '${DeviceRoutes.device}/:id',
    builder: (context, state) {
      final id = state.pathParameters['id']!;

      return DeviceDetailsPage(id);
    },
  ),
];
