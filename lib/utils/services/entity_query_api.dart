// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:built_collection/built_collection.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

abstract class EntityQueryApi {
  static final activeDeviceKeyFilter = KeyFilter(
    (b) => b
      ..key = EntityKey(
        (b) => b
          ..type = EntityKeyType.ATTRIBUTE
          ..key = 'active',
      ).toBuilder()
      ..valueType = EntityKeyValueType.BOOLEAN
      ..predicate = BooleanFilterPredicate(
        (b) => b
          ..operation = BooleanOperation.EQUAL
          ..value = FilterPredicateValueBoolean((b) => b..defaultValue = true)
              .toBuilder(),
      ),
  );

  static final inactiveDeviceKeyFilter = KeyFilter(
    (b) => b
      ..key = EntityKey(
        (b) => b
          ..type = EntityKeyType.ATTRIBUTE
          ..key = 'active',
      ).toBuilder()
      ..valueType = EntityKeyValueType.BOOLEAN
      ..predicate = BooleanFilterPredicate(
        (b) => b
          ..operation = BooleanOperation.EQUAL
          ..value = FilterPredicateValueBoolean((b) => b..defaultValue = false)
              .toBuilder(),
      ),
  );

  static final defaultDeviceFields = BuiltList<EntityKey>([
    EntityKey(
      (b) => b
        ..type = EntityKeyType.ENTITY_FIELD
        ..key = 'name',
    ),
    EntityKey(
      (b) => b
        ..type = EntityKeyType.ENTITY_FIELD
        ..key = 'type',
    ),
    EntityKey(
      (b) => b
        ..type = EntityKeyType.ENTITY_FIELD
        ..key = 'label',
    ),
    EntityKey(
      (b) => b
        ..type = EntityKeyType.ENTITY_FIELD
        ..key = 'createdTime',
    ),
  ]);

  static final defaultDeviceAttributes = BuiltList<EntityKey>([
    EntityKey(
      (b) => b
        ..type = EntityKeyType.ATTRIBUTE
        ..key = 'active',
    ),
  ]);

  static Future<int> countDevices(
    ThingsboardClient tbClient, {
    String? deviceType,
    bool? active,
  }) async {
    BuiltList<KeyFilter>? keyFilters;
    if (active != null) {
      keyFilters = BuiltList<KeyFilter>([
        if (active) activeDeviceKeyFilter else inactiveDeviceKeyFilter,
      ]);
    }

    final deviceCountQuery = EntityCountQuery(
      (b) => b
        ..entityFilter = deviceFilter(deviceType)
        ..keyFilters = keyFilters?.toBuilder(),
    );

    final response = await tbClient
        .getEntityQueryControllerApi()
        .countEntitiesByQuery(entityCountQuery: deviceCountQuery);
    return response.data ?? 0;
  }

  static EntityDataQuery createEntityNameQuery(String entityType, String id) {
    return EntityDataQuery(
      (b) => b
        ..entityFilter = SingleEntityFilter(
          (b) => b
            ..singleEntity = AliasEntityId(
              (b) => b
                ..entityType = entityType
                ..id = id,
            ).toBuilder(),
        )
        ..entityFields = BuiltList<EntityKey>([
          EntityKey(
            (b) => b
              ..type = EntityKeyType.ENTITY_FIELD
              ..key = 'name',
          ),
        ]).toBuilder()
        ..pageLink = EntityDataPageLink((b) => b..pageSize = 1).toBuilder(),
    );
  }

  static EntityFilter deviceFilter(String? deviceType) => deviceType != null
      ? DeviceTypeFilter(
          (b) => b
            ..deviceTypes = ListBuilder<String>([deviceType])
            ..deviceNameFilter = '',
        )
      : EntityTypeFilter((b) => b..entityType = EntityType.DEVICE);

  /// Entity data sort order for [sort]: every option sorts by an entity
  /// field (`createdTime` or `name`).
  static EntityDataSortOrder deviceSortOrder(EntitySortOption sort) {
    EntityDataSortOrder order(EntityKeyType type, String key, Direction d) =>
        EntityDataSortOrder(
          (b) => b
            ..key = EntityKey(
              (b) => b
                ..type = type
                ..key = key,
            ).toBuilder()
            ..direction = d,
        );
    return switch (sort) {
      // The device list has no server order of its own.
      EntitySortOption.newestFirst || EntitySortOption.serverOrder => order(
        EntityKeyType.ENTITY_FIELD,
        'createdTime',
        Direction.DESC,
      ),
      EntitySortOption.oldestFirst => order(
        EntityKeyType.ENTITY_FIELD,
        'createdTime',
        Direction.ASC,
      ),
      EntitySortOption.nameAsc => order(
        EntityKeyType.ENTITY_FIELD,
        'name',
        Direction.ASC,
      ),
      EntitySortOption.nameDesc => order(
        EntityKeyType.ENTITY_FIELD,
        'name',
        Direction.DESC,
      ),
    };
  }

  static EntityDataQuery createDefaultDeviceQuery({
    int pageSize = 20,
    String? searchText,
    String? deviceType,
    bool? active,
  }) {
    BuiltList<KeyFilter>? keyFilters;
    if (active != null) {
      keyFilters = BuiltList<KeyFilter>([
        if (active) activeDeviceKeyFilter else inactiveDeviceKeyFilter,
      ]);
    }

    return EntityDataQuery(
      (b) => b
        ..entityFilter = deviceFilter(deviceType)
        ..keyFilters = keyFilters?.toBuilder()
        ..entityFields = defaultDeviceFields.toBuilder()
        ..latestValues = defaultDeviceAttributes.toBuilder()
        ..pageLink = EntityDataPageLink(
          (b) => b
            ..pageSize = pageSize
            ..textSearch = searchText
            ..sortOrder = deviceSortOrder(EntitySortOption.newestFirst)
                .toBuilder(),
        ).toBuilder(),
    );
  }
}

/// `field()` / `attribute()` accessors on [EntityData].
extension EntityDataHelpers on EntityData {
  String? field(String key) => latest?['ENTITY_FIELD']?[key]?.value;
  String? attribute(String key) => latest?['ATTRIBUTE']?[key]?.value;
}
