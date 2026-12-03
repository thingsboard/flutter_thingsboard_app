// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:thingsboard_client/thingsboard_client.dart';

/// Generic permission checks on [AllowedPermissionsInfo].
///
/// `userPermissions.genericPermissions` is keyed by the resource name string
/// (e.g. `'ALARM'`).
///
/// The web UI symbols named below (`hasGenericAllPermission`,
/// `isResourceAllowed`, `hasSharedReadGroupsPermission`) live in ui-ngx
/// `src/app/core/http/user-permissions.service.ts`.
extension AllowedPermissionsInfoExt on AllowedPermissionsInfo {
  bool hasGenericPermission(Resource resource, Operation operation) {
    final genericPerms = userPermissions?.genericPermissions;
    if (genericPerms == null) return false;

    final ops = genericPerms[resource.name];
    if (ops != null &&
        (ops.contains(Operation.ALL) || ops.contains(operation))) {
      return true;
    }
    // The `Resource.ALL` wildcard entry applies only to resources allowed for
    // the user's authority — same as `hasGenericAllPermission` in the web UI.
    if (!_isResourceAllowed(resource)) return false;
    final allOps = genericPerms[Resource.ALL.name];
    return allOps != null &&
        (allOps.contains(Operation.ALL) || allOps.contains(operation));
  }

  bool hasReadGenericPermission(Resource resource) =>
      hasGenericPermission(resource, Operation.READ);

  /// Mirrors `hasSharedReadGroupsPermission` in the web UI: the user has at
  /// least one entity group of [entityType] shared via a group role.
  ///
  /// `hasGenericRead` is intentionally ignored here — it reflects the generic
  /// group-resource permission (e.g. "Customer group"), which only unlocks the
  /// group-browsing UI that exists on the web but not in the mobile app; the
  /// `/api/user/*` list endpoints ignore it too.
  bool hasSharedReadGroupsPermission(EntityType entityType) {
    final info = userPermissions?.readGroupPermissions?[entityType.name];
    return info?.entityGroupIds?.isNotEmpty ?? false;
  }

  /// The user can list entities of [resource]: either through a generic READ
  /// permission or because at least one group of [entityType] is shared with
  /// them via a group role. This is what the `/api/user/*` list endpoints
  /// resolve data by, so it is the right gate for list pages.
  bool hasReadGenericOrSharedGroupsPermission(
    Resource resource,
    EntityType entityType,
  ) =>
      hasReadGenericPermission(resource) ||
      hasSharedReadGroupsPermission(entityType);

  /// A null `allowedResources` means the authority is unrestricted — same as
  /// `isResourceAllowed` in the web UI.
  bool _isResourceAllowed(Resource resource) {
    final allowed = allowedResources;
    return allowed == null || allowed.contains(resource);
  }
}

/// Typed access to the fields the app reads from an [AlarmCommentInfo]'s
/// free-form `comment` payload (a [JsonObject] in the generated model;
/// system-generated activity entries may have none).
extension AlarmCommentInfoExt on AlarmCommentInfo {
  Map<String, Object?>? get _commentJson =>
      comment?.isMap ?? false ? comment!.asMap.cast<String, Object?>() : null;

  /// The comment text; a comment posted as a plain JSON string is its own
  /// text.
  String? get commentText {
    final value = comment;
    if (value != null && value.isString) {
      return value.asString;
    }
    return _commentJson?['text'] as String?;
  }

  /// The server sets `edited` only on comments that were edited.
  bool get commentEdited => _commentJson?['edited'] != null;
}

extension AlarmInfoExt on AlarmInfo {
  /// The dashboard an alarm rule links in the alarm `details`, if any.
  String? get detailsDashboardId {
    final value = details;
    if (value == null || !value.isMap) {
      return null;
    }
    return value.asMap['dashboardId']?.toString();
  }
}

extension AuthUserExt on AuthUser {
  /// Past the two-factor steps.
  bool isFullSession() =>
      !isMfaConfigurationToken() && !isPreVerificationToken();
}

extension UserEmailInfoExt on UserEmailInfo {
  /// This user as an alarm assignee. The `authority` is always
  /// [Authority.CUSTOMER_USER] and a missing email becomes empty; the assignee
  /// UI uses neither.
  UserInfo toUserInfo() => _assigneeUserInfo(
    id: id,
    email: email,
    firstName: firstName,
    lastName: lastName,
  );
}

extension AlarmAssigneeExt on AlarmAssignee {
  /// This assignee as a [UserInfo]. The `authority` is always
  /// [Authority.CUSTOMER_USER] and a missing email becomes empty; the assignee
  /// UI uses neither.
  UserInfo toUserInfo() => _assigneeUserInfo(
    id: id,
    email: email,
    firstName: firstName,
    lastName: lastName,
  );
}

/// An alarm assignee as the [UserInfo] the assignee UI is built from.
///
/// [UserInfo] requires a non-nullable `authority` and `email` that an assignee
/// doesn't carry; neither is used for assignee display, so a neutral
/// [Authority.CUSTOMER_USER] and an empty-string email fallback satisfy the
/// built_value `.build()` null checks.
UserInfo _assigneeUserInfo({
  required UserId? id,
  required String? email,
  required String? firstName,
  required String? lastName,
}) => UserInfo(
  (b) => b
    ..id = id?.toBuilder()
    ..authority = Authority.CUSTOMER_USER
    ..email = email ?? ''
    ..firstName = firstName
    ..lastName = lastName,
);
