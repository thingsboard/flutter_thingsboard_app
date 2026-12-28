// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/alarm/data/datasource/alarms/alarms_datasource.dart';
import 'package:thingsboard_app/modules/alarm/data/datasource/alarms/i_alarms_datasource.dart';
import 'package:thingsboard_app/modules/alarm/data/datasource/details/alarm_details_datasource.dart';
import 'package:thingsboard_app/modules/alarm/data/repository/alarms/alarms_repository.dart';
import 'package:thingsboard_app/modules/alarm/data/repository/details/alarm_details_repository.dart';
import 'package:thingsboard_app/modules/alarm/di/alarm_types_di.dart';
import 'package:thingsboard_app/modules/alarm/di/assignee_di.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/alarm_query_keys.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/alarms/alarms_pagination_repository.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/alarms/alarms_query_ctrl.dart';
import 'package:thingsboard_app/modules/alarm/domain/repository/alarms/i_alarms_repository.dart';
import 'package:thingsboard_app/modules/alarm/domain/usecases/alarms/fetch_alarms_usecase.dart';
import 'package:thingsboard_app/modules/alarm/domain/usecases/details/acknowledge_alarm_usecase.dart';
import 'package:thingsboard_app/modules/alarm/domain/usecases/details/clear_alarm_usecase.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/alarms_bloc.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/filters/alarm_filters_service.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/filters/i_alarm_filters_service.dart';
import 'package:thingsboard_app/utils/services/pagination_repository.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class AlarmsDi {
  AlarmsDi._();

  static void init(
    String scopeName, {
    required ThingsboardClient tbClient,
    required String typesScopeName,
    required String assigneeScopeName,
  }) {
    getIt.pushNewScope(
      scopeName: scopeName,
      init: (locator) {
        locator.registerFactory<IAlarmsDatasource>(
          () => AlarmsDatasource(thingsboardClient: tbClient),
        );

        locator.registerFactory<IAlarmsRepository>(
          () => AlarmsRepository(datasource: locator()),
        );

        locator.registerLazySingleton(() => AlarmQueryController());

        locator.registerFactory(
          () => FetchAlarmsUseCase(repository: locator()),
        );

        locator.registerFactory(
          () => AcknowledgeAlarmUseCase(
            AlarmDetailsRepository(AlarmDetailsDatasource(tbClient)),
          ),
        );

        locator.registerFactory(
          () => ClearAlarmUseCase(
            AlarmDetailsRepository(AlarmDetailsDatasource(tbClient)),
          ),
        );

        locator.registerLazySingleton<
          PaginationRepository<AlarmQueryV2, AlarmInfo>
        >(
          () => AlarmsPaginationRepository(
            queryController: locator(),
            onFetchData: locator<FetchAlarmsUseCase>(),
          ),
        );

        locator.registerLazySingleton<IAlarmFiltersService>(
          () => AlarmFiltersService(logger: locator()),
        );

        locator.registerLazySingleton(
          () => AlarmBloc(
            paginationRepository: locator(),
            fetchAlarmsUseCase: locator(),
            queryController: locator(),
            communicationService: getIt(),
          ),
        );
      },
    );
    // get_it 9 does not allow pushing a scope from another scope's init.
    AlarmTypesDi.init(tbClient, scopeName: typesScopeName);
    AssigneeDi.inti(tbClient, scopeName: assigneeScopeName);
  }

  static void dispose(
    String scopeName, {
    required String typesScopeName,
    required String assigneeScopeName,
  }) {
    AlarmTypesDi.dispose(typesScopeName);
    AssigneeDi.dispose(assigneeScopeName);
    getIt<PaginationRepository<AlarmQueryV2, AlarmInfo>>().dispose();
    getIt<AlarmBloc>().close();
    getIt.dropScope(scopeName);
  }
}
