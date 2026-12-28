// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/alarm_types/alarm_types_pagination_repository.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/alarm_types/alarm_types_query_ctrl.dart';
import 'package:thingsboard_app/modules/alarm/domain/repository/alarm_types/i_alarm_types_repository.dart';
import 'package:thingsboard_app/modules/alarm/domain/usecases/alarm_types/fetch_alarm_types_usecase.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/alarm_types/bloc.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/filters/alarm_filters_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

import '../../../../helpers/test_dependencies.dart';

class _TypesRepository extends Fake implements IAlarmTypesRepository {}

EntitySubtype _type(String type) => EntitySubtype(
  (b) => b
    ..type = type
    ..entityType = EntityType.ALARM,
);

void main() {
  late AlarmTypesPaginationRepository repository;
  late AlarmTypesBloc bloc;

  setUp(() async {
    final types = [_type('Low Humidity'), _type('High Temperature')];
    repository = AlarmTypesPaginationRepository(
      alarmTypesQueryCtrl: AlarmTypesQueryCtrl(),
      onFetchPageData: (pageLink) async {
        final search = (pageLink.textSearch ?? '').toLowerCase();
        final found = [
          for (final type in types)
            if (type.type!.toLowerCase().contains(search)) type,
        ];
        return PageData<EntitySubtype>(found, 1, found.length, false);
      },
    );
    bloc = AlarmTypesBloc(
      paginationRepository: repository,
      fetchAlarmTypesUseCase: FetchAlarmTypesUseCase(
        repository: _TypesRepository(),
      ),
      filtersService: AlarmFiltersService(logger: MockTbLogger()),
    );
    addTearDown(() async {
      await bloc.close();
      repository.dispose();
    });
    await repository.refresh();
  });

  Set<String> selected() =>
      (bloc.state as AlarmTypeSelectedState).selectedTypes;

  test('a second type shows next to the first and can be removed', () async {
    bloc
      ..add(const AlarmTypesSelectedEvent(type: 'Low Humidity'))
      ..add(const AlarmTypesSelectedEvent(type: 'High Temperature'));
    await pumpEventQueue();
    expect(selected(), {'Low Humidity', 'High Temperature'});

    bloc.add(const AlarmTypesRemoveSelectedEvent(type: 'Low Humidity'));
    await pumpEventQueue();
    expect(selected(), {'High Temperature'});
  });

  test('a search asks the server and is cleared again', () async {
    bloc.add(const AlarmTypesSearchEvent(searchText: 'hum'));
    await pumpEventQueue();
    expect(repository.pagingController.items?.map((t) => t.type), [
      'Low Humidity',
    ]);

    bloc.add(const AlarmTypesSelectedEvent(type: 'Low Humidity'));
    await pumpEventQueue();
    expect((bloc.state as AlarmTypeSelectedState).allowToAddMore, isTrue);

    bloc.add(const AlarmTypesSearchEvent());
    await pumpEventQueue();
    expect(repository.pagingController.items, hasLength(2));
  });
}
