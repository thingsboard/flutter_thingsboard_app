// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/core/entity/entity_list_filters.dart';
import 'package:thingsboard_app/generated/l10n.dart';

void main() {
  EntityFilterSection<String> section({bool multiselect = false}) =>
      EntityFilterSection(
        title: 'Profile',
        allLabel: 'All',
        loadItems: () async => ['Sensor', 'Meter'],
        label: (_, name) => name,
        multiselect: multiselect,
      );

  Future<List<EntityListFilters<String>>> pumpButton(
    WidgetTester tester, {
    EntityListFilters<String> filters = const EntityListFilters(),
    EntityFilterSection<String>? section,
    List<EntitySortOption> sortOptions = EntitySortOption.entityOptions,
    bool open = true,
  }) async {
    final changes = <EntityListFilters<String>>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        home: Scaffold(
          appBar: AppBar(
            actions: [
              EntityListFiltersButton<String>(
                filters: filters,
                section: section,
                sortOptions: sortOptions,
                onChanged: changes.add,
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    if (open) {
      await tester.tap(find.byIcon(Icons.filter_list));
      await tester.pumpAndSettle();
    }
    return changes;
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.tap(find.text(text));
    await tester.pump();
  }

  /// Opens the picker from the field showing [shown] and picks [item].
  Future<void> pickOne(WidgetTester tester, String shown, String item) async {
    await tester.tap(find.text(shown));
    await tester.pumpAndSettle();
    await tester.tap(find.text(item).last);
    await tester.pumpAndSettle();
  }

  Future<void> pickSeveral(WidgetTester tester, List<String> items) async {
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    for (final item in items) {
      await tester.tap(find.text(item).last);
      await tester.pumpAndSettle();
    }
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
  }

  bool isEnabled(WidgetTester tester, String label) {
    final button = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text(label),
        matching: find.bySubtype<ButtonStyleButton>(),
      ),
    );
    return button.enabled;
  }

  testWidgets('Update applies the sort and the profile', (tester) async {
    final changes = await pumpButton(tester, section: section());
    await tapText(tester, 'Name: A–Z');
    await pickOne(tester, 'All', 'Sensor');
    await tapText(tester, 'Update');
    await tester.pumpAndSettle();
    expect(changes, [
      const EntityListFilters(
        picked: {'Sensor'},
        sort: EntitySortOption.nameAsc,
      ),
    ]);
  });

  testWidgets('one profile at a time, several types when multiselect', (
    tester,
  ) async {
    var changes = await pumpButton(tester, section: section());
    await pickOne(tester, 'All', 'Sensor');
    await pickOne(tester, 'Sensor', 'Meter');
    await tapText(tester, 'Update');
    await tester.pumpAndSettle();
    expect(changes.single.picked, {'Meter'});

    changes = await pumpButton(tester, section: section(multiselect: true));
    await pickSeveral(tester, ['Sensor', 'Meter']);
    await tapText(tester, 'Update');
    await tester.pumpAndSettle();
    expect(changes.single.picked, {'Sensor', 'Meter'});
  });

  testWidgets('Update is off until something changes', (tester) async {
    await pumpButton(tester);
    expect(isEnabled(tester, 'Update'), isFalse);
    expect(isEnabled(tester, 'Reset'), isFalse);
    await tapText(tester, 'Oldest first');
    expect(isEnabled(tester, 'Update'), isTrue);
    expect(isEnabled(tester, 'Reset'), isTrue);
  });

  testWidgets('Reset then Update shows everything', (tester) async {
    final changes = await pumpButton(
      tester,
      filters: const EntityListFilters(
        picked: {'Meter'},
        sort: EntitySortOption.nameDesc,
      ),
      section: section(),
    );
    await tapText(tester, 'Reset');
    await tapText(tester, 'Update');
    await tester.pumpAndSettle();
    expect(changes, [const EntityListFilters<String>()]);
  });

  testWidgets('Reset goes to the first order the list offers', (tester) async {
    const sortOptions = [
      EntitySortOption.oldestFirst,
      EntitySortOption.nameAsc,
    ];
    final changes = await pumpButton(
      tester,
      filters: const EntityListFilters(sort: EntitySortOption.nameAsc),
      sortOptions: sortOptions,
    );
    await tapText(tester, 'Reset');
    expect(isEnabled(tester, 'Reset'), isFalse);
    await tapText(tester, 'Update');
    await tester.pumpAndSettle();
    expect(changes, [
      const EntityListFilters<String>(sort: EntitySortOption.oldestFirst),
    ]);
  });

  testWidgets('the picker loads the values again after a failure', (
    tester,
  ) async {
    var calls = 0;
    await pumpButton(
      tester,
      section: EntityFilterSection(
        title: 'Profile',
        allLabel: 'All',
        loadItems: () async {
          calls++;
          if (calls == 1) throw Exception('offline');
          return ['Sensor'];
        },
        label: (_, name) => name,
      ),
    );
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.text('Sensor'), findsNothing);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.text('Sensor'), findsOneWidget);
    expect(calls, 2);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(calls, 2);
  });

  testWidgets('Cancel keeps the filters', (tester) async {
    final changes = await pumpButton(tester, section: section());
    await pickOne(tester, 'All', 'Sensor');
    await tapText(tester, 'Cancel');
    await tester.pumpAndSettle();
    expect(changes, isEmpty);
    expect(find.text('Filters'), findsNothing);
  });

  testWidgets('no sort block with a single order', (tester) async {
    await pumpButton(tester, sortOptions: const [], section: section());
    expect(find.text('Sort'), findsNothing);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('the button shows a dot while the list is filtered', (
    tester,
  ) async {
    Badge badge() => tester.widget<Badge>(find.byType(Badge));
    await pumpButton(tester, open: false);
    expect(badge().isLabelVisible, isFalse);
    await pumpButton(
      tester,
      filters: const EntityListFilters(picked: {'Meter'}),
      open: false,
    );
    expect(badge().isLabelVisible, isTrue);
  });

  testWidgets('the picker finds a type by name', (tester) async {
    await pumpButton(tester, section: section(multiselect: true));
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'met');
    await tester.pumpAndSettle();
    expect(find.text('Meter'), findsOneWidget);
    expect(find.text('Sensor'), findsNothing);
  });

  testWidgets('the chip close button removes the profile', (tester) async {
    final changes = await pumpButton(
      tester,
      filters: const EntityListFilters(picked: {'Meter'}),
      section: section(multiselect: true),
    );
    await tester.tap(
      find.descendant(
        of: find.ancestor(of: find.text('Meter'), matching: find.byType(Row)),
        matching: find.byIcon(Icons.close),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('All'), findsOneWidget);
    await tapText(tester, 'Update');
    await tester.pumpAndSettle();
    expect(changes, [const EntityListFilters<String>()]);
  });

  testWidgets('"+ Type" adds more when several can be picked', (tester) async {
    await pumpButton(
      tester,
      filters: const EntityListFilters(picked: {'Meter'}),
      section: section(multiselect: true),
    );
    await tester.tap(find.text('+ Type'));
    await tester.pumpAndSettle();
    expect(find.text('Search'), findsOneWidget);
  });

  testWidgets('one profile shows as text, not chips', (tester) async {
    final changes = await pumpButton(
      tester,
      filters: const EntityListFilters(picked: {'Meter'}),
      section: section(),
    );
    expect(find.text('Meter'), findsOneWidget);
    expect(find.text('+ Type'), findsNothing);
    expect(find.byIcon(Icons.close), findsNothing);
    await pickOne(tester, 'Meter', 'All');
    await tapText(tester, 'Update');
    await tester.pumpAndSettle();
    expect(changes, [const EntityListFilters<String>()]);
  });
}
