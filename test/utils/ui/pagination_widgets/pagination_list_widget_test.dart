// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/pagination_list_widget.dart';

void main() {
  Future<void> expectItemsInside(
    WidgetTester tester, {
    required double left,
    required double right,
  }) async {
    final ratio = tester.view.devicePixelRatio;
    tester.view.padding = FakeViewPadding(
      left: left * ratio,
      right: right * ratio,
    );
    addTearDown(tester.view.resetPadding);
    final controller = PagingController<int, String>(
      value: PagingState(
        pages: const [
          ['Unknown state', 'Battery low'],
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
        home: Scaffold(
          body: PaginationListWidget<int, String>(
            pagingController: controller,
            builderDelegate: PagedChildBuilderDelegate(
              itemBuilder: (context, item, index) => Card(child: Text(item)),
            ),
          ),
        ),
      ),
    );

    final width = tester.view.physicalSize.width / ratio;
    final cards = find.byType(Card);
    expect(cards, findsNWidgets(2));
    for (final card in cards.evaluate()) {
      final rect = tester.getRect(find.byWidget(card.widget));
      expect(rect.left, greaterThanOrEqualTo(left + 16));
      expect(rect.right, lessThanOrEqualTo(width - right - 16));
    }
  }

  testWidgets('in landscape the items keep clear of the display cutout', (
    tester,
  ) async {
    await expectItemsInside(tester, left: 59, right: 59);
  });

  testWidgets('in portrait the items keep clear of a cutout on the right', (
    tester,
  ) async {
    tester.view.physicalSize =
        const Size(390, 844) * tester.view.devicePixelRatio;
    addTearDown(tester.view.resetPhysicalSize);
    await expectItemsInside(tester, left: 0, right: 48);
  });
}
