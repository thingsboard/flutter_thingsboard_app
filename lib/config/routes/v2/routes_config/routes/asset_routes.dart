// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/modules/asset/presentation/view/asset_details_page.dart';
import 'package:thingsboard_app/modules/asset/presentation/view/assets_page.dart';

// Asset management routes
final assetRoutes = [
  GoRoute(
    path: AssetRoutes.assets,
    builder: (context, state) {
      final searchMode = state.uri.queryParameters['search'] == 'true';
      return AssetsPage(
        searchMode: searchMode,
        assetType: state.uri.queryParameters['assetType'],
        sort: EntitySortOption.fromName(state.uri.queryParameters['sort']),
      );
    },
  ),
  GoRoute(
    path: '${AssetRoutes.asset}/:id',
    builder: (context, state) {
      final id = state.pathParameters['id']!;

      return AssetDetailsPage(id);
    },
  ),
];
