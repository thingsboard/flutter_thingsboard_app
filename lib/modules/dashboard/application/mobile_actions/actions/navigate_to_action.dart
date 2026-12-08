// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/widgets.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/routes/v2/router_2.dart';
import 'package:thingsboard_app/core/auth/login/provider/login_provider.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/application/can_open_dashboard.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/mobile_action.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/navigate_to/navigate_to_decision.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/results/navigation_result.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/widget_mobile_action_result.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/widget_mobile_action_type.dart';
import 'package:thingsboard_app/modules/main/presentation/providers/navigation_helper.dart';
import 'package:thingsboard_app/modules/main/presentation/providers/navigation_provider.dart';

/// Opens an app page from a dashboard widget: switches to it when it is a tab,
/// otherwise opens it on top of the current page.
class NavigateToAction extends MobileAction {
  @override
  WidgetMobileActionType get type => WidgetMobileActionType.navigateTo;

  @override
  Future<WidgetMobileActionResult> execute(
    List<dynamic> args,
    InAppWebViewController controller,
  ) async {
    final context = globalNavigatorKey.currentContext;
    if (context == null || !context.mounted) {
      // translate-me-ignore-next-line
      return WidgetMobileActionResult.errorResult('The app is not ready.');
    }
    final container = ProviderScope.containerOf(context, listen: false);
    final router = GoRouter.of(context);
    final navigation = container.read(navigationProvider.notifier);
    final homePath = navigation.resolveHomePath();
    final decision = decideNavigateTo(
      args.length > 1 ? args[1] : null,
      homePath: homePath,
      tabPaths: container
          .read(navigationProvider)
          .bottomBarPages
          .map((page) => page.path)
          .where((path) => path != MoreRoutes.more)
          .toList(),
      canOpen: (page) =>
          NavigationHelper.isPageVisible(page, container.read(loginProvider)),
      routeExists: (path) => appHasRoute(router, path),
    );
    log.debug(
      'navigateTo ${args.length > 1 ? args[1] : null}: '
      '${decision.runtimeType}',
    );
    switch (decision) {
      case SwitchToTab(:final path):
        _afterReply(() => router.go(path));
        return WidgetMobileActionResult.successResult(NavigationResult(path));
      case OpenOnTop(:final path, :final dashboardId):
        if (dashboardId != null) {
          final unavailable = S.of(context).navigateToDashboardUnavailable;
          final pageBeforeCheck = router.state.uri;
          if (!await canOpenDashboard(dashboardId)) {
            return WidgetMobileActionResult.errorResult(unavailable);
          }
          // The user may have left the widget's page during the check.
          if (!context.mounted || router.state.uri != pageBeforeCheck) {
            return WidgetMobileActionResult.emptyResult();
          }
        }
        _afterReply(() => getIt<ThingsboardAppRouter>().navigateTo(path));
        return WidgetMobileActionResult.successResult(NavigationResult(path));
      case NoAccess():
        return WidgetMobileActionResult.errorResult(
          S.of(context).youDontHavePermissionsToPerformThisOperation,
        );
      case InvalidTarget(:final reason):
        return WidgetMobileActionResult.errorResult(reason);
    }
  }

  /// The webview waits for the reply, and switching tabs can dispose it.
  void _afterReply(VoidCallback navigate) {
    WidgetsBinding.instance.addPostFrameCallback((_) => navigate());
    WidgetsBinding.instance.scheduleFrame();
  }
}

/// Whether [router] has a page at [path].
bool appHasRoute(GoRouter router, String path) {
  final match = router.configuration.findMatch(Uri.parse(path));
  return !match.isError && match.isNotEmpty;
}
