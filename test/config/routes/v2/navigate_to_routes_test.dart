// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/router_2.dart';
import 'package:thingsboard_app/config/routes/v2/routes_config/routes.dart';
import 'package:thingsboard_app/config/routes/v2/routes_config/routes/audit_log_routes.dart';
import 'package:thingsboard_app/config/routes/v2/routes_config/routes/dashboard_routes.dart';
import 'package:thingsboard_app/config/routes/v2/routes_config/routes/home_routes.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/actions/navigate_to_action.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/navigate_to/navigate_to_decision.dart';
import 'package:thingsboard_app/modules/main/presentation/providers/navigation_helper.dart';
import 'package:thingsboard_app/utils/services/layouts/pages_layout.dart';

void main() {
  group('navigate-to custom paths against the app routes', () {
    late GoRouter router;

    setUp(() {
      router = GoRouter(navigatorKey: globalNavigatorKey, routes: getRoutes());
      addTearDown(router.dispose);
    });

    RouteMatchList match(String path) =>
        router.configuration.findMatch(Uri.parse(path));

    String? pathOf(NavigateToDecision decision) => switch (decision) {
      SwitchToTab(:final path) => path,
      OpenOnTop(:final path) => path,
      _ => null,
    };

    final allowed = [
      for (final page in Pages.values)
        if (page != Pages.undefined)
          NavigationHelper.getPath(PageLayout(id: page)),
      '/profile',
      '/dashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      '/alarms/alarmDetails/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      '/device/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      '/asset/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      '/customers/customer/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      '/url/https://thingsboard.io/docs',
    ];

    for (final path in allowed) {
      test('$path opens a route that needs no extra', () {
        final decision = decideNavigateTo(
          {'type': 'CUSTOM', 'path': path},
          homePath: '/home',
          tabPaths: const [],
          canOpen: (_) => true,
          routeExists: (path) => appHasRoute(router, path),
        );

        final opened = pathOf(decision);
        expect(opened, isNotNull, reason: '$decision');
        expect(match(opened!).last.route.redirect, isNull);
      });
    }
  });

  group('routes that need extra', () {
    late GoRouter router;

    Future<void> pumpRouter(WidgetTester tester) async {
      router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (_, _) => const Text('start')),
          GoRoute(path: HomeRoutes.home, builder: (_, _) => const Text('home')),
          ...dashboardRoutes,
          ...auditLogRoutes,
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    }

    for (final path in [
      DashboardRoutes.dashboard,
      AuditLogRoutes.auditLogDetais,
    ]) {
      testWidgets('$path opened by a bare path leads home', (tester) async {
        await pumpRouter(tester);

        router.go(path);
        await tester.pumpAndSettle();

        expect(router.routerDelegate.currentConfiguration.uri.path, '/home');
        expect(find.text('home'), findsOneWidget);
      });
    }
  });
}
