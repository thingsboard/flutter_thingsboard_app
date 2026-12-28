// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:thingsboard_client/thingsboard_client.dart';

/// The action types an audit log can be filtered by, in the server's order.
///
/// The Community Grant types exist on the server only to read rows written by
/// Community Edition, and the web UI doesn't offer them either. Non-Production
/// Use Confirmed exists only on Community Edition: a Professional Edition
/// server rejects the whole request when it is asked for.
final List<ActionType> auditLogActionTypes = [
  for (final type in ActionType.values)
    if (!_notOffered.contains(type)) type,
];

final _notOffered = {
  ActionType.unknownDefaultOpenApi,
  ActionType.COMMUNITY_GRANT_OFFLINE_CHECKER_RUN,
  ActionType.COMMUNITY_GRANT_REQUEST_ACCESS,
  ActionType.COMMUNITY_GRANT_ENROLLMENT,
  ActionType.NON_PRODUCTION_CONFIRMED,
};

/// The `actionTypes` request parameter and the `types` route parameter: the
/// names joined by commas, or null for any type.
String? actionTypesParam(Set<ActionType> types) => types.isEmpty
    ? null
    : auditLogActionTypes.where(types.contains).map((t) => t.name).join(',');

/// The action types a `types` route parameter names, skipping unknown names.
Set<ActionType> actionTypesFromParam(String? param) {
  final names = param?.split(',').toSet() ?? const <String>{};
  return {
    for (final type in auditLogActionTypes)
      if (names.contains(type.name)) type,
  };
}
