// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/foundation.dart';
import 'package:thingsboard_app/utils/silent_request.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

/// The user's starred dashboards, shared with the web UI through
/// `/api/user/dashboards`. The server keeps at most 10 and drops the oldest
/// when an 11th is starred; every change returns the list as it now stands.
class StarredDashboards extends ChangeNotifier {
  StarredDashboards(this._tbClient);

  final ThingsboardClient _tbClient;

  /// False until the list first loads, and always for the system admin, who
  /// has no stars.
  bool available = false;
  List<StarredDashboardInfo> _starred = const [];
  bool _disposed = false;

  bool isStarred(String dashboardId) =>
      _starred.any((d) => d.id == dashboardId);

  Future<void> load() async {
    if (_tbClient.isSystemAdmin()) {
      return;
    }
    try {
      final res = await _tbClient
          .getUserControllerApi()
          .getLastVisitedDashboards(extra: silentRequestExtra());
      _update(res.data, available: true);
    } catch (_) {
      // A failed reload keeps the list already shown.
    }
  }

  Future<void> toggle(String dashboardId) async {
    final res = await _tbClient
        .getUserControllerApi()
        .reportUserDashboardAction(
          dashboardId: dashboardId,
          action: isStarred(dashboardId) ? 'unstar' : 'star',
        );
    _update(res.data, available: true);
  }

  /// The starred dashboards as one page, in the server's order, without the
  /// ones hidden on mobile. A dashboard the user can no longer read keeps its
  /// tile, with the title the list stored; opening it shows the usual
  /// no-access view.
  Future<PageData<DashboardInfo>> page() async {
    final infos = await Future.wait(
      _starred.map((starred) async {
        try {
          final res = await _tbClient
              .getDashboardControllerApi()
              .getDashboardInfoById(
                dashboardId: starred.id!,
                extra: silentRequestExtra(),
              );
          return res.data!;
        } catch (_) {
          return DashboardInfo(
            (b) => b
              ..id = DashboardId((id) => id..id = starred.id).toBuilder()
              ..title = starred.title,
          );
        }
      }),
    );
    final visible = infos.where((d) => d.mobileHide != true).toList();
    return PageData(visible, 1, visible.length, false);
  }

  void _update(UserDashboardsInfo? info, {required bool available}) {
    if (_disposed) {
      return;
    }
    this.available = available;
    _starred = [...?info?.starred?.where((d) => d.id != null)];
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
