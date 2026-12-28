// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/generated/l10n.dart';

void main() {
  Future<List<EntitySortOption>> pumpButton(
    WidgetTester tester, {
    EntitySortOption sort = EntitySortOption.newestFirst,
    List<EntitySortOption> options = EntitySortOption.entityOptions,
  }) async {
    final changes = <EntitySortOption>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        home: Scaffold(
          appBar: AppBar(
            actions: [
              EntitySortButton(
                sort: sort,
                options: options,
                onChanged: changes.add,
              ),
            ],
          ),
        ),
      ),
    );
    return changes;
  }

  Finder check(String label) => find.descendant(
    of: find.ancestor(of: find.text(label), matching: find.byType(Row)),
    matching: find.byIcon(Icons.check),
  );

  bool dotShown(WidgetTester tester) =>
      tester.widget<Badge>(find.byType(Badge)).isLabelVisible;

  testWidgets('the sheet lists the orders and marks the current one', (
    tester,
  ) async {
    await pumpButton(tester);
    await tester.tap(find.byIcon(Icons.swap_vert));
    await tester.pumpAndSettle();
    expect(find.text('Sort'), findsOneWidget);
    for (final label in [
      'Newest first',
      'Oldest first',
      'Name: A–Z',
      'Name: Z–A',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(check('Newest first'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('a tap picks the order and closes the sheet', (tester) async {
    final changes = await pumpButton(tester);
    await tester.tap(find.byIcon(Icons.swap_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Name: A–Z'));
    await tester.pumpAndSettle();
    expect(changes, [EntitySortOption.nameAsc]);
    expect(find.byType(EntitySortSheet), findsNothing);
  });

  testWidgets('the current order or close changes nothing', (tester) async {
    final changes = await pumpButton(tester);
    await tester.tap(find.byIcon(Icons.swap_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Newest first'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.swap_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(changes, isEmpty);
  });

  testWidgets('a dot shows when the order is not the default', (tester) async {
    await pumpButton(tester);
    expect(dotShown(tester), isFalse);
    await pumpButton(tester, sort: EntitySortOption.oldestFirst);
    expect(dotShown(tester), isTrue);
  });

  testWidgets('dashboards start with the server order', (tester) async {
    await pumpButton(
      tester,
      sort: EntitySortOption.serverOrder,
      options: EntitySortOption.dashboardOptions,
    );
    expect(dotShown(tester), isFalse);
    await tester.tap(find.byIcon(Icons.swap_vert));
    await tester.pumpAndSettle();
    expect(check('Default'), findsOneWidget);
    expect(find.text('Newest first'), findsOneWidget);
  });
}
