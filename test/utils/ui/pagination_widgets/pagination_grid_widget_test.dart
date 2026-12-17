// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/pagination_grid_widget.dart';

import '../../../helpers/android_text_scaler.dart';

void main() {
  Future<int> pumpColumns(
    WidgetTester tester,
    double textScale, {
    Size size = const Size(667, 375),
    TextScaler? textScaler,
  }) async {
    tester.view.physicalSize = size * tester.view.devicePixelRatio;
    addTearDown(tester.view.resetPhysicalSize);
    final controller = PagingController<int, String>(
      value: PagingState(
        pages: const [
          ['Firmware', 'Software', 'Thermostats', 'Rule Engine Statistics'],
        ],
        keys: const [1],
        hasNextPage: false,
      ),
      getNextPageKey: (_) => null,
      fetchPage: (_) => const [],
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: textScaler ?? TextScaler.linear(textScale)),
            child: Scaffold(
              body: PaginationGridWidget<int, String>(
                pagingController: controller,
                builderDelegate: PagedChildBuilderDelegate(
                  itemBuilder: (context, item, index) =>
                      Card(child: Text(item)),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    final firstTop = tester.getRect(find.byType(Card).first).top;
    return find
        .byType(Card)
        .evaluate()
        .where(
          (card) => tester.getRect(find.byWidget(card.widget)).top == firstTop,
        )
        .length;
  }

  testWidgets('a landscape phone shows four columns at the normal text size', (
    tester,
  ) async {
    expect(await pumpColumns(tester, 1), 4);
  });

  testWidgets('at the largest text size the cards get wider', (tester) async {
    expect(await pumpColumns(tester, 3.2), 2);
  });

  testWidgets('a wide landscape phone keeps four columns at double text size', (
    tester,
  ) async {
    expect(await pumpColumns(tester, 2, size: const Size(915, 412)), 4);
  });

  testWidgets(
    "a small portrait phone at Android's double text size shows one column",
    (tester) async {
      final columns = await pumpColumns(
        tester,
        2,
        size: const Size(360, 640),
        textScaler: const AndroidDoubleTextScaler(),
      );
      expect(columns, 1);
    },
  );
}
