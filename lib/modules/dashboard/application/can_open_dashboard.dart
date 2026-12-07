// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';

import 'package:thingsboard_app/core/logger/tb_logger.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/silent_request.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

const _dashboardCheckTimeout = Duration(seconds: 5);

/// False only when the server reports the dashboard as missing or forbidden:
/// after any other failure the dashboard opens and shows its own error.
Future<bool> canOpenDashboard(String dashboardId) async {
  try {
    await getIt<ITbClientService>().client
        .getDashboardControllerApi()
        .getDashboardInfoById(
          dashboardId: dashboardId,
          extra: silentRequestExtra(),
        )
        .timeout(_dashboardCheckTimeout);
    return true;
  } catch (e) {
    if (e is! TimeoutException) {
      final error = toThingsboardError(e);
      if (error.status == 403 ||
          error.status == 404 ||
          error.errorCode == ThingsBoardErrorCode.permissionDenied ||
          error.errorCode == ThingsBoardErrorCode.itemNotFound) {
        return false;
      }
    }
    getIt<TbLogger>().warn(
      'Could not check the dashboard $dashboardId, opening it anyway',
      e,
    );
    return true;
  }
}
