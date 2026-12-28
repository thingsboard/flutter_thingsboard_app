// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarms_base.dart';
import 'package:thingsboard_app/utils/services/entity_query_api.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

void main() {
  group('EntitySortOption.toSortOrder', () {
    test('sorts by created time, newest first, by default', () {
      final order = EntitySortOption.newestFirst.toSortOrder()!;
      expect(order.property, 'createdTime');
      expect(order.direction, Direction.DESC);
    });

    test('sorts customers by title', () {
      final order = EntitySortOption.nameDesc.toSortOrder(
        nameProperty: 'title',
      )!;
      expect(order.property, 'title');
      expect(order.direction, Direction.DESC);
    });

    test('a route parameter names the option, the default otherwise', () {
      expect(EntitySortOption.fromName('nameAsc'), EntitySortOption.nameAsc);
      expect(EntitySortOption.fromName(null), EntitySortOption.newestFirst);
      expect(EntitySortOption.fromName('bogus'), EntitySortOption.newestFirst);
      const dashboards = EntitySortOption.dashboardOptions;
      expect(
        EntitySortOption.fromName(null, dashboards),
        EntitySortOption.serverOrder,
      );
      expect(
        EntitySortOption.fromName('nameDesc', dashboards),
        EntitySortOption.nameDesc,
      );
    });

    test('an order the list does not offer gives its default', () {
      expect(
        EntitySortOption.fromName('serverOrder'),
        EntitySortOption.newestFirst,
      );
      expect(
        EntitySortOption.fromName('nameAsc', const [
          EntitySortOption.newestFirst,
          EntitySortOption.oldestFirst,
        ]),
        EntitySortOption.newestFirst,
      );
    });

    test('the default dashboards order sends no sort order', () {
      expect(EntitySortOption.serverOrder.toSortOrder(), isNull);
      expect(
        EntitySortOption.dashboardOptions.first,
        EntitySortOption.serverOrder,
      );
    });
  });

  group('EntityQueryApi.deviceSortOrder', () {
    test('sorts by name as an entity field', () {
      final order = EntityQueryApi.deviceSortOrder(EntitySortOption.nameAsc);
      expect(order.key?.type, EntityKeyType.ENTITY_FIELD);
      expect(order.key?.key, 'name');
      expect(order.direction, Direction.ASC);
    });
  });

  group('EntityQueryApi.deviceFilter', () {
    test('all devices without a profile', () {
      expect(EntityQueryApi.deviceFilter(null), isA<EntityTypeFilter>());
    });

    test('one device profile', () {
      final filter = EntityQueryApi.deviceFilter('Thermostat');
      expect(filter, isA<DeviceTypeFilter>());
      expect((filter as DeviceTypeFilter).deviceTypes, ['Thermostat']);
    });
  });

  group('AlarmStatusActions', () {
    test('only unacknowledged alarms can be acknowledged', () {
      expect(AlarmStatus.ACTIVE_UNACK.canAcknowledge, isTrue);
      expect(AlarmStatus.CLEARED_UNACK.canAcknowledge, isTrue);
      expect(AlarmStatus.ACTIVE_ACK.canAcknowledge, isFalse);
      expect(AlarmStatus.CLEARED_ACK.canAcknowledge, isFalse);
    });

    test('only active alarms can be cleared', () {
      expect(AlarmStatus.ACTIVE_UNACK.canClear, isTrue);
      expect(AlarmStatus.ACTIVE_ACK.canClear, isTrue);
      expect(AlarmStatus.CLEARED_UNACK.canClear, isFalse);
      expect(AlarmStatus.CLEARED_ACK.canClear, isFalse);
    });
  });
}
