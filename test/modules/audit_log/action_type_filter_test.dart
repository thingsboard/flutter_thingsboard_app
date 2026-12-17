// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/action_type_filter.dart';
import 'package:thingsboard_app/modules/audit_log/presentation/widgets/audit_logs_base.dart';
import 'package:thingsboard_app/utils/translation_utils.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

void main() {
  group('auditLogActionTypes', () {
    test('offers the types the web UI offers', () {
      expect(auditLogActionTypes.first, ActionType.ADDED);
      expect(
        auditLogActionTypes,
        contains(ActionType.NON_PRODUCTION_CONFIRMED),
      );
      expect(
        auditLogActionTypes,
        isNot(
          anyOf(
            contains(ActionType.unknownDefaultOpenApi),
            contains(ActionType.COMMUNITY_GRANT_OFFLINE_CHECKER_RUN),
            contains(ActionType.COMMUNITY_GRANT_REQUEST_ACCESS),
            contains(ActionType.COMMUNITY_GRANT_ENROLLMENT),
          ),
        ),
      );
    });

    testWidgets('every offered type has a label', (tester) async {
      late List<String> labels;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [S.delegate],
          home: Builder(
            builder: (context) {
              labels = [
                for (final type in auditLogActionTypes)
                  type.getTranslatedActionType(context),
              ];
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(labels, everyElement(isNotEmpty));
    });
  });

  group('action types parameter', () {
    test('any type sends no parameter', () {
      expect(actionTypesParam({}), isNull);
      expect(actionTypesFromParam(null), isEmpty);
    });

    test('names the types in a stable order and reads them back', () {
      final types = {ActionType.LOGOUT, ActionType.LOGIN};
      expect(actionTypesParam(types), 'LOGIN,LOGOUT');
      expect(actionTypesFromParam('LOGIN,LOGOUT'), types);
    });

    test('skips names the app does not know', () {
      expect(actionTypesFromParam('LOGIN,BOGUS'), {ActionType.LOGIN});
    });
  });

  test('changing the types starts again from the first page', () {
    final controller = AuditLogsPageLinkController();
    addTearDown(controller.dispose);
    controller.value.pageKey.page = 3;
    var notified = 0;
    controller.addListener(() => notified++);

    controller.onActionTypes({ActionType.LOGIN});

    expect(controller.actionTypes, {ActionType.LOGIN});
    expect(controller.value.pageKey.page, 0);
    expect(notified, 1);
  });

  group('ActionTypeFilterButton', () {
    Future<List<Set<ActionType>>> pumpButton(
      WidgetTester tester, {
      Set<ActionType> selected = const {},
    }) async {
      final picks = <Set<ActionType>>[];
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [S.delegate],
          home: Scaffold(
            appBar: AppBar(
              actions: [
                ActionTypeFilterButton(
                  selected: selected,
                  onSelected: picks.add,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ActionTypeFilterButton));
      await tester.pumpAndSettle();
      return picks;
    }

    testWidgets('Update applies the checked types', (tester) async {
      final picks = await pumpButton(tester);
      await tester.tap(find.text('Added'));
      await tester.tap(find.text('Deleted'));
      await tester.pump();
      await tester.tap(find.text('Update'));
      await tester.pumpAndSettle();
      expect(picks, [
        {ActionType.ADDED, ActionType.DELETED},
      ]);
    });

    testWidgets('the picked types come first', (tester) async {
      await pumpButton(tester, selected: {ActionType.LOGOUT});
      final tiles = tester.widgetList<CheckboxListTile>(
        find.byType(CheckboxListTile),
      );
      expect((tiles.elementAt(1).title! as Text).data, 'Logout');
      expect(tiles.elementAt(1).value, isTrue);
    });

    testWidgets('Reset applies any type', (tester) async {
      final picks = await pumpButton(tester, selected: {ActionType.ADDED});
      await tester.tap(find.text('Reset'));
      await tester.pumpAndSettle();
      expect(picks, [<ActionType>{}]);
    });

    testWidgets('Cancel keeps the filter', (tester) async {
      final picks = await pumpButton(tester, selected: {ActionType.ADDED});
      await tester.tap(find.text('Deleted'));
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(picks, isEmpty);
    });
  });
}
