// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/modules/notification/presentation/widgets/filter_segmented_button.dart';

void main() {
  Future<void> pump(WidgetTester tester, double textScale) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: Scaffold(
              body: Column(
                children: [
                  FilterSegmentedButton<int>(
                    selected: 0,
                    onSelectionChanged: (_) {},
                    segments: const [
                      FilterSegments(label: 'Unread', value: 0),
                      FilterSegments(label: 'All', value: 1),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('keeps its height at the normal text size', (tester) async {
    await pump(tester, 1);

    expect(tester.getSize(find.byType(FilterSegmentedButton<int>)).height, 32);
  });

  testWidgets('grows with the text instead of clipping it', (tester) async {
    await pump(tester, 3.12);

    for (final label in ['Unread', 'All']) {
      final paragraph = tester.renderObject<RenderParagraph>(
        find.descendant(of: find.text(label), matching: find.byType(RichText)),
      );
      expect(
        paragraph.size.height,
        greaterThanOrEqualTo(
          paragraph.getMaxIntrinsicHeight(paragraph.size.width) - 0.01,
        ),
        reason: label,
      );
    }
  });
}
