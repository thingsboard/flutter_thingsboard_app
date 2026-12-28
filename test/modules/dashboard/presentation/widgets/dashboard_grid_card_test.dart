// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
    String title = 'Rule Engine Statistics',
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
                dashboard: DashboardInfo((b) => b..title = title),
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

  // The cell the Home grid gives a card on an iPhone SE: two columns at the
  // normal text size, one above it.
  for (final (textScale, cell) in [
    (1.0, const Size(156, 150)),
    (2.0, const Size(343, 330)),
    (3.2, const Size(343, 330)),
  ]) {
    testWidgets('a 255-character name takes at most two lines at '
        '${textScale}x', (tester) async {
      final name = List.filled(51, 'Name ').join().substring(0, 255);
      await pumpCard(tester, textScale: textScale, cell: cell, title: name);

      expect(tester.takeException(), isNull);
      final paragraph = tester.renderObject<RenderParagraph>(
        find.descendant(
          of: find.byType(AutoSizeText),
          matching: find.byType(RichText),
        ),
      );
      expect(paragraph.maxLines, lessThanOrEqualTo(2));
      // Both lines are shown, not cut off by the title band.
      expect(
        paragraph.textSize.height,
        lessThanOrEqualTo(paragraph.size.height + 0.5),
      );
    });
  }
}
