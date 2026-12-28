// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/widgets/title_date_row.dart';

import '../helpers/android_text_scaler.dart';

void main() {
  Future<void> pump(
    WidgetTester tester,
    double textScale, {
    TextScaler? textScaler,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: textScaler ?? TextScaler.linear(textScale)),
            child: const Scaffold(
              body: SizedBox(
                width: 343,
                child: TitleDateRow(
                  title: Text('Warehouse A'),
                  date: Text('2026-12-16'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('the date sits beside the title at normal text sizes', (
    tester,
  ) async {
    await pump(tester, 1);

    final title = tester.getRect(find.text('Warehouse A'));
    final date = tester.getRect(find.text('2026-12-16'));
    expect(date.left, greaterThanOrEqualTo(title.right));
    expect(date.top, title.top);
  });

  testWidgets('the date moves under the title at large text sizes', (
    tester,
  ) async {
    await pump(tester, 3.12);

    expect(tester.takeException(), isNull);
    final title = tester.getRect(find.text('Warehouse A'));
    final date = tester.getRect(find.text('2026-12-16'));
    expect(date.top, greaterThanOrEqualTo(title.bottom));
    expect(title.width, greaterThan(200));
  });

  testWidgets(
    "the date moves under the title at Android's double text size, which "
    'grows large text much less than small text',
    (tester) async {
      await pump(tester, 2, textScaler: const AndroidDoubleTextScaler());

      final title = tester.getRect(find.text('Warehouse A'));
      final date = tester.getRect(find.text('2026-12-16'));
      expect(date.top, greaterThanOrEqualTo(title.bottom));
    },
  );
}
