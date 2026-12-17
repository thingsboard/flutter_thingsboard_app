// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_filter_widget.dart';

void main() {
  testWidgets('the title wraps at the largest text size', (tester) async {
    // An iPhone SE in portrait.
    tester.view
      ..devicePixelRatio = 2
      ..physicalSize = const Size(375 * 2, 667 * 2);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: 3.1,
          maxScaleFactor: 3.1,
          child: const Scaffold(
            body: Padding(
              padding: EdgeInsets.all(16),
              child: AlarmFilterWidget(
                filterTitle: 'Alarm status list',
                child: SizedBox(height: 40),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(find.text('Alarm status list')).right,
      lessThanOrEqualTo(375 - 16),
    );
  });
}
