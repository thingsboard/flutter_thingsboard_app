// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/alarm_types/alarm_types_pagination_repository.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/alarm_types/alarm_types_query_ctrl.dart';
import 'package:thingsboard_app/modules/alarm/domain/repository/alarm_types/i_alarm_types_repository.dart';
import 'package:thingsboard_app/modules/alarm/domain/usecases/alarm_types/fetch_alarm_types_usecase.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/alarm_types/bloc.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/filters/alarm_filters_service.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_types/types_list_widget.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

import '../../../../../helpers/test_dependencies.dart';

class _TypesRepository extends Fake implements IAlarmTypesRepository {}

class _Translation extends Fake implements ICustomTranslationService {
  @override
  String translate(String? value) => value ?? '';
}

EntitySubtype _type(String type) => EntitySubtype(
  (b) => b
    ..type = type
    ..entityType = EntityType.ALARM,
);

void main() {
  late AlarmTypesBloc bloc;
  late AlarmTypesQueryCtrl queryCtrl;

  setUp(() async {
    final types = [_type('Low Humidity'), _type('High Temperature')];
    queryCtrl = AlarmTypesQueryCtrl();
    final repository = AlarmTypesPaginationRepository(
      alarmTypesQueryCtrl: queryCtrl,
      onFetchPageData: (_) async =>
          PageData<EntitySubtype>(types, 1, types.length, false),
    );
    bloc = AlarmTypesBloc(
      paginationRepository: repository,
      fetchAlarmTypesUseCase: FetchAlarmTypesUseCase(
        repository: _TypesRepository(),
      ),
      filtersService: AlarmFiltersService(logger: MockTbLogger()),
    );
    getIt
      ..registerSingleton<AlarmTypesBloc>(bloc)
      ..registerSingleton<ICustomTranslationService>(_Translation());
    addTearDown(() async {
      await getIt.reset();
      await bloc.close();
      repository.dispose();
    });
    await repository.refresh();
  });

  Future<void> pumpSheet(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                builder: (_) => TypesListWidget(onChanged: () {}),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Finder check(String type) => find.descendant(
    of: find.ancestor(of: find.text(type), matching: find.byType(Row)),
    matching: find.byIcon(Icons.check),
  );

  testWidgets('the list marks the picked types', (tester) async {
    bloc.add(const AlarmTypesSelectedEvent(type: 'High Temperature'));
    await tester.pump();
    await pumpSheet(tester);
    expect(check('High Temperature'), findsOneWidget);
    expect(check('Low Humidity'), findsNothing);
  });

  testWidgets('a tap on a picked type removes it', (tester) async {
    bloc
      ..add(const AlarmTypesSelectedEvent(type: 'High Temperature'))
      ..add(const AlarmTypesSelectedEvent(type: 'Low Humidity'));
    await tester.pump();
    await pumpSheet(tester);
    await tester.tap(find.text('High Temperature'));
    await tester.pumpAndSettle();
    expect((bloc.state as AlarmTypeSelectedState).selectedTypes, {
      'Low Humidity',
    });
  });

  testWidgets('the sheet stays open to pick several types', (tester) async {
    await pumpSheet(tester);
    // The bloc was made in setUp, outside the fake async zone of the test,
    // so its stream tells the rows in the real zone.
    Future<void> tap(String type) async {
      await tester.tap(find.text(type));
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pumpAndSettle();
    }

    await tap('High Temperature');
    await tap('Low Humidity');
    expect(find.byType(TypesListWidget), findsOneWidget);
    expect(check('High Temperature'), findsOneWidget);
    expect(check('Low Humidity'), findsOneWidget);
    expect((bloc.state as AlarmTypeSelectedState).selectedTypes, {
      'High Temperature',
      'Low Humidity',
    });
  });

  testWidgets('opening the sheet clears the search of the last opening', (
    tester,
  ) async {
    bloc.add(const AlarmTypesSearchEvent(searchText: 'hum'));
    await tester.pump();
    expect(queryCtrl.value.pageKey.textSearch, 'hum');
    await pumpSheet(tester);
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    expect(queryCtrl.value.pageKey.textSearch, isNull);
  });
}
