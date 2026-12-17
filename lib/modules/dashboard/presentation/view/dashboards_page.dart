// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/auth/login/provider/login_provider.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/di/dashboards_di.dart';
import 'package:thingsboard_app/modules/dashboard/domain/pagination/dashboards_query_ctrl.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/controller/dashboard_page_controller.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/view/dashboard_permission_error_view.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/view/main_dashboard_page.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboards_appbar.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboards_grid.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/widgets/tb_app_search_bar.dart';
import 'package:thingsboard_app/widgets/two_page_view.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class DashboardsPage extends ConsumerStatefulWidget {
  const DashboardsPage({
    this.title,
    this.listControls = false,
    this.searchMode = false,
    this.sort = EntitySortOption.newestFirst,
    super.key,
  });

  final String? title;

  /// Shows the sort and search buttons and sorts the list by [sort]. Without
  /// them the list keeps the server's order.
  final bool listControls;

  /// Shows a search field instead of the title.
  final bool searchMode;

  /// The starting order; used only with [listControls].
  final EntitySortOption sort;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DashboardsPageState();
}

class _DashboardsPageState extends ConsumerState<DashboardsPage> {
  final pageViewCtrl = TwoPageViewController();
  late final DashboardPageController dashboardPageCtrl;

  late final String diKey;
  late final DashboardsQueryCtrl _queryCtrl;
  late EntitySortOption _sort = widget.sort;

  List<Widget> _listControls() => [
    EntitySortButton(
      selected: _sort,
      onSelected: (sort) {
        setState(() => _sort = sort);
        _queryCtrl.onSortOrder(_sortOrder(sort));
      },
    ),
    IconButton(
      icon: const Icon(Icons.search),
      onPressed: () => getIt<ThingsboardAppRouter>().navigateTo(
        // translate-me-ignore-next-line
        '${DashboardRoutes.dashboards}?search=true'
        // translate-me-ignore-next-line
        '${_sort != EntitySortOption.newestFirst ? '&sort=${_sort.name}' : ''}',
      ),
    ),
  ];

  static SortOrder _sortOrder(EntitySortOption sort) =>
      sort.toSortOrder(nameProperty: 'title');

  @override
  Widget build(BuildContext context) {
    final havePermission = ref.watch(
      loginProvider.select((s) => s.canReadDashboards),
    );
    if (!havePermission) {
      return const DashboardPermissionErrorView();
    }

    return TwoPageView(
      controller: pageViewCtrl,
      first: DashboardsAppbar(
        title: widget.title,
        actions: widget.listControls && !widget.searchMode
            ? _listControls()
            : const [],
        searchBar: widget.searchMode
            ? TbAppSearchBar(onSearch: _queryCtrl.onSearchText)
            : null,
        body: DashboardsGridWidget(
          dashboardPageCtrl: dashboardPageCtrl,
          searchMode: widget.searchMode,
        ),
      ),
      second: MainDashboardPage(controller: dashboardPageCtrl),
    );
  }

  @override
  void initState() {
    diKey = UniqueKey().toString();
    DashboardsDi.init(diKey, tbClient: getIt<ITbClientService>().client);
    _queryCtrl = getIt<DashboardsQueryCtrl>();
    if (widget.listControls) {
      _queryCtrl.onSortOrder(_sortOrder(widget.sort));
    }
    dashboardPageCtrl = DashboardPageController(pageCtrl: pageViewCtrl);
    super.initState();
  }

  @override
  void dispose() {
    DashboardsDi.dispose(diKey);
    pageViewCtrl.dispose();
    super.dispose();
  }
}
