// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/utils.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

/// Opens the dashboard the alarm rule links in the alarm details, with the
/// originator as its entity.
void openAlarmDashboard(AlarmInfo alarm, String dashboardId) {
  getIt<ThingsboardAppRouter>().navigateToDashboard(
    dashboardId,
    dashboardTitle: alarm.originatorName,
    state: Utils.createDashboardEntityState(
      alarm.originator,
      entityName: alarm.originatorName,
    ),
  );
}
