// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/core/entity/entity_grid_card.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/domain/pagination/dashboards_pagination_repository.dart';
import 'package:thingsboard_app/modules/dashboard/domain/pagination/dashboards_query_ctrl.dart';
import 'package:thingsboard_app/modules/dashboard/domain/starred_dashboards.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/controller/dashboard_page_controller.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_grid_card.dart';
import 'package:thingsboard_app/modules/notification/presentation/widgets/filter_segmented_button.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/first_page_exception_widget.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/first_page_progress_builder.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/new_page_progress_builder.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/pagination_grid_widget.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class DashboardsGridWidget extends StatefulWidget {
  const DashboardsGridWidget({required this.dashboardPageCtrl, super.key});

  final DashboardPageController dashboardPageCtrl;

  @override
  State<DashboardsGridWidget> createState() => _DashboardsGridWidgetState();
}

class _DashboardsGridWidgetState extends State<DashboardsGridWidget> {
  final _repository = getIt<DashboardsPaginationRepository>();
  final _queryCtrl = getIt<DashboardsQueryCtrl>();
  final _starred = getIt<StarredDashboards>();

  @override
  void initState() {
    super.initState();
    _starred.load();
  }

  void _onStarToggled() {
    if (_queryCtrl.starredOnly) {
      _repository.refresh();
    }
  }

  Widget _filter(BuildContext context) {
    return FilterSegmentedButton<bool>(
      segments: [
        FilterSegments(label: S.of(context).all, value: false),
        FilterSegments(label: S.of(context).starred, value: true),
      ],
      selected: _queryCtrl.starredOnly,
      onSelectionChanged: (starredOnly) =>
          setState(() => _queryCtrl.onStarredOnly(starredOnly)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await _starred.load();
        _repository.refresh();
        await widget.dashboardPageCtrl.dashboardController.future.then(
          (v) async => await v.controller?.reload(),
        );
      },
      child: SafeArea(
        child: ListenableBuilder(
          listenable: _starred,
          builder: (context, _) =>
              PaginationGridWidget<PageLink, DashboardInfo>(
                heading: _starred.available ? _filter(context) : null,
                pagingController: _repository.pagingController,
                builderDelegate: PagedChildBuilderDelegate(
                  itemBuilder: (context, item, index) => EntityGridCard(
                    item,
                    entityCardWidgetBuilder: (_, dashboard) =>
                        DashboardGridCard(
                          dashboard: dashboard,
                          starred: _starred,
                          onStarToggled: _onStarToggled,
                        ),
                    onEntityTap: (dashboard) {
                      widget.dashboardPageCtrl.openDashboard(
                        dashboard.id!.id,
                        title: getIt<ICustomTranslationService>().translate(
                          dashboard.title,
                        ),
                      );
                    },
                    settings: EntityCardSettings(),
                  ),
                  firstPageProgressIndicatorBuilder: (_) =>
                      const FirstPageProgressBuilder(),
                  newPageProgressIndicatorBuilder: (_) =>
                      const NewPageProgressBuilder(),
                  noItemsFoundIndicatorBuilder: (context) =>
                      _queryCtrl.starredOnly
                      ? FirstPageExceptionIndicator(
                          title: S.of(context).noStarredDashboards,
                          message: S.of(context).noStarredDashboardsText,
                        )
                      : FirstPageExceptionIndicator(
                          title: S.of(context).noDashboardsFound,
                          message: S.of(context).listIsEmptyText,
                        ),
                ),
              ),
        ),
      ),
    );
  }
}
