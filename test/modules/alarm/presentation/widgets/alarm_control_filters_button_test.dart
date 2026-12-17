// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_control_filters_button.dart';

void main() {
  final s = lookupS(const Locale('en'));

  Future<void> pumpButtons(
    WidgetTester tester,
    double textScale, {
    double width = 375,
  }) async {
    // An iPhone SE in portrait unless [width] says otherwise.
    tester.view
      ..devicePixelRatio = 2
      ..physicalSize = Size(width * 2, 667 * 2);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: S.localizationsDelegates,
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: textScale,
          maxScaleFactor: textScale,
          child: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AlarmControlFiltersButton(
                  onResetTap: () {},
                  onCancelTap: () {},
                  onUpdateTap: () {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Rect buttonRect(WidgetTester tester, String label) => tester.getRect(
    find.ancestor(
      of: find.text(label),
      matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
    ),
  );

  testWidgets('at the normal text size the buttons share one row', (
    tester,
  ) async {
    // The test font draws every glyph as a square, much wider than Roboto,
    // so a large phone stands in for a small one here.
    await pumpButtons(tester, 1, width: 430);

    final reset = buttonRect(tester, s.reset);
    final update = buttonRect(tester, s.update);
    expect(tester.takeException(), isNull);
    expect(reset.center.dy, closeTo(update.center.dy, 0.5));
    expect(reset.left, lessThan(update.left));
  });

  testWidgets('at the largest text size the buttons stack and all fit', (
    tester,
  ) async {
    await pumpButtons(tester, 3.1);

    expect(tester.takeException(), isNull);
    final update = buttonRect(tester, s.update);
    final cancel = buttonRect(tester, s.cancel);
    final reset = buttonRect(tester, s.reset);
    for (final rect in [update, cancel, reset]) {
      expect(rect.left, greaterThanOrEqualTo(16));
      expect(rect.right, lessThanOrEqualTo(375 - 16));
      expect(rect.height, greaterThanOrEqualTo(40));
      expect(rect.center.dx, closeTo(375 / 2, 0.5));
    }
    expect(update.bottom, lessThanOrEqualTo(cancel.top));
    expect(cancel.bottom, lessThanOrEqualTo(reset.top));
  });

  testWidgets('on a tablet the buttons keep one row even at the largest text '
      'size', (tester) async {
    await pumpButtons(tester, 3.1, width: 1032);

    expect(tester.takeException(), isNull);
    final reset = buttonRect(tester, s.reset);
    final cancel = buttonRect(tester, s.cancel);
    final update = buttonRect(tester, s.update);
    expect(reset.center.dy, closeTo(update.center.dy, 0.5));
    expect(cancel.center.dy, closeTo(update.center.dy, 0.5));
    expect(reset.left, lessThan(cancel.left));
    expect(cancel.right, lessThan(update.left));
  });
}
