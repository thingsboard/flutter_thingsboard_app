// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart' hide Router;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/v2/router_2.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/providers/dashboard_full_screen_provider.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_full_screen.dart';

class _TestRouter extends Router {
  _TestRouter(this.router);

  final GoRouter router;

  @override
  GoRouter build() => router;
}

final _showArea = ValueNotifier(true);

Widget _dashboard() => Scaffold(
  body: ValueListenableBuilder(
    valueListenable: _showArea,
    builder: (_, show, _) => show
        ? const DashboardFullScreenArea(child: Text('dashboard'))
        : const Text('no dashboard'),
  ),
);

Widget _other() => const Scaffold(body: Text('other'));

void main() {
  late GoRouter router;
  late ProviderContainer container;

  bool fullScreen() => container.read(dashboardFullScreenProvider);

  Future<void> pumpApp(WidgetTester tester, List<RouteBase> routes) async {
    _showArea.value = true;
    router = GoRouter(initialLocation: '/dashboard', routes: routes);
    container = ProviderContainer(
      overrides: [routerProvider.overrideWith(() => _TestRouter(router))],
    );
    addTearDown(container.dispose);
    addTearDown(router.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          localizationsDelegates: const [S.delegate],
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    container.read(dashboardFullScreenProvider.notifier).enter();
    await tester.pump();
    expect(fullScreen(), isTrue);
  }

  final routes = [
    GoRoute(path: '/dashboard', builder: (_, _) => _dashboard()),
    GoRoute(path: '/other', builder: (_, _) => _other()),
  ];

  testWidgets('a page opened on top leaves full screen', (tester) async {
    await pumpApp(tester, routes);

    router.push('/other');
    await tester.pumpAndSettle();

    expect(find.text('other'), findsOneWidget);
    expect(fullScreen(), isFalse);
  });

  testWidgets('a page opened inside a shell route leaves full screen', (
    tester,
  ) async {
    await pumpApp(tester, [
      ShellRoute(
        builder: (_, _, child) => child,
        routes: [
          GoRoute(path: '/dashboard', builder: (_, _) => _dashboard()),
          GoRoute(path: '/other', builder: (_, _) => _other()),
        ],
      ),
    ]);

    router.push('/other');
    await tester.pumpAndSettle();

    expect(fullScreen(), isFalse);
  });

  testWidgets('leaving the dashboard page leaves full screen', (tester) async {
    await pumpApp(tester, routes);

    router.go('/other');
    await tester.pumpAndSettle();

    expect(find.text('dashboard'), findsNothing);
    expect(fullScreen(), isFalse);
  });

  testWidgets('the dashboard going away without a route change leaves full '
      'screen', (tester) async {
    await pumpApp(tester, routes);

    _showArea.value = false;
    await tester.pumpAndSettle();

    expect(find.text('no dashboard'), findsOneWidget);
    expect(fullScreen(), isFalse);
  });

  testWidgets('a route change that keeps the same page keeps full screen', (
    tester,
  ) async {
    await pumpApp(tester, routes);

    router.go('/dashboard?tab=1');
    await tester.pumpAndSettle();

    expect(find.text('dashboard'), findsOneWidget);
    expect(fullScreen(), isTrue);
  });
}
