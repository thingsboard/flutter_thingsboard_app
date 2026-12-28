// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/routes/v2/routes_config/routes/home_routes.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/dashboard/domain/entites/dashboard_arguments.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/view/dashboards_page.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/view/fullscreen_dashboard_page.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/view/single_dashboard_view.dart';

// Dashboard routes
final dashboardRoutes = [
  GoRoute(
    path: DashboardRoutes.dashboards,
    builder: (context, state) => DashboardsPage(
      title: S.of(context).dashboards(2),
      searchButton: true,
      searchMode: state.uri.queryParameters['search'] == 'true',
      sort: EntitySortOption.fromName(
        state.uri.queryParameters['sort'],
        EntitySortOption.dashboardOptions,
      ),
    ),
  ),

  GoRoute(
    path: DashboardRoutes.dashboard,
    redirect: requireExtra<DashboardArgumentsEntity>(),
    builder: (context, state) {
      final args = state.extra! as DashboardArgumentsEntity;

      return SingleDashboardView(
        id: args.id,
        title: args.title,
        state: args.state,
        hideToolbar: args.hideToolbar,
      );
    },
  ),

  GoRoute(
    path: '${DashboardRoutes.dashboard}/:id',
    builder: (context, state) {
      final id = state.pathParameters['id']!;

      return SingleDashboardView(id: id);
    },
  ),

  GoRoute(
    path: '${DashboardRoutes.fullscreenDashboard}/:id',
    builder: (context, state) {
      final id = state.pathParameters['id']!;

      return FullscreenDashboardPage(id);
    },
  ),
];
