// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/filters/alarm_filters_service.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/filters/i_alarm_filters_service.dart';

import '../../../../helpers/test_dependencies.dart';

void main() {
  test('going back drops the alarm types picked since the last Update', () {
    final service = AlarmFiltersService(logger: MockTbLogger())
      ..setSelectedFilter(Filters.type, data: {'Battery low'})
      ..commitChanges()
      ..setSelectedFilter(
        Filters.type,
        data: {'Battery low', 'High Temperature'},
      );

    service.resetUnCommittedChanges();

    expect(service.getSelectedFilter<Set<String>>(Filters.type), {
      'Battery low',
    });
  });

  test('going back with no committed types clears the picked ones', () {
    final service = AlarmFiltersService(logger: MockTbLogger())
      ..setSelectedFilter(Filters.type, data: {'Battery low'});

    service.resetUnCommittedChanges();

    expect(service.getSelectedFilter<Set<String>>(Filters.type), isEmpty);
  });
}
