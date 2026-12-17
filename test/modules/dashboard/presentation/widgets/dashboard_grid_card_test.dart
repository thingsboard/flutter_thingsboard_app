// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_grid_card.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class MockTranslations extends Mock implements ICustomTranslationService {}

void main() {
  setUp(() {
    final translations = MockTranslations();
    when(() => translations.translate(any()))
        .thenAnswer((call) => call.positionalArguments.first as String? ?? '');
    getIt.registerSingleton<ICustomTranslationService>(translations);
    addTearDown(getIt.reset);
  });

  Future<void> pumpCard(
    WidgetTester tester, {
    required double textScale,
    Size cell = const Size(156, 150),
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: textScale,
          maxScaleFactor: textScale,
          child: Center(
            child: SizedBox.fromSize(
              size: cell,
              child: DashboardGridCard(
                dashboard: DashboardInfo(
                  (b) => b..title = 'Rule Engine Statistics',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  int titleLines(WidgetTester tester) =>
      tester.widget<AutoSizeText>(find.byType(AutoSizeText)).maxLines!;

  testWidgets('at the normal text size the title takes one line', (
    tester,
  ) async {
    await pumpCard(tester, textScale: 1);

    expect(titleLines(tester), 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('at a large text size the title gets a second line', (
    tester,
  ) async {
    await pumpCard(tester, textScale: 2);

    expect(titleLines(tester), 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('at the largest text size a small card does not overflow', (
    tester,
  ) async {
    await pumpCard(tester, textScale: 3.2, cell: const Size(147, 120));

    expect(tester.takeException(), isNull);
  });
}
