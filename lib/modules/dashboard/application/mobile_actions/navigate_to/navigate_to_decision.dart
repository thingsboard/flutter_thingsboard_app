// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/modules/main/presentation/providers/navigation_helper.dart';
import 'package:thingsboard_app/utils/services/layouts/pages_layout.dart';

/// What the navigate-to widget action does with its target.
sealed class NavigateToDecision {
  const NavigateToDecision();
}

/// Switch to the tab at [path], closing the pages open on top of the tabs.
final class SwitchToTab extends NavigateToDecision {
  const SwitchToTab(this.path);

  final String path;
}

/// Open [path] on top of the current page: the target is not a tab.
/// [dashboardId] is set when the page is a dashboard.
final class OpenOnTop extends NavigateToDecision {
  const OpenOnTop(this.path, {this.dashboardId});

  final String path;
  final String? dashboardId;
}

/// The user's role can't read the target page.
final class NoAccess extends NavigateToDecision {
  const NoAccess();
}

/// The target can't be opened. [reason] is meant for the dashboard author.
final class InvalidTarget extends NavigateToDecision {
  const InvalidTarget(this.reason);

  final String reason;
}

/// Decides where the navigate-to action goes.
///
/// [target] is the action's argument: `{type: 'HOME'}`, or a mobile layout
/// page (`DEFAULT` with `id`, `DASHBOARD` with `dashboardId`, `CUSTOM` with
/// `path`, `WEB_VIEW` with `url`). [homePath] is the app's first page,
/// [tabPaths] the pages on the bottom bar.
NavigateToDecision decideNavigateTo(
  Object? target, {
  required String? homePath,
  required List<String> tabPaths,
  required bool Function(PageLayout page) canOpen,
  required bool Function(String path) routeExists,
}) {
  if (target is! Map) {
    return const InvalidTarget('Navigation target is missing.');
  }
  final json = target.map((key, value) => MapEntry(key.toString(), value));
  final type = json['type'];
  switch (type) {
    case 'HOME':
      if (homePath == null) {
        return const InvalidTarget('The app has no home page to open.');
      }
      return SwitchToTab(homePath);
    case 'DEFAULT':
      final id = json['id'];
      final page = PageLayout(id: id is String ? pagesFromString(id) : null);
      if (page.id == null || page.id == Pages.undefined) {
        return InvalidTarget('Unknown app page: $id.');
      }
      return _decideForPage(page, tabPaths, canOpen, routeExists);
    case 'DASHBOARD':
      final dashboardId = json['dashboardId'];
      if (!_isNotEmptyString(dashboardId)) {
        return const InvalidTarget('Dashboard target has no dashboard id.');
      }
      if (!_isEntityId(dashboardId)) {
        return InvalidTarget('Dashboard id is not valid: $dashboardId.');
      }
      return _decideForPage(
        PageLayout(dashboardId: dashboardId as String),
        tabPaths,
        canOpen,
        routeExists,
      );
    case 'CUSTOM':
      final path = json['path'];
      if (!_isNotEmptyString(path) || !(path as String).startsWith('/')) {
        return const InvalidTarget('Custom page path must start with "/".');
      }
      return _decideForCustomPath(path, tabPaths, canOpen, routeExists);
    case 'WEB_VIEW':
      return _decideForWebView(json['url'], tabPaths, canOpen, routeExists);
    default:
      return InvalidTarget('Unknown navigation target type: $type.');
  }
}

/// A custom path under this prefix opens a web view, so its URL gets the same
/// check as a web view target.
const _webViewPathPrefix = '${UrlRoutes.url}/';

/// The built-in pages by their path, so a custom path to one of them gets the
/// same role check as a `DEFAULT` target.
final _builtInPageByPath = {
  for (final page in Pages.values)
    if (page != Pages.undefined)
      NavigationHelper.getPath(PageLayout(id: page)): page,
};

/// Entity details a custom path may open, by the path before the entity id,
/// with the list page whose role check they share.
const _detailsListPage = {
  '${AlarmRoutes.alarms}${AlarmRoutes.alarmDetails}': Pages.alarms,
  DeviceRoutes.device: Pages.device_list,
  AssetRoutes.asset: Pages.assets,
  '${CustomerRoutes.customers}${CustomerRoutes.customer}': Pages.customers,
};

/// Opens a custom path only when it is a page of the signed-in app: a built-in
/// page, a dashboard, entity details, the profile or a web view, each with the
/// checks its own target type gets. Anything else, including sign-in, sign-up,
/// server selection and routes that need data a path can't carry, is refused,
/// because any dashboard script can send this action.
NavigateToDecision _decideForCustomPath(
  String path,
  List<String> tabPaths,
  bool Function(PageLayout page) canOpen,
  bool Function(String path) routeExists,
) {
  if (path.startsWith(_webViewPathPrefix)) {
    return _decideForWebView(
      path.substring(_webViewPathPrefix.length),
      tabPaths,
      canOpen,
      routeExists,
    );
  }
  final uri = Uri.tryParse(path);
  final segments =
      uri?.pathSegments.where((s) => s.isNotEmpty).toList() ?? const <String>[];
  final query = uri?.hasQuery == true ? '?${uri!.query}' : '';
  NavigateToDecision decide(PageLayout page, {PageLayout? access}) =>
      _decideForPage(page, tabPaths, canOpen, routeExists, access: access);
  if (segments.length == 1) {
    final builtIn = _builtInPageByPath['/${segments.first}'];
    if (builtIn != null) {
      return query.isEmpty
          ? decide(PageLayout(id: builtIn))
          : decide(
              PageLayout(path: '/${segments.first}$query'),
              access: PageLayout(id: builtIn),
            );
    }
    if ('/${segments.first}' == ProfileRoutes.profile) {
      return decide(PageLayout(path: '${ProfileRoutes.profile}$query'));
    }
  } else if (segments.length >= 2 && _isEntityId(segments.last)) {
    final id = segments.last;
    final prefix = '/${segments.take(segments.length - 1).join('/')}';
    if (prefix == DashboardRoutes.dashboard) {
      return decide(PageLayout(dashboardId: id));
    }
    final listPage = _detailsListPage[prefix];
    if (listPage != null) {
      return decide(
        PageLayout(path: '$prefix/$id'),
        access: PageLayout(id: listPage),
      );
    }
  }
  return InvalidTarget(
    "The app doesn't open $path from a widget. A custom page can be "
    'a built-in page (${_builtInPageByPath.keys.join(', ')}), '
    '${ProfileRoutes.profile}, ${DashboardRoutes.dashboard}/<id>, '
    '${_detailsListPage.keys.map((prefix) => '$prefix/<id>').join(', ')} '
    'or ${UrlRoutes.url}/<address>; ids are UUIDs.',
  );
}

NavigateToDecision _decideForWebView(
  Object? value,
  List<String> tabPaths,
  bool Function(PageLayout page) canOpen,
  bool Function(String path) routeExists,
) {
  final url = _webViewUrl(value);
  if (url == null) {
    return InvalidTarget('Web view URL is not valid: $value.');
  }
  return _decideForPage(PageLayout(url: url), tabPaths, canOpen, routeExists);
}

/// [access] is the page whose role check applies, when it isn't [page] itself.
NavigateToDecision _decideForPage(
  PageLayout page,
  List<String> tabPaths,
  bool Function(PageLayout page) canOpen,
  bool Function(String path) routeExists, {
  PageLayout? access,
}) {
  final path = NavigationHelper.getPath(page);
  if (tabPaths.contains(path)) {
    return SwitchToTab(path);
  }
  if (!canOpen(access ?? page)) {
    return const NoAccess();
  }
  if (!routeExists(path)) {
    return InvalidTarget('The app has no page at $path.');
  }
  return OpenOnTop(path, dashboardId: page.dashboardId);
}

/// The absolute http(s) URL to open, or null when [value] isn't one. An
/// address without a scheme gets https, the same as a layout web view page.
String? _webViewUrl(Object? value) {
  if (value is! String || value.trim().isEmpty) {
    return null;
  }
  final url = NavigationHelper.withWebScheme(value);
  final uri = Uri.tryParse(url);
  if (uri == null ||
      !(uri.scheme == 'http' || uri.scheme == 'https') ||
      uri.host.isEmpty ||
      url.contains(RegExp(r'\s'))) {
    return null;
  }
  return url;
}

/// Dashboard and entity ids are UUIDs. Checking that keeps an id from adding
/// path segments of its own (`../selectRegion`).
bool _isEntityId(Object? value) =>
    value is String &&
    RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
      caseSensitive: false,
    ).hasMatch(value);

bool _isNotEmptyString(Object? value) =>
    value is String && value.trim().isNotEmpty;
