// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/routes/router.dart';

import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/action_type_filter.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/audit_logs_base.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/audit_logs_list.dart';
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
          EntitySortButton(
            selected: _sort,
            options: AuditLogsPage.sortOptions,
            onSelected: (sort) {
              setState(() => _sort = sort);
              _pageLinkController.onSortOrder(sort.toSortOrder());
            },
          ),
          ActionTypeFilterButton(
            selected: _pageLinkController.actionTypes,
            onSelected: (types) =>
                setState(() => _pageLinkController.onActionTypes(types)),
          ),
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
                '${_sort != EntitySortOption.newestFirst ? '&sort=${_sort.name}' : ''}',
              );
            },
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
