// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/auth/login/models/login_state.dart';
import 'package:thingsboard_app/core/auth/login/models/mobile_basic_info.dart';
import 'package:thingsboard_app/core/auth/login/provider/login_provider.dart';
import 'package:thingsboard_app/core/logger/tb_logger.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/main/domain/models/navigation_item_data.dart';
import 'package:thingsboard_app/modules/main/domain/models/navigation_state.dart';
import 'package:thingsboard_app/modules/main/presentation/providers/navigation_helper.dart';
import 'package:thingsboard_app/modules/main/presentation/providers/navigation_provider.dart';
import 'package:thingsboard_app/utils/services/device_info/i_device_info_service.dart';
import 'package:thingsboard_app/utils/services/layouts/pages_layout.dart';
import 'package:thingsboard_app/utils/services/overlay_service/i_overlay_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

import '../../../../helpers/test_dependencies.dart';
import 'navigation_test_utils.dart';

class FakeLogin extends Login {
  FakeLogin(this.loginState);

  final LoginState loginState;

  @override
  LoginState build() => loginState;
}

List<String> pathsOf(List<NavigationItemData> items) =>
    items.map((e) => e.path).toList();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    getIt
      ..registerLazySingleton<IOverlayService>(() => MockOverlayService())
      ..registerLazySingleton<TbLogger>(() => MockTbLogger())
      ..registerLazySingleton<IDeviceInfoService>(
        () => MockDeviceInfoService(),
      );
    addTearDown(getIt.reset);
  });

  ProviderContainer containerFor(FakeLogin fakeLogin) {
    final container = ProviderContainer(
      overrides: [loginProvider.overrideWith(() => fakeLogin)],
    );
    addTearDown(container.dispose);
    return container;
  }

  NavigationState navigationFor(LoginState login) {
    final container = containerFor(FakeLogin(login));
    final navigation = container.listen(navigationProvider, (_, _) {});
    container.read(navigationProvider.notifier).resolveHomePath();
    return navigation.read();
  }

  test('the tabs follow the screen size at once', () {
    final container = containerFor(FakeLogin(fullAccessTenantAdmin));
    final navigation = container.listen(navigationProvider, (_, _) {});
    final notifier = container.read(navigationProvider.notifier)
      ..resolveHomePath();

    notifier.setScreenSize(const Size(874, 402));
    expect(pathsOf(navigation.read().bottomBarPages), [
      '/home',
      '/alarms',
      '/devices',
      '/customers',
      '/assets',
      '/more',
    ]);

    notifier.setScreenSize(const Size(402, 874));
    expect(pathsOf(navigation.read().bottomBarPages), [
      '/home',
      '/alarms',
      '/devices',
      '/more',
    ]);
  });

  group('Navigation default layout', () {
    test('sysadmin without a mobile bundle gets the allowlisted pages', () {
      expect(
        pathsOf(navigationFor(loginAs(Authority.SYS_ADMIN)).bottomBarPages),
        [
          '/home',
          '/notifications',
          '/auditLogs',
          ProfileRoutes.fullscreenProfile,
        ],
      );
    });

    test('sysadmin default layout lists every page the allowlist admits', () {
      final sysAdmin = loginAs(Authority.SYS_ADMIN);
      final allowedPages = {
        for (final id in Pages.values)
          if (id != Pages.undefined &&
              NavigationHelper.isPageVisible(PageLayout(id: id), sysAdmin))
            id.name,
      };
      final navigation = navigationFor(sysAdmin);

      final layoutPages = {
        for (final item in [
          ...navigation.bottomBarPages,
          ...navigation.morePages,
        ])
          if (item.id != null) item.id!,
      };

      expect(layoutPages, allowedPages);
    });

    test('tenant admin without a mobile bundle keeps the tenant pages', () {
      expect(pathsOf(navigationFor(fullAccessTenantAdmin).bottomBarPages), [
        '/home',
        '/alarms',
        '/devices',
        '/more',
      ]);
    });
  });

  test('sysadmin bundle keeps the allowlisted, web view and path pages', () {
    final sysAdmin = loginAs(Authority.SYS_ADMIN).copyWith(
      mobileLoginInfo: const MobileBasicInfo(
        pages: [
          PageLayout(id: Pages.home),
          PageLayout(id: Pages.alarms),
          PageLayout(
            id: Pages.undefined,
            label: 'Dashboard',
            dashboardId: 'dash-1',
          ),
          PageLayout(id: Pages.devices),
          PageLayout(id: Pages.notifications),
          PageLayout(id: Pages.customers),
          PageLayout(
            id: Pages.undefined,
            label: 'Web',
            url: 'https://example.com',
          ),
          PageLayout(id: Pages.assets),
          PageLayout(id: Pages.audit_logs),
          PageLayout(id: Pages.undefined, label: 'Path', path: '/profile'),
        ],
      ),
    );

    final navigation = navigationFor(sysAdmin);

    expect(pathsOf(navigation.bottomBarPages), [
      '/home',
      '/notifications',
      '/url/${Uri.encodeComponent('https://example.com')}',
      '/more',
    ]);
    expect(pathsOf(navigation.morePages), ['/auditLogs', '/profile']);
  });

  group('Unread notifications badge', () {
    NavigationItemData moreItem(NavigationState navigation) =>
        navigation.bottomBarPages.last;

    test('goes to More when Notifications is one of its pages', () {
      final navigation = navigationFor(fullAccessTenantAdmin);

      expect(
        navigation.morePages.map((e) => e.path),
        contains('/notifications'),
      );
      expect(moreItem(navigation).path, MoreRoutes.more);
      expect(moreItem(navigation).showNotificationBadge, isTrue);
    });

    test('stays on Notifications when it is in the bottom bar', () {
      final navigation = navigationFor(
        fullAccessTenantAdmin.copyWith(
          mobileLoginInfo: const MobileBasicInfo(
            pages: [
              PageLayout(id: Pages.home),
              PageLayout(id: Pages.notifications),
              PageLayout(id: Pages.alarms),
              PageLayout(id: Pages.devices),
              PageLayout(id: Pages.assets),
            ],
          ),
        ),
      );

      final notifications = navigation.bottomBarPages.singleWhere(
        (e) => e.path == '/notifications',
      );
      expect(notifications.showNotificationBadge, isTrue);
      expect(moreItem(navigation).path, MoreRoutes.more);
      expect(moreItem(navigation).showNotificationBadge, isFalse);
    });
  });
}
