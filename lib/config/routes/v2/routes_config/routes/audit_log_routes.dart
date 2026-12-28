// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/routes/v2/routes_config/routes/home_routes.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/view/audit_log_details_page.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/view/audit_logs_page.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/action_type_filter.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

// Audit log routes
final auditLogRoutes = [
  GoRoute(
    path: AuditLogRoutes.auditLogs,
    builder: (context, state) {
      final params = state.uri.queryParameters;
      return AuditLogsPage(
        searchMode: params['search'] == 'true',
        actionTypes: actionTypesFromParam(params['types']),
        sort: EntitySortOption.fromName(
          params['sort'],
          AuditLogsPage.sortOptions,
        ),
      );
    },
  ),
  GoRoute(
    path: AuditLogRoutes.auditLogDetais,
    redirect: requireExtra<AuditLog>(),
    builder: (context, state) => AuditLogDetailsPage(state.extra! as AuditLog),
  ),
];
