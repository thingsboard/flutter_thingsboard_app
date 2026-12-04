// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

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
      if (path.startsWith(_webViewPathPrefix)) {
        return _decideForWebView(
          path.substring(_webViewPathPrefix.length),
          tabPaths,
          canOpen,
          routeExists,
        );
      }
      return _decideForPage(
        PageLayout(path: path),
        tabPaths,
        canOpen,
        routeExists,
      );
    case 'WEB_VIEW':
      return _decideForWebView(json['url'], tabPaths, canOpen, routeExists);
    default:
      return InvalidTarget('Unknown navigation target type: $type.');
  }
}

/// A custom path under this prefix opens a web view, so its URL gets the same
/// check as a web view target.
const _webViewPathPrefix = '/url/';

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

NavigateToDecision _decideForPage(
  PageLayout page,
  List<String> tabPaths,
  bool Function(PageLayout page) canOpen,
  bool Function(String path) routeExists,
) {
  final path = NavigationHelper.getPath(page);
  if (tabPaths.contains(path)) {
    return SwitchToTab(path);
  }
  if (!canOpen(page)) {
    return const NoAccess();
  }
  if (!routeExists(path)) {
    return InvalidTarget('The app has no page at $path.');
  }
  return OpenOnTop(path, dashboardId: page.dashboardId);
}

/// The absolute http(s) URL to open, or null when [value] isn't one. An
/// address without a scheme gets https, as the layout editor accepts those.
String? _webViewUrl(Object? value) {
  if (value is! String || value.trim().isEmpty) {
    return null;
  }
  final trimmed = value.trim();
  final url = _leadingScheme.hasMatch(trimmed) ? trimmed : 'https://$trimmed';
  final uri = Uri.tryParse(url);
  if (uri == null ||
      !(uri.scheme == 'http' || uri.scheme == 'https') ||
      uri.host.isEmpty ||
      url.contains(RegExp(r'\s'))) {
    return null;
  }
  return url;
}

final _leadingScheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.\-]*://');

bool _isNotEmptyString(Object? value) =>
    value is String && value.trim().isNotEmpty;
