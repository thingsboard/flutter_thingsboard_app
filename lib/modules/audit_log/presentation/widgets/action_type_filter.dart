// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_control_filters_button.dart';
import 'package:thingsboard_app/utils/translation_utils.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

/// The action types an audit log can be filtered by, in the server's order.
///
/// The Community Grant types exist on the server only to read rows written by
/// Community Edition, and the web UI doesn't offer them either. Non-Production
/// Use Confirmed exists only on Community Edition: a Professional Edition
/// server rejects the whole request when it is asked for.
final List<ActionType> auditLogActionTypes = [
  for (final type in ActionType.values)
    if (!_notOffered.contains(type)) type,
];

final _notOffered = {
  ActionType.unknownDefaultOpenApi,
  ActionType.COMMUNITY_GRANT_OFFLINE_CHECKER_RUN,
  ActionType.COMMUNITY_GRANT_REQUEST_ACCESS,
  ActionType.COMMUNITY_GRANT_ENROLLMENT,
  ActionType.NON_PRODUCTION_CONFIRMED,
};

/// The `actionTypes` request parameter and the `types` route parameter: the
/// names joined by commas, or null for any type.
String? actionTypesParam(Set<ActionType> types) => types.isEmpty
    ? null
    : auditLogActionTypes.where(types.contains).map((t) => t.name).join(',');

/// The action types a `types` route parameter names, skipping unknown names.
Set<ActionType> actionTypesFromParam(String? param) {
  final names = param?.split(',').toSet() ?? const <String>{};
  return {
    for (final type in auditLogActionTypes)
      if (names.contains(type.name)) type,
  };
}

/// Picks any number of action types; none means any type.
class ActionTypeFilterButton extends StatelessWidget {
  const ActionTypeFilterButton({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final Set<ActionType> selected;
  final ValueChanged<Set<ActionType>> onSelected;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: S.of(context).auditLogTypes,
      icon: Badge(
        isLabelVisible: selected.isNotEmpty,
        smallSize: 8,
        child: const Icon(Icons.filter_list),
      ),
      onPressed: () async {
        final picked = await showModalBottomSheet<Set<ActionType>>(
          context: context,
          showDragHandle: true,
          useRootNavigator: true,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (context) => _ActionTypePicker(selected: selected),
        );
        if (picked != null && !setEquals(picked, selected)) {
          onSelected(picked);
        }
      },
    );
  }
}

class _ActionTypePicker extends StatefulWidget {
  const _ActionTypePicker({required this.selected});

  final Set<ActionType> selected;

  @override
  State<_ActionTypePicker> createState() => _ActionTypePickerState();
}

class _ActionTypePickerState extends State<_ActionTypePicker> {
  late final Set<ActionType> _picked = {...widget.selected};

  /// The types picked before the sheet opened come first, so they're in view.
  late final List<ActionType> _types = [
    ...auditLogActionTypes.where(widget.selected.contains),
    ...auditLogActionTypes.where((t) => !widget.selected.contains(t)),
  ];

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.7,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              S.of(context).auditLogTypes,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
                CheckboxListTile(
                  title: Text(S.of(context).anyType),
                  value: _picked.isEmpty,
                  onChanged: (_) => setState(_picked.clear),
                ),
                for (final type in _types)
                  CheckboxListTile(
                    title: Text(type.getTranslatedActionType(context)),
                    value: _picked.contains(type),
                    onChanged: (checked) => setState(
                      () => checked == true
                          ? _picked.add(type)
                          : _picked.remove(type),
                    ),
                  ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            minimum: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: AlarmControlFiltersButton(
              onResetTap: () => navigator.pop(<ActionType>{}),
              onCancelTap: () => navigator.pop(),
              onUpdateTap: setEquals(_picked, widget.selected)
                  ? null
                  : () => navigator.pop({..._picked}),
            ),
          ),
        ],
      ),
    );
  }
}
