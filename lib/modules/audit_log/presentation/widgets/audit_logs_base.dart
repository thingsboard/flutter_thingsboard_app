// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/action_type_filter.dart';
import 'package:thingsboard_app/utils/services/new_client_page_data.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/translation_utils.dart';
import 'package:thingsboard_app/utils/ui/content_direction.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

/// The audit logs page link, plus the action types to list.
class AuditLogsPageLinkController extends TimePageLinkController {
  AuditLogsPageLinkController({super.pageSize, super.searchText});

  Set<ActionType> actionTypes = {};

  void onActionTypes(Set<ActionType> types) {
    value.pageKey.page = 0;
    actionTypes = types;
    notifyListeners();
  }
}

mixin AuditLogsBase on EntitiesBase<AuditLog, TimePageLink> {
  /// Only logs of these action types, or all when empty.
  Set<ActionType> get actionTypes;

  @override
  String title(BuildContext context) => S.of(context).auditLogs;

  @override
  String noItemsFoundText(BuildContext context) =>
      S.of(context).noAuditLogsFound;
  final tbClient = getIt<ITbClientService>().client;
  @override
  Future<PageData<AuditLog>> fetchEntities(
    TimePageLink pageLink, {
    bool refresh = false,
  }) async {
    final r = await tbClient.getAuditLogControllerApi().getAuditLogs(
      pageSize: pageLink.pageSize,
      page: pageLink.page,
      textSearch: pageLink.textSearch,
      sortProperty: pageLink.sortOrder?.property,
      sortOrder: pageLink.sortOrder?.direction.name,
      startTime: pageLink.startTime,
      endTime: pageLink.endTime,
      actionTypes: actionTypesParam(actionTypes),
    );
    final p = r.data!;
    return toPageData(p.data, p.totalPages, p.totalElements, p.hasNext);
  }

  @override
  void onEntityTap(AuditLog auditLog, WidgetRef ref) {}

  @override
  Widget buildEntityListCard(BuildContext context, AuditLog auditLog) {
    return _buildEntityListCard(context, auditLog);
  }

  Widget _buildEntityListCard(BuildContext context, AuditLog auditLog) {
    return AuditLogCard(auditLog: auditLog);
  }
}

class AuditLogCard extends StatefulWidget {
  const AuditLogCard({super.key, required this.auditLog});
  final AuditLog auditLog;

  @override
  State<StatefulWidget> createState() => _AuditLogCardState();
}

class _AuditLogCardState extends State<AuditLogCard> {
  final entityDateFormat = DateFormat('yyyy-MM-dd');

  @override
  void didUpdateWidget(AuditLogCard oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            alignment: AlignmentDirectional.centerStart,
            child: Container(
              width: 4,
              decoration: BoxDecoration(
                color: widget.auditLog.actionStatus == ActionStatus.SUCCESS
                    ? const Color(0xFF008A00)
                    : const Color(0xFFFF0000),
                borderRadius: const BorderRadiusDirectional.only(
                  topStart: Radius.circular(4),
                  bottomStart: Radius.circular(4),
                ),
              ),
            ),
          ),
        ),
        Row(
          children: [
            const SizedBox(width: 4),
            Flexible(
              fit: FlexFit.tight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 16),
                      Flexible(
                        fit: FlexFit.tight,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 12),
                            Row(
                              spacing: 8,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.auditLog.entityName ?? '',
                                    textDirection: contentDirection(
                                      context,
                                      widget.auditLog.entityName ?? '',
                                    ),
                                    textAlign: layoutStart(context),
                                    maxLines: 2,
                                    // minFontSize: 8,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF282828),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                      height: 20 / 14,
                                    ),
                                  ),
                                ),
                                Text(
                                  entityDateFormat.format(
                                    DateTime.fromMillisecondsSinceEpoch(
                                      widget.auditLog.createdTime!,
                                    ),
                                  ),
                                  style: const TextStyle(
                                    color: Color(0xFFAFAFAF),
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12,
                                    height: 16 / 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Flexible(
                                  fit: FlexFit.tight,
                                  child: Text(
                                    widget.auditLog.entityId?.entityType
                                            .getTranslatedEntityType(context) ??
                                        '',
                                    style: const TextStyle(
                                      color: Color(0xFFAFAFAF),
                                      fontWeight: FontWeight.normal,
                                      fontSize: 12,
                                      height: 16 / 12,
                                    ),
                                  ),
                                ),
                                Text(
                                  widget.auditLog.actionStatus
                                          ?.getTranslatedActionStatus(
                                            context,
                                          ) ??
                                      '',
                                  style: TextStyle(
                                    color:
                                        widget.auditLog.actionStatus ==
                                            ActionStatus.SUCCESS
                                        ? const Color(0xFF008A00)
                                        : const Color(0xFFFF0000),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    height: 16 / 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const SizedBox(width: 16),
                      Flexible(
                        fit: FlexFit.tight,
                        child: Text(
                          widget.auditLog.actionType?.getTranslatedActionType(
                                context,
                              ) ??
                              '',
                          style: const TextStyle(
                            color: Color(0xFF282828),
                            fontWeight: FontWeight.normal,
                            fontSize: 14,
                            height: 20 / 14,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: const Color(0xffF0F4F9),
                        child: IconButton(
                          icon: const Icon(Icons.code, size: 18),
                          padding: const EdgeInsets.all(7.0),
                          onPressed: () => _auditLogDetails(widget.auditLog),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _auditLogDetails(AuditLog auditLog) {
    context.push(AuditLogRoutes.auditLogDetais, extra: auditLog);
  }
}
