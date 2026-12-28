// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/routes/v2/router_2.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/modules/customer/presentation/view/customer_details_page.dart';
import 'package:thingsboard_app/modules/customer/presentation/view/customers_page.dart';

// Customer management routes
final customerRoutes = [
  GoRoute(
    path: CustomerRoutes.customers,
    builder: (context, state) {
      final searchMode = state.uri.queryParameters['search'] == 'true';

      return CustomersPage(
        searchMode: searchMode,
        sort: EntitySortOption.fromName(state.uri.queryParameters['sort']),
      );
    },
    routes: [
      GoRoute(
        parentNavigatorKey: globalNavigatorKey,
        path: '${CustomerRoutes.customer}/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;

          return CustomerDetailsPage(id);
        },
      ),
    ],
  ),
];
