// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/routes/router.dart';

import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/core/entity/entity_list_filters.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/action_type_filter.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/audit_logs_base.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/audit_logs_list.dart';
import 'package:thingsboard_app/utils/translation_utils.dart';
import 'package:thingsboard_app/widgets/tb_app_bar.dart';
import 'package:thingsboard_app/widgets/tb_app_search_bar.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class AuditLogsPage extends StatefulWidget {
  const AuditLogsPage({
    this.searchMode = false,
    this.actionTypes = const {},
    this.sort = EntitySortOption.newestFirst,
    super.key,
  });
  final bool searchMode;
  final Set<ActionType> actionTypes;
  final EntitySortOption sort;

  /// Audit logs have no name to sort by.
  static const sortOptions = [
    EntitySortOption.newestFirst,
    EntitySortOption.oldestFirst,
  ];

  @override
  State<StatefulWidget> createState() => _AuditLogsPageState();
}

class _AuditLogsPageState extends State<AuditLogsPage> {
  late final _pageLinkController = AuditLogsPageLinkController()
    ..actionTypes = widget.actionTypes
    ..onSortOrder(widget.sort.toSortOrder());
  late EntitySortOption _sort = widget.sort;

  @override
  Widget build(BuildContext context) {
    final auditLogsList = AuditLogsList(
      _pageLinkController,
      searchMode: widget.searchMode,
    );
    PreferredSizeWidget appBar;
    if (widget.searchMode) {
      appBar = TbAppSearchBar(
        onSearch: (searchText) => _pageLinkController.onSearchText(searchText),
      );
    } else {
      appBar = TbAppBar(
        title: Text(auditLogsList.title(context)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              final types = actionTypesParam(_pageLinkController.actionTypes);
              getIt<ThingsboardAppRouter>().navigateTo(
                // translate-me-ignore-next-line
                '${AuditLogRoutes.auditLogs}?search=true'
                // translate-me-ignore-next-line
                '${types != null ? '&types=$types' : ''}'
                // translate-me-ignore-next-line
                '${_sort != AuditLogsPage.sortOptions.first ? '&sort=${_sort.name}' : ''}',
              );
            },
          ),
          EntityListFiltersButton<ActionType>(
            filters: EntityListFilters(
              picked: _pageLinkController.actionTypes,
              sort: _sort,
            ),
            sortOptions: AuditLogsPage.sortOptions,
            section: EntityFilterSection(
              title: S.of(context).auditLogTypes,
              allLabel: S.of(context).anyType,
              loadItems: () async => auditLogActionTypes,
              label: (context, type) => type.getTranslatedActionType(context),
              multiselect: true,
            ),
            onChanged: (filters) => setState(() {
              if (filters.sort != _sort) {
                _sort = filters.sort;
                _pageLinkController.onSortOrder(filters.sort.toSortOrder());
              }
              if (!setEquals(filters.picked, _pageLinkController.actionTypes)) {
                _pageLinkController.onActionTypes(filters.picked);
              }
            }),
          ),
        ],
      );
    }
    return Scaffold(appBar: appBar, body: auditLogsList);
  }

  @override
  void dispose() {
    _pageLinkController.dispose();
    super.dispose();
  }
}
