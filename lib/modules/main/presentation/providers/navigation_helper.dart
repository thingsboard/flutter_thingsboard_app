// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/auth/login/models/login_state.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/main/domain/models/navigation_item_data.dart';
import 'package:thingsboard_app/thingsboard_client_extensions.dart';
import 'package:thingsboard_app/utils/services/layouts/pages_layout.dart';
import 'package:thingsboard_app/utils/ui/material_icons.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class NavigationHelper {
  /// A title set in the bundle layout wins over the localized default, so an
  /// admin's renamed page shows as typed regardless of the device language.
  static String getLocalizedTitle(
    BuildContext context,
    NavigationItemData item,
  ) {
    if (item.label case final label?) return label;
    final s = S.of(context);
    if (item.path == MoreRoutes.more) return s.more;
    if (item.path == ProfileRoutes.fullscreenProfile) return s.profile;
    // Exhaustive over Pages, so a new built-in page fails to compile until it
    // gets a localized title here.
    return switch (Pages.values.asNameMap()[item.id]) {
      Pages.home => s.home,
      Pages.alarms => s.alarms(2),
      Pages.devices => s.devices(2),
      Pages.customers => s.customers,
      Pages.assets => s.assets,
      Pages.audit_logs => s.auditLogs,
      Pages.notifications => s.notifications(2),
      Pages.device_list => s.deviceList,
      Pages.dashboards => s.dashboards(2),
      Pages.live_location_tracking => s.liveTrackingMenuTitle,
      Pages.undefined || null => item.title,
    };
  }

  static int? getCurrentIndexFromPath(
    String path,
    List<NavigationItemData> items,
  ) {
    for (int i = 0; i < items.length; i++) {
      if (items[i].path == path) {
        return i;
      }
    }
    return null;
  }

  /// The title typed for the page in the bundle layout, or null when it was
  /// left at the default or saved blank.
  static String? customLabel(PageLayout pageLayout) {
    final label = pageLayout.label;
    if (label == null || label.trim().isEmpty) {
      return null;
    }
    return label;
  }

  /// The navigation item for a page from the bundle layout. Its `label` is the
  /// admin's custom name or null; its `title` is shown only for a page with no
  /// localized default (see [getLocalizedTitle]).
  static NavigationItemData toNavigationItem(PageLayout pageLayout) {
    return NavigationItemData(
      title: pageLayout.label ?? '-',
      icon: getIcon(pageLayout),
      path: getPath(pageLayout),
      id: pageLayout.id?.name,
      label: customLabel(pageLayout),
      showNotificationBadge: pageLayout.id == Pages.notifications,
    );
  }

  /// SYS_ADMIN is not RBAC-filtered: see [_isAllowedForSysAdmin]. For everyone
  /// else this mirrors the web UI's `menuFilters` (PE ui-ngx
  /// `src/app/core/services/menu.models.ts`): a page is visible only if the
  /// user can read its underlying resource, either generically or via group
  /// roles.
  ///
  /// `userPermissions` is only null before `loadUser()` has completed (it is
  /// published together with `mobileLoginInfo`), so the null branch fails open
  /// on purpose: a permissions hiccup must not lock the user out of navigation.
  /// This differs from `LoginState.hasGenericPermission`, which fails closed
  /// because it guards actions rather than menu entries.
  static bool isPageVisible(PageLayout pageLayout, LoginState login) {
    if (login.userScope == Authority.SYS_ADMIN) {
      return _isAllowedForSysAdmin(pageLayout);
    }
    final permissions = login.userPermissions;
    if (permissions == null) {
      return true;
    }
    switch (pageLayout.id) {
      case Pages.alarms:
        return permissions.hasReadGenericPermission(Resource.ALARM);
      case Pages.devices:
        // The Devices grid is backed by `/api/deviceProfileInfos`, which the
        // server gates on generic DEVICE_PROFILE read even for customer users,
        // so DEVICE permissions alone would only lead to a 403 here.
        return permissions.hasReadGenericPermission(Resource.DEVICE_PROFILE);
      case Pages.device_list:
        return permissions.hasReadGenericOrSharedGroupsPermission(
          Resource.DEVICE,
          EntityType.DEVICE,
        );
      case Pages.assets:
        return permissions.hasReadGenericOrSharedGroupsPermission(
          Resource.ASSET,
          EntityType.ASSET,
        );
      case Pages.customers:
        return permissions.hasReadGenericOrSharedGroupsPermission(
          Resource.CUSTOMER,
          EntityType.CUSTOMER,
        );
      case Pages.dashboards:
        return permissions.hasReadGenericOrSharedGroupsPermission(
          Resource.DASHBOARD,
          EntityType.DASHBOARD,
        );
      case Pages.audit_logs:
        return permissions.hasReadGenericPermission(Resource.AUDIT_LOG);
      case Pages.home:
      case Pages.notifications:
      // The live tracking page only reports the device's own tracking session,
      // so there is no server resource to gate it on; the entity write it
      // performs is authorized per fix by the save call itself.
      case Pages.live_location_tracking:
      case Pages.undefined:
      case null:
        return true;
    }
  }

  /// SYS_ADMIN's generic permissions don't reflect what the tenant endpoints
  /// allow (they answer 403), so only the built-in pages served to sysadmins
  /// are allowed, plus web view and app path pages. A dashboard page is hidden:
  /// it shows a tenant's dashboard, which a sysadmin can't read. A built-in
  /// page id this app version doesn't know also parses to [Pages.undefined];
  /// it has no target to open, so it is hidden.
  static bool _isAllowedForSysAdmin(PageLayout pageLayout) {
    switch (pageLayout.id) {
      case Pages.home:
      case Pages.notifications:
      case Pages.audit_logs:
        return true;
      case Pages.undefined:
      case null:
        return pageLayout.url != null || pageLayout.path != null;
      case Pages.alarms:
      case Pages.devices:
      case Pages.customers:
      case Pages.assets:
      case Pages.device_list:
      case Pages.dashboards:
      case Pages.live_location_tracking:
        return false;
    }
  }

  static IconData getIcon(PageLayout pageLayout) {
    if (pageLayout.icon != null) {
      return iconFromString(pageLayout.icon);
    }

    switch (pageLayout.id) {
      case Pages.home:
        return Icons.home_outlined;
      case Pages.alarms:
        return Icons.notifications_outlined;
      case Pages.devices:
        return Icons.devices_other_outlined;
      case Pages.customers:
        return Icons.supervisor_account_sharp;
      case Pages.assets:
        return Icons.domain_outlined;
      case Pages.audit_logs:
        return Icons.track_changes_outlined;
      case Pages.notifications:
        return Icons.notifications_active_sharp;
      case Pages.device_list:
        return Icons.devices;
      case Pages.dashboards:
        return Icons.dashboard_outlined;
      case Pages.live_location_tracking:
        return Icons.my_location;
      case Pages.undefined:
      case null:
        return iconFromString(pageLayout.icon);
    }
  }

  static String getPath(PageLayout pageLayout) {
    switch (pageLayout.id) {
      case Pages.home:
        return HomeRoutes.home;
      case Pages.alarms:
        return AlarmRoutes.alarms;
      case Pages.devices:
        return DeviceRoutes.devices;
      case Pages.customers:
        return CustomerRoutes.customers;
      case Pages.assets:
        return AssetRoutes.assets;
      case Pages.audit_logs:
        return AuditLogRoutes.auditLogs;
      case Pages.notifications:
        return NotificationRoutes.notifications;
      case Pages.device_list:
        return DeviceRoutes.deviceList;
      case Pages.dashboards:
        return DashboardRoutes.dashboards;
      case Pages.live_location_tracking:
        return LocationTrackingRoutes.liveTracking;
      case Pages.undefined:
      case null:
        if (pageLayout.url != null) {
          return '${UrlRoutes.url}/${Uri.encodeComponent(withWebScheme(pageLayout.url!))}';
        } else if (pageLayout.dashboardId != null) {
          return '${DashboardRoutes.dashboard}/${pageLayout.dashboardId}';
        } else if (pageLayout.path?.startsWith(_webViewPrefix) == true) {
          final url = pageLayout.path!.substring(_webViewPrefix.length);
          return '${UrlRoutes.url}/${Uri.encodeComponent(withWebScheme(url))}';
        }

        return pageLayout.path ?? '/error';
    }
  }

  /// [url] with `https://` in front when it has no scheme at all, plain or
  /// percent-encoded; `localhost:8080` counts as having none. The layout
  /// editor accepts web view addresses without a scheme, and the web view
  /// can't load them. Any other scheme is kept, so the result isn't always
  /// http(s).
  static String withWebScheme(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty ||
        _scheme.hasMatch(trimmed) ||
        _encodedScheme.hasMatch(trimmed)) {
      return trimmed;
    }
    return 'https://$trimmed';
  }

  static const _webViewPrefix = '${UrlRoutes.url}/';

  /// A scheme, but not a host followed by a port number.
  static final _scheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.\-]*:(?!\d)');

  /// The same with its colon percent-encoded.
  static final _encodedScheme = RegExp(
    r'^[a-zA-Z][a-zA-Z0-9+.\-]*%3A(?!\d)',
    caseSensitive: false,
  );
}
