// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/alarm_details/bloc.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/details/alarm_cotroll_buttons.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class _MockAlarmDetailsBloc extends Mock implements AlarmDetailsBloc {}

void main() {
  setUpAll(() {
    registerFallbackValue(ClearAlarmEvent(AlarmId((b) => b..id = 'x')));
  });

  _MockAlarmDetailsBloc mockBloc() {
    final alarm = AlarmInfo(
      (b) => b
        ..id = AlarmId((i) => i..id = 'alarm-1').toBuilder()
        ..type = 'Battery low'
        ..name = 'Battery low'
        ..originator = DeviceId((i) => i..id = 'd1')
        ..severity = AlarmSeverity.WARNING
        ..acknowledged = false
        ..cleared = false
        ..status = AlarmStatus.ACTIVE_UNACK,
    );
    final bloc = _MockAlarmDetailsBloc();
    when(() => bloc.state).thenReturn(
      AlarmDetailsLoadedState(alarm, acknowledge: true, clear: true),
    );
    when(() => bloc.stream).thenAnswer((_) => const Stream.empty());
    when(() => bloc.isClosed).thenReturn(false);
    when(bloc.close).thenAnswer((_) async {});
    return bloc;
  }

  Future<double> gapBelowButtons(
    WidgetTester tester, {
    required double systemBar,
  }) async {
    final ratio = tester.view.devicePixelRatio;
    tester.view.padding = FakeViewPadding(bottom: systemBar * ratio);
    addTearDown(tester.view.resetPadding);
    final bloc = mockBloc();

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        home: Scaffold(
          body: BlocProvider<AlarmDetailsBloc>.value(
            value: bloc,
            child: const Align(
              alignment: Alignment.bottomCenter,
              child: AlarmControlButtons(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final height = tester.view.physicalSize.height / ratio;
    final buttons = find.byType(ElevatedButton);
    expect(buttons, findsNWidgets(2));
    return height - tester.getRect(buttons.first).bottom;
  }

  testWidgets('the buttons stay above the system navigation bar', (
    tester,
  ) async {
    expect(
      await gapBelowButtons(tester, systemBar: 48),
      greaterThanOrEqualTo(48 + 16),
    );
  });

  testWidgets('without a system bar the buttons keep their usual margin', (
    tester,
  ) async {
    expect(await gapBelowButtons(tester, systemBar: 0), 32);
  });

  testWidgets('Clear still clears the alarm when the buttons move while the '
      'dialog is open', (tester) async {
    final bloc = mockBloc();
    when(() => bloc.add(any())).thenReturn(null);
    final pinned = ValueNotifier(true);
    addTearDown(pinned.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        home: Scaffold(
          body: BlocProvider<AlarmDetailsBloc>.value(
            value: bloc,
            child: ValueListenableBuilder(
              valueListenable: pinned,
              builder: (_, isPinned, _) => isPinned
                  ? const Align(
                      alignment: Alignment.bottomCenter,
                      child: AlarmControlButtons(),
                    )
                  : const SingleChildScrollView(child: AlarmControlButtons()),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(ElevatedButton).first);
    await tester.pumpAndSettle();
    pinned.value = false;
    await tester.pump();
    await tester.tap(find.byType(TextButton).last);
    await tester.pumpAndSettle();

    verify(() => bloc.add(any(that: isA<ClearAlarmEvent>()))).called(1);
  });
}
