// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/activity/alarm_activity_widget.dart';

void main() {
  Future<double> pumpBoxHeight(WidgetTester tester, Size screen) async {
    tester.view.physicalSize = screen * tester.view.devicePixelRatio;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: AlarmActivityListBox(child: SizedBox.expand()),
          ),
        ),
      ),
    );
    return tester.getSize(find.byType(AlarmActivityListBox)).height;
  }

  testWidgets('on a portrait phone the comments list is 192 high', (
    tester,
  ) async {
    expect(await pumpBoxHeight(tester, const Size(390, 844)), 192);
  });

  testWidgets('in landscape the comments list takes at most a third of the '
      'screen height', (tester) async {
    const screen = Size(915, 412);
    expect(
      await pumpBoxHeight(tester, screen),
      lessThanOrEqualTo(screen.height / 3),
    );
  });

  testWidgets('the comments list does not get the bottom system inset', (
    tester,
  ) async {
    tester.view.padding = const FakeViewPadding(bottom: 34 * 3);
    addTearDown(tester.view.resetPadding);
    late EdgeInsets listPadding;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SafeArea(
            bottom: false,
            child: AlarmActivityListBox(
              child: Builder(
                builder: (context) {
                  listPadding = MediaQuery.paddingOf(context);
                  return const SizedBox.expand();
                },
              ),
            ),
          ),
        ),
      ),
    );
    expect(listPadding.bottom, 0);
  });
}
