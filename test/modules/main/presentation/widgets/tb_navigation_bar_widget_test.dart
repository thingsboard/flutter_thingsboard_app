// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/modules/main/domain/models/main_navigation_item.dart';
import 'package:thingsboard_app/modules/main/presentation/widgets/tb_navigation_bar_widget.dart';

void main() {
  const items = [
    TbMainNavigationItem(title: 'Home', icon: Icons.home, path: '/home'),
    TbMainNavigationItem(title: 'Alarms', icon: Icons.alarm, path: '/alarms'),
    TbMainNavigationItem(title: 'More', icon: Icons.menu, path: '/more'),
  ];

  Future<void> pumpBar(WidgetTester tester, EdgeInsets padding) async {
    tester.view.physicalSize =
        const Size(800, 360) * tester.view.devicePixelRatio;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: Colors.white,
            selectedItemColor: Colors.green,
            unselectedItemColor: Colors.grey,
          ),
        ),
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(padding: padding, viewPadding: padding),
            child: Scaffold(
              body: const SizedBox.expand(),
              bottomNavigationBar: TbNavigationBarWidget(
                customBottomBarItems: items,
                onTap: (_) {},
              ),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('the items keep clear of the system bars at the sides in '
      'landscape', (tester) async {
    await pumpBar(tester, const EdgeInsets.only(left: 48, right: 48));

    final tapAreas = find.byType(InkWell);
    expect(tester.getRect(tapAreas.first).left, greaterThanOrEqualTo(48));
    expect(tester.getRect(tapAreas.last).right, lessThanOrEqualTo(800 - 48));
    expect(tester.getSize(find.byType(TbNavigationBarWidget)).width, 800);
  });

  testWidgets('without side insets the items span the whole width', (
    tester,
  ) async {
    await pumpBar(tester, EdgeInsets.zero);

    final width = tester.getSize(find.byType(TbNavigationBarWidget)).width;
    final homeCenter = tester.getCenter(find.byIcon(Icons.home)).dx;
    expect(width, 800);
    expect(homeCenter, closeTo(800 / 3 / 2, 4));
  });

  testWidgets('the items keep their room above the home indicator', (
    tester,
  ) async {
    await pumpBar(tester, EdgeInsets.zero);
    final plainHeight = tester
        .getSize(find.byType(TbNavigationBarWidget))
        .height;

    await pumpBar(
      tester,
      const EdgeInsets.only(left: 48, right: 48, bottom: 21),
    );
    final height = tester.getSize(find.byType(TbNavigationBarWidget)).height;

    expect(height, plainHeight + 21);
  });

  testWidgets('labels grow with the text size only up to 1.5x', (tester) async {
    const phoneItems = [
      TbMainNavigationItem(title: 'Home', icon: Icons.home, path: '/home'),
      TbMainNavigationItem(title: 'Alarms', icon: Icons.alarm, path: '/a'),
      TbMainNavigationItem(title: 'Devices', icon: Icons.devices, path: '/d'),
      TbMainNavigationItem(title: 'More', icon: Icons.menu, path: '/more'),
    ];
    tester.view.physicalSize =
        const Size(375, 667) * tester.view.devicePixelRatio;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            selectedItemColor: Colors.green,
            unselectedItemColor: Colors.grey,
          ),
        ),
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: 3.1,
          maxScaleFactor: 3.1,
          child: Scaffold(
            body: const SizedBox.expand(),
            bottomNavigationBar: TbNavigationBarWidget(
              customBottomBarItems: phoneItems,
              onTap: (_) {},
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    for (final item in phoneItems) {
      final paragraph = tester.renderObject<RenderParagraph>(
        find.descendant(
          of: find.text(item.title),
          matching: find.byType(RichText),
        ),
      );
      expect(paragraph.textScaler.scale(12), 12 * 1.5, reason: item.title);
    }
  });
}
