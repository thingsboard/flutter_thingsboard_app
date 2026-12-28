// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/themes/design_tokens.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_control_filters_button.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_filter_widget.dart';
import 'package:thingsboard_app/utils/ui/ui_utils.dart';

/// What an entity list shows: a set of picked values (an empty set shows all)
/// and a sort order.
@immutable
class EntityListFilters<T> {
  const EntityListFilters({
    this.picked = const {},
    this.sort = EntitySortOption.newestFirst,
  });

  final Set<T> picked;
  final EntitySortOption sort;

  /// Nothing picked and the list's default order, the first of [sortOptions];
  /// a list with no orders to pick from has only its own.
  bool isDefaultFor(List<EntitySortOption> sortOptions) =>
      picked.isEmpty && (sortOptions.isEmpty || sort == sortOptions.first);

  EntityListFilters<T> copyWith({Set<T>? picked, EntitySortOption? sort}) =>
      EntityListFilters(picked: picked ?? this.picked, sort: sort ?? this.sort);

  @override
  bool operator ==(Object other) =>
      other is EntityListFilters<T> &&
      setEquals(other.picked, picked) &&
      other.sort == sort;

  @override
  int get hashCode => Object.hash(Object.hashAllUnordered(picked), sort);
}

/// The values a list can be narrowed to, such as device profiles.
class EntityFilterSection<T> {
  const EntityFilterSection({
    required this.title,
    required this.allLabel,
    required this.loadItems,
    required this.label,
    this.multiselect = false,
  });

  final String title;
  final String allLabel;
  final Future<List<T>> Function() loadItems;
  final String Function(BuildContext context, T item) label;
  final bool multiselect;
}

/// One button that opens the sort order and the filters of a list.
class EntityListFiltersButton<T> extends StatelessWidget {
  const EntityListFiltersButton({
    required this.filters,
    required this.onChanged,
    this.section,
    this.sortOptions = EntitySortOption.entityOptions,
    super.key,
  });

  final EntityListFilters<T> filters;
  final ValueChanged<EntityListFilters<T>> onChanged;
  final EntityFilterSection<T>? section;

  /// The orders to offer; with fewer than two there is no sort block.
  final List<EntitySortOption> sortOptions;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: S.of(context).filters,
      icon: Badge(
        isLabelVisible: !filters.isDefaultFor(sortOptions),
        smallSize: 8,
        // The dot of the alarm filters button.
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.filter_list),
      ),
      onPressed: () async {
        final picked = await Navigator.of(context, rootNavigator: true)
            .push<EntityListFilters<T>>(
              MaterialPageRoute(
                builder: (_) => EntityListFiltersPage<T>(
                  initial: filters,
                  section: section,
                  sortOptions: sortOptions,
                ),
              ),
            );
        if (picked != null && picked != filters) {
          onChanged(picked);
        }
      },
    );
  }
}

class EntityListFiltersPage<T> extends StatefulWidget {
  const EntityListFiltersPage({
    required this.initial,
    required this.sortOptions,
    this.section,
    super.key,
  });

  final EntityListFilters<T> initial;
  final EntityFilterSection<T>? section;
  final List<EntitySortOption> sortOptions;

  @override
  State<EntityListFiltersPage<T>> createState() =>
      _EntityListFiltersPageState<T>();
}

class _EntityListFiltersPageState<T> extends State<EntityListFiltersPage<T>> {
  late EntityListFilters<T> _draft = widget.initial;
  Future<List<T>>? _items;
  bool _itemsFailed = false;

  /// Loaded once per page, and again after a failed load.
  Future<List<T>> _loadItems(EntityFilterSection<T> section) {
    if (_items == null || _itemsFailed) {
      _itemsFailed = false;
      final items = section.loadItems();
      items.then(
        (_) {},
        onError: (_) {
          _itemsFailed = true;
        },
      );
      _items = items;
    }
    return _items!;
  }

  void _reset() => setState(
    () => _draft = EntityListFilters<T>(
      sort: widget.sortOptions.firstOrNull ?? _draft.sort,
    ),
  );

  void _pick(Set<T> picked) =>
      setState(() => _draft = _draft.copyWith(picked: picked));

  void _openPicker(EntityFilterSection<T> section) {
    UiUtils.showModalBottomSheet<void>(
      context: context,
      topControl: const SizedBox.shrink(),
      builder: (_) => _PickerSheet<T>(
        section: section,
        items: _loadItems(section),
        initial: _draft.picked,
        onChanged: _pick,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    final section = widget.section;
    return Scaffold(
      // A plain AppBar: TbAppBar reads GoRouterState, and this route is pushed
      // on the root navigator outside go_router.
      appBar: AppBar(
        // The layout of TbAppBar.
        leadingWidth: 40,
        titleSpacing: 4,
        centerTitle: false,
        elevation: 8,
        shadowColor: const Color(0xFFFFFFFF).withAlpha(150),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: navigator.pop,
        ),
        title: Text(S.of(context).filters),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 12,
                    children: [
                      if (widget.sortOptions.length > 1)
                        AlarmFilterWidget(
                          filterTitle: S.of(context).sortBy,
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final option in widget.sortOptions)
                                _FilterChip(
                                  label: option.label(context),
                                  selected: _draft.sort == option,
                                  onTap: () => setState(
                                    () =>
                                        _draft = _draft.copyWith(sort: option),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      if (section != null)
                        AlarmFilterWidget(
                          filterTitle: section.title,
                          child: section.multiselect
                              ? _PickedField<T>(
                                  section: section,
                                  picked: _draft.picked,
                                  onTap: () => _openPicker(section),
                                  onRemove: (item) =>
                                      _pick({..._draft.picked}..remove(item)),
                                )
                              : _PickedValueField<T>(
                                  section: section,
                                  picked: _draft.picked.firstOrNull,
                                  onTap: () => _openPicker(section),
                                ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              AlarmControlFiltersButton(
                onResetTap: _draft.isDefaultFor(widget.sortOptions)
                    ? null
                    : _reset,
                onCancelTap: navigator.pop,
                onUpdateTap: _draft == widget.initial
                    ? null
                    : () => navigator.pop(_draft),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The picked value, or the all label, in the style of the alarm assignee
/// filter. A tap opens the picker.
class _PickedValueField<T> extends StatelessWidget {
  const _PickedValueField({
    required this.section,
    required this.picked,
    required this.onTap,
  });

  final EntityFilterSection<T> section;
  final T? picked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final picked = this.picked;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        constraints: const BoxConstraints(minHeight: 38),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black.withValues(alpha: 0.12)),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          picked == null ? section.allLabel : section.label(context, picked),
          style: TextStyle(
            fontSize: 14,
            color: Colors.black.withValues(alpha: picked == null ? 0.38 : 0.87),
          ),
        ),
      ),
    );
  }
}

/// The picked values as removable chips, in the style of the alarm type
/// filter. A tap anywhere opens the picker.
class _PickedField<T> extends StatelessWidget {
  const _PickedField({
    required this.section,
    required this.picked,
    required this.onTap,
    required this.onRemove,
  });

  final EntityFilterSection<T> section;
  final Set<T> picked;
  final VoidCallback onTap;
  final ValueChanged<T> onRemove;

  @override
  Widget build(BuildContext context) {
    final hint = TextStyle(
      fontSize: 14,
      color: Colors.black.withValues(alpha: 0.38),
    );
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        constraints: const BoxConstraints(minHeight: 38),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black.withValues(alpha: 0.12)),
          borderRadius: BorderRadius.circular(4),
        ),
        child: picked.isEmpty
            ? Text(section.allLabel, style: hint)
            : Wrap(
                spacing: 12,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (final item in picked)
                    Container(
                      padding: const EdgeInsetsDirectional.only(
                        start: 12,
                        end: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.black.withValues(alpha: 0.04),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              section.label(context, item),
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black.withValues(alpha: 0.87),
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: MaterialLocalizations.of(context)
                                .deleteButtonTooltip,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                            icon: Icon(
                              Icons.close,
                              size: 20,
                              color: Colors.black.withValues(alpha: 0.54),
                            ),
                            onPressed: () => onRemove(item),
                          ),
                        ],
                      ),
                    ),
                  // The "+ Alarm type" link of the alarm type filter.
                  Text('+ ${S.of(context).type}', style: hint),
                ],
              ),
      ),
    );
  }
}

/// A searchable list of the values to pick from.
class _PickerSheet<T> extends StatefulWidget {
  const _PickerSheet({
    required this.section,
    required this.items,
    required this.initial,
    required this.onChanged,
  });

  final EntityFilterSection<T> section;
  final Future<List<T>> items;
  final Set<T> initial;
  final ValueChanged<Set<T>> onChanged;

  @override
  State<_PickerSheet<T>> createState() => _PickerSheetState<T>();
}

class _PickerSheetState<T> extends State<_PickerSheet<T>> {
  late Set<T> _picked = widget.initial;
  String _query = '';

  void _tap(T? item) {
    final Set<T> picked;
    if (item == null) {
      picked = {};
    } else if (!widget.section.multiselect) {
      picked = {item};
    } else if (_picked.contains(item)) {
      picked = {..._picked}..remove(item);
    } else {
      picked = {..._picked, item};
    }
    setState(() => _picked = picked);
    widget.onChanged(picked);
    if (!widget.section.multiselect || item == null) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final section = widget.section;
    final media = MediaQuery.of(context);
    final primary = Theme.of(context).primaryColor;
    Widget row(String label, {required bool picked, required T? item}) =>
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _tap(item),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
              ),
              if (picked)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 8),
                  child: Icon(Icons.check, color: primary),
                ),
            ],
          ),
        );
    return Padding(
      padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: media.size.height * 0.7),
        child: SafeArea(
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
                        section.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: Navigator.of(context).pop,
                    ),
                  ],
                ),
              ),
              // The search box of the alarm type and assignee pickers.
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.12),
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                margin: const EdgeInsets.only(left: 12, right: 12, bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        onChanged: (text) =>
                            setState(() => _query = text.trim().toLowerCase()),
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          hintStyle: TextStyle(
                            color: Colors.black.withValues(alpha: 0.38),
                            fontSize: 14,
                          ),
                          hintText: S.of(context).search,
                          contentPadding: const EdgeInsets.fromLTRB(
                            16,
                            12,
                            16,
                            12,
                          ),
                          isDense: true,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.search,
                      color: Colors.black.withValues(alpha: 0.54),
                    ),
                    const SizedBox(width: 16),
                  ],
                ),
              ),
              Flexible(
                child: FutureBuilder<List<T>>(
                  future: widget.items,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData && !snapshot.hasError) {
                      return const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final items = [
                      for (final item in snapshot.data ?? <T>[])
                        if (section
                            .label(context, item)
                            .toLowerCase()
                            .contains(_query))
                          item,
                    ];
                    final rows = [
                      if (_query.isEmpty)
                        row(
                          section.allLabel,
                          picked: _picked.isEmpty,
                          item: null,
                        ),
                      for (final item in items)
                        row(
                          section.label(context, item),
                          picked: _picked.contains(item),
                          item: item,
                        ),
                    ];
                    return ListView.separated(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: rows.length,
                      itemBuilder: (_, index) => rows[index],
                      separatorBuilder: (_, _) =>
                          const Divider(thickness: 1, height: 32),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A toggle in the style of the alarm filter chips.
class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onTap,
      label: Text(
        label,
        style: selected
            ? const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              )
            : TextStyle(
                color: Colors.black.withValues(alpha: 0.38),
                fontWeight: FontWeight.w400,
                fontSize: 13,
              ),
      ),
      icon: selected ? const Icon(Icons.check) : const SizedBox.shrink(),
      style: FilledButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsetsDirectional.only(
          top: 6,
          bottom: 6,
          start: 12,
          end: 24,
        ),
        minimumSize: const Size(0, DesignTokens.buttonHeightSmall),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: selected ? null : Colors.black.withValues(alpha: 0.06),
      ),
    );
  }
}
