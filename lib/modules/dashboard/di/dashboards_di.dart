// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/widget_action_handler.dart';
import 'package:thingsboard_app/modules/dashboard/domain/pagination/dashboards_pagination_repository.dart';
import 'package:thingsboard_app/modules/dashboard/domain/pagination/dashboards_query_ctrl.dart';
import 'package:thingsboard_app/modules/dashboard/domain/starred_dashboards.dart';
import 'package:thingsboard_app/modules/dashboard/domain/usecases/fetch_dashboards_usecase.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

abstract class DashboardsDi {
  static void init(String key, {required ThingsboardClient tbClient}) {
    getIt.pushNewScope(
      scopeName: key,
      init: (locator) {
        locator.registerLazySingleton(() => DashboardsQueryCtrl());
        locator.registerFactory(() => WidgetActionHandler());
        locator.registerFactory(() => FetchDashboardsUseCase(tbClient));
        locator.registerLazySingleton(
          () => StarredDashboards(tbClient),
          dispose: (starred) => starred.dispose(),
        );
        locator.registerLazySingleton(() {
          final queryCtrl = locator<DashboardsQueryCtrl>();
          final starred = locator<StarredDashboards>();
          final fetchDashboards = locator<FetchDashboardsUseCase>();
          return DashboardsPaginationRepository(
            queryController: queryCtrl,
            onFetchData: (pageLink) => queryCtrl.starredOnly
                ? starred.page()
                : fetchDashboards(pageLink),
          );
        });
      },
    );
  }

  static void dispose(String scopeName) {
    getIt.dropScope(scopeName);
  }
}
