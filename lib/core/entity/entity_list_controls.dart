// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

/// The orders an entity list can be sorted in; the first is the default.
enum EntitySortOption {
  newestFirst,
  oldestFirst,
  nameAsc,
  nameDesc;

  /// The option a route's `sort` query parameter names, or the default.
  static EntitySortOption fromName(String? name) =>
      values.asNameMap()[name] ?? newestFirst;

  String label(BuildContext context) => switch (this) {
    newestFirst => S.of(context).sortNewestFirst,
    oldestFirst => S.of(context).sortOldestFirst,
    nameAsc => S.of(context).sortNameAsc,
    nameDesc => S.of(context).sortNameDesc,
  };

  /// The page link sort order; [nameProperty] is `title` for customers and
  /// dashboards.
  SortOrder toSortOrder({String nameProperty = 'name'}) => switch (this) {
    oldestFirst => SortOrder('createdTime', Direction.ASC),
    nameAsc => SortOrder(nameProperty, Direction.ASC),
    nameDesc => SortOrder(nameProperty, Direction.DESC),
    newestFirst => SortOrder('createdTime', Direction.DESC),
  };
}

class EntitySortButton extends StatelessWidget {
  const EntitySortButton({
    required this.selected,
    required this.onSelected,
    this.options = EntitySortOption.values,
    super.key,
  });

  final EntitySortOption selected;
  final ValueChanged<EntitySortOption> onSelected;

  /// The orders to offer; lists without a name to sort by leave out A–Z.
  final List<EntitySortOption> options;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: S.of(context).sortBy,
      icon: Badge(
        isLabelVisible: selected != EntitySortOption.newestFirst,
        smallSize: 8,
        child: const Icon(Icons.sort),
      ),
      onPressed: () async {
        final picked = await showModalBottomSheet<EntitySortOption>(
          context: context,
          showDragHandle: true,
          useRootNavigator: true,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (context) => _PickerSheet(
            title: S.of(context).sortBy,
            children: [
              for (final option in options)
                _PickerTile(
                  label: option.label(context),
                  selected: option == selected,
                  onTap: () => Navigator.of(context).pop(option),
                ),
            ],
          ),
        );
        if (picked != null && picked != selected) {
          onSelected(picked);
        }
      },
    );
  }
}

/// A bottom sheet list under a [title], shared by the sort and filter pickers.
class _PickerSheet extends StatelessWidget {
  const _PickerSheet({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.7,
      ),
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(title, style: Theme.of(context).textTheme.titleMedium),
          ),
          ...children,
        ],
      ),
    );
  }
}

class _PickerTile extends StatelessWidget {
  const _PickerTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      trailing: selected
          ? Icon(Icons.check, color: Theme.of(context).primaryColor)
          : null,
      selected: selected,
      onTap: onTap,
    );
  }
}

/// Picks one profile name, or none for all profiles, from [loadProfiles].
class ProfileFilterButton extends StatelessWidget {
  const ProfileFilterButton({
    required this.selected,
    required this.loadProfiles,
    required this.onSelected,
    super.key,
  });

  final String? selected;
  final Future<List<String>> Function() loadProfiles;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: S.of(context).filterByProfile,
      icon: Badge(
        isLabelVisible: selected != null,
        smallSize: 8,
        child: const Icon(Icons.filter_list),
      ),
      onPressed: () async {
        final picked = await showModalBottomSheet<_ProfilePick>(
          context: context,
          showDragHandle: true,
          useRootNavigator: true,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (context) =>
              _ProfilePicker(selected: selected, loadProfiles: loadProfiles),
        );
        if (picked != null && picked.name != selected) {
          onSelected(picked.name);
        }
      },
    );
  }
}

class _ProfilePick {
  const _ProfilePick(this.name);
  final String? name;
}

class _ProfilePicker extends StatefulWidget {
  const _ProfilePicker({required this.selected, required this.loadProfiles});

  final String? selected;
  final Future<List<String>> Function() loadProfiles;

  @override
  State<_ProfilePicker> createState() => _ProfilePickerState();
}

class _ProfilePickerState extends State<_ProfilePicker> {
  late final Future<List<String>> _profiles = widget.loadProfiles();

  Widget _tile(BuildContext context, String? name) => _PickerTile(
    label: name ?? S.of(context).allProfiles,
    selected: name == widget.selected,
    onTap: () => Navigator.of(context).pop(_ProfilePick(name)),
  );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: _profiles,
      builder: (context, snapshot) {
        final names = snapshot.data;
        return _PickerSheet(
          title: S.of(context).filterByProfile,
          children: [
            _tile(context, null),
            if (names == null && !snapshot.hasError)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              )
            else
              for (final name in names ?? const <String>[])
                _tile(context, name),
          ],
        );
      },
    );
  }
}
