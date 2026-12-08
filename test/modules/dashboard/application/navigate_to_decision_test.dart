// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/navigate_to/navigate_to_decision.dart';
import 'package:thingsboard_app/modules/main/presentation/providers/navigation_helper.dart';
import 'package:thingsboard_app/utils/services/layouts/pages_layout.dart';

void main() {
  NavigateToDecision decide(
    Object? target, {
    String? homePath = '/home',
    List<String> tabPaths = const ['/home', '/alarms', '/devices'],
    bool Function(PageLayout page)? canOpen,
    bool Function(String path)? routeExists,
  }) {
    return decideNavigateTo(
      target,
      homePath: homePath,
      tabPaths: tabPaths,
      canOpen: canOpen ?? (_) => true,
      routeExists: routeExists ?? (_) => true,
    );
  }

  group('decideNavigateTo', () {
    test('HOME switches to the first page', () {
      final decision = decide({
        'type': 'HOME',
      }, homePath: '/dashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d');

      expect(decision, isA<SwitchToTab>());
      expect(
        (decision as SwitchToTab).path,
        '/dashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      );
    });

    test('HOME without a home page is an invalid target', () {
      expect(decide({'type': 'HOME'}, homePath: null), isA<InvalidTarget>());
    });

    test('a built-in page on the bottom bar switches to its tab', () {
      final decision = decide({'type': 'DEFAULT', 'id': 'ALARMS'});

      expect((decision as SwitchToTab).path, '/alarms');
    });

    test('a built-in page that is not a tab opens on top', () {
      final decision = decide({'type': 'DEFAULT', 'id': 'DEVICE_LIST'});

      expect((decision as OpenOnTop).path, '/deviceList');
    });

    test('a page the role cannot read is refused, even when not a tab', () {
      final decision = decide({
        'type': 'DEFAULT',
        'id': 'CUSTOMERS',
      }, canOpen: (page) => page.id != Pages.customers);

      expect(decision, isA<NoAccess>());
    });

    test('a built-in page id the app does not know is an invalid target', () {
      expect(
        decide({'type': 'DEFAULT', 'id': 'SOMETHING_NEW'}),
        isA<InvalidTarget>(),
      );
    });

    test('a dashboard in the layout switches to its tab', () {
      final decision = decide(
        {
          'type': 'DASHBOARD',
          'dashboardId': '0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
        },
        tabPaths: const [
          '/home',
          '/dashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
        ],
      );

      expect(
        (decision as SwitchToTab).path,
        '/dashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      );
    });

    test('a dashboard outside the layout opens on top', () {
      final decision = decide({
        'type': 'DASHBOARD',
        'dashboardId': '0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      });

      expect(
        (decision as OpenOnTop).path,
        '/dashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      );
    });

    test('a web view target opens its encoded url', () {
      final decision = decide({
        'type': 'WEB_VIEW',
        'url': 'https://thingsboard.io/docs',
      });

      expect(
        (decision as OpenOnTop).path,
        '/url/${Uri.encodeComponent('https://thingsboard.io/docs')}',
      );
    });

    test('an allowed custom path without a route in this app is invalid', () {
      final decision = decide({
        'type': 'CUSTOM',
        'path': '/liveTracking',
      }, routeExists: (path) => path != '/liveTracking');

      expect(decision, isA<InvalidTarget>());
    });

    test('a custom path to a built-in page opens on top', () {
      final decision = decide({'type': 'CUSTOM', 'path': '/notifications'});

      expect((decision as OpenOnTop).path, '/notifications');
    });

    test('a custom path to a built-in page that is a tab switches to it', () {
      final decision = decide({'type': 'CUSTOM', 'path': '/alarms'});

      expect((decision as SwitchToTab).path, '/alarms');
    });

    test('a custom path to a built-in page gets its role check', () {
      final decision = decide({
        'type': 'CUSTOM',
        'path': '/auditLogs',
      }, canOpen: (page) => page.id != Pages.audit_logs);

      expect(decision, isA<NoAccess>());
    });

    test('a custom dashboard path gets the dashboard check', () {
      final decision = decide({
        'type': 'CUSTOM',
        'path': '/dashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      });

      expect(
        (decision as OpenOnTop).path,
        '/dashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      );
      expect(decision.dashboardId, '0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d');
    });

    test('custom entity details get the role check of their list page', () {
      const target = {
        'type': 'CUSTOM',
        'path': '/device/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      };

      expect(
        (decide(target) as OpenOnTop).path,
        '/device/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      );
      expect(
        decide(target, canOpen: (page) => page.id != Pages.device_list),
        isA<NoAccess>(),
      );
    });

    test('a custom path keeps its query and its page role check', () {
      const target = {'type': 'CUSTOM', 'path': '/deviceList?active=true'};

      expect((decide(target) as OpenOnTop).path, '/deviceList?active=true');
      expect(
        decide(target, canOpen: (page) => page.id != Pages.device_list),
        isA<NoAccess>(),
      );
      expect(
        (decide(
          target,
          tabPaths: ['/home', '/deviceList?active=true'],
        ) as SwitchToTab).path,
        '/deviceList?active=true',
      );
    });

    test('a dashboard id that is not an id is refused', () {
      for (final id in ['../selectRegion', 'abc']) {
        expect(
          decide({'type': 'DASHBOARD', 'dashboardId': id}),
          isA<InvalidTarget>(),
        );
      }
    });

    test('a refused custom path names the paths that work', () {
      final decision = decide({'type': 'CUSTOM', 'path': '/alarmDetails/x'});

      final reason = (decision as InvalidTarget).reason;
      expect(reason, contains('/alarms/alarmDetails/<id>'));
      expect(reason, contains('/customers/customer/<id>'));
      expect(reason, contains('/notifications'));
    });

    test('a custom path to the profile opens on top', () {
      final decision = decide({'type': 'CUSTOM', 'path': '/profile'});

      expect((decision as OpenOnTop).path, '/profile');
    });

    for (final path in [
      '/nowhere',
      '/login',
      '/register',
      '/selectRegion',
      '/api/noauth/qr?host=evil.example&secret=x',
      '/dashboard',
      '/fullscreenDashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      '/auditLogDetails',
      '/espBleProvisioning',
      '/profile/changePassword',
      '/profile/edit',
      '/device/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d/extra',
      '/dashboard/..%2FselectRegion',
      '/device/..%2FselectRegion',
      '/device/not-an-id',
    ]) {
      test('custom path "$path" is refused', () {
        expect(decide({'type': 'CUSTOM', 'path': path}), isA<InvalidTarget>());
      });
    }

    test('a dashboard outside the layout carries its id for the check', () {
      final decision = decide({
        'type': 'DASHBOARD',
        'dashboardId': '0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      });

      expect(
        (decision as OpenOnTop).dashboardId,
        '0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      );
    });

    test('a built-in page opened on top carries no dashboard id', () {
      final decision = decide({'type': 'DEFAULT', 'id': 'DEVICE_LIST'});

      expect((decision as OpenOnTop).dashboardId, isNull);
    });

    test('a web view url without a scheme opens over https', () {
      final decision = decide({'type': 'WEB_VIEW', 'url': 'thingsboard.io'});

      expect(
        (decision as OpenOnTop).path,
        '/url/${Uri.encodeComponent('https://thingsboard.io')}',
      );
    });

    test(
      'a web view tab saved without a scheme is switched to, not reopened',
      () {
        final tab = NavigationHelper.getPath(
          const PageLayout(url: 'thingsboard.io/docs'),
        );

        for (final url in [
          'thingsboard.io/docs',
          'https://thingsboard.io/docs',
        ]) {
          final decision = decide(
            {'type': 'WEB_VIEW', 'url': url},
            tabPaths: ['/home', tab],
          );

          expect((decision as SwitchToTab).path, tab);
        }
      },
    );

    test(
      'a url without a scheme but with one in its query opens over https',
      () {
        const url = 'thingsboard.io/login?next=https://thingsboard.io/docs';
        final decision = decide({'type': 'WEB_VIEW', 'url': url});

        expect(
          (decision as OpenOnTop).path,
          '/url/${Uri.encodeComponent('https://$url')}',
        );
      },
    );

    test('a host with a port opens over https', () {
      final decision = decide({'type': 'WEB_VIEW', 'url': 'localhost:8080'});

      expect(
        (decision as OpenOnTop).path,
        '/url/${Uri.encodeComponent('https://localhost:8080')}',
      );
    });

    for (final url in [
      'not a url',
      'ftp://thingsboard.io',
      'https://',
      'javascript:alert(1)',
      'file:///etc/hosts',
    ]) {
      test('web view url "$url" is an invalid target', () {
        expect(decide({'type': 'WEB_VIEW', 'url': url}), isA<InvalidTarget>());
      });
      test('custom path "/url/$url" is an invalid target', () {
        expect(
          decide({'type': 'CUSTOM', 'path': '/url/$url'}),
          isA<InvalidTarget>(),
        );
      });
    }

    test('a custom web view path opens its url like a web view target', () {
      final decision = decide({
        'type': 'CUSTOM',
        'path': '/url/thingsboard.io/docs',
      });

      expect(
        (decision as OpenOnTop).path,
        '/url/${Uri.encodeComponent('https://thingsboard.io/docs')}',
      );
    });

    test('fields of another target type are ignored', () {
      const leftovers = {
        'url': 'javascript:alert(1)',
        'dashboardId': 'other',
        'path': '/alarms',
      };

      expect(
        (decide({
          'type': 'DASHBOARD',
          ...leftovers,
          'dashboardId': '0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
        }) as OpenOnTop).path,
        '/dashboard/0b8f2c3e-1d2a-4f5b-9c6d-7e8f9a0b1c2d',
      );
      expect(
        (decide({
          'type': 'CUSTOM',
          ...leftovers,
          'path': '/notifications',
        }) as OpenOnTop).path,
        '/notifications',
      );
      expect(
        (decide({
          'type': 'DEFAULT',
          ...leftovers,
          'id': 'DEVICE_LIST',
        }) as OpenOnTop).path,
        '/deviceList',
      );
    });

    for (final target in <Object?>[
      null,
      'HOME',
      {'type': 'SOMETHING'},
      {'type': 'DASHBOARD'},
      {'type': 'CUSTOM', 'path': 'no-slash'},
      {'type': 'WEB_VIEW', 'url': ' '},
    ]) {
      test('$target is an invalid target', () {
        expect(decide(target), isA<InvalidTarget>());
      });
    }
  });
}
