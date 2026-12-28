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
    test('offers the types both editions accept', () {
      expect(auditLogActionTypes.first, ActionType.ADDED);
      expect(
        auditLogActionTypes,
        isNot(
          anyOf(
            contains(ActionType.unknownDefaultOpenApi),
            contains(ActionType.COMMUNITY_GRANT_OFFLINE_CHECKER_RUN),
            contains(ActionType.COMMUNITY_GRANT_REQUEST_ACCESS),
            contains(ActionType.COMMUNITY_GRANT_ENROLLMENT),
            contains(ActionType.NON_PRODUCTION_CONFIRMED),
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
}
