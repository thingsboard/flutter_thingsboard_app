// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/utils/ui/ui_utils.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

/// The orders an entity list can be sorted in.
enum EntitySortOption {
  newestFirst,
  oldestFirst,
  nameAsc,
  nameDesc,

  /// No sort order: the server's own, such as the mobile order of dashboards.
  serverOrder;

  /// The orders of the entity lists; the first is the default.
  static const entityOptions = [newestFirst, oldestFirst, nameAsc, nameDesc];

  /// The orders of the dashboards list; the first is the default.
  static const dashboardOptions = [
    serverOrder,
    nameAsc,
    nameDesc,
    newestFirst,
    oldestFirst,
  ];

  /// The option a route's `sort` query parameter names when [options] offers
  /// it, otherwise the list's default, the first of [options].
  static EntitySortOption fromName(
    String? name, [
    List<EntitySortOption> options = entityOptions,
  ]) {
    final named = values.asNameMap()[name];
    return options.contains(named) ? named! : options.first;
  }

  String label(BuildContext context) => switch (this) {
    newestFirst => S.of(context).sortNewestFirst,
    oldestFirst => S.of(context).sortOldestFirst,
    nameAsc => S.of(context).sortNameAsc,
    nameDesc => S.of(context).sortNameDesc,
    serverOrder => S.of(context).sortDefault,
  };

  /// The page link sort order; [nameProperty] is `title` for customers and
  /// dashboards.
  SortOrder? toSortOrder({String nameProperty = 'name'}) => switch (this) {
    oldestFirst => SortOrder('createdTime', Direction.ASC),
    nameAsc => SortOrder(nameProperty, Direction.ASC),
    nameDesc => SortOrder(nameProperty, Direction.DESC),
    newestFirst => SortOrder('createdTime', Direction.DESC),
    serverOrder => null,
  };
}

/// A sort icon that opens the orders of a list in a bottom sheet. A dot shows
/// when the list is not in its default order, the first of [options].
class EntitySortButton extends StatelessWidget {
  const EntitySortButton({
    required this.sort,
    required this.onChanged,
    this.options = EntitySortOption.entityOptions,
    super.key,
  });

  final EntitySortOption sort;
  final ValueChanged<EntitySortOption> onChanged;
  final List<EntitySortOption> options;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: S.of(context).sortBy,
      icon: Badge(
        isLabelVisible: sort != options.first,
        smallSize: 8,
        // The dot of the alarm filters button.
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.swap_vert),
      ),
      onPressed: () async {
        final picked = await UiUtils.showModalBottomSheet<EntitySortOption>(
          context: context,
          // Over the bottom bar: the list pages live in the shell's navigator.
          useRootNavigator: true,
          topControl: const SizedBox.shrink(),
          builder: (_) => EntitySortSheet(sort: sort, options: options),
        );
        if (picked != null && picked != sort) {
          onChanged(picked);
        }
      },
    );
  }
}

/// The orders of a list, in the style of the alarm filter pickers. A tap
/// closes the sheet with the picked order.
class EntitySortSheet extends StatelessWidget {
  const EntitySortSheet({required this.sort, required this.options, super.key});

  final EntitySortOption sort;
  final List<EntitySortOption> options;

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    final primary = Theme.of(context).primaryColor;
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 16,
              top: 12,
              end: 8,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    S.of(context).sortBy,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: navigator.pop,
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: options.length,
              separatorBuilder: (_, _) =>
                  const Divider(thickness: 1, height: 32),
              itemBuilder: (_, index) {
                final option = options[index];
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => navigator.pop(option),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          option.label(context),
                          style: const TextStyle(fontSize: 16, height: 1.5),
                        ),
                      ),
                      if (option == sort)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(start: 8),
                          child: Icon(Icons.check, color: primary),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
