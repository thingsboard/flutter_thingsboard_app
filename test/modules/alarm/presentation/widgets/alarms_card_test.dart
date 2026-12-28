// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarms_card.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

import '../../../../helpers/android_text_scaler.dart';

class MockTranslations extends Mock implements ICustomTranslationService {}

const _type = 'Temperature above threshold for the configured period';
const _originator =
    'Basement boiler room temperature and humidity sensor (north wall, rack 3)';

AlarmInfo _alarm(AlarmSeverity severity, AlarmStatus status) => AlarmInfo(
  (b) => b
    ..id = AlarmId((i) => i..id = 'alarm-1').toBuilder()
    ..createdTime = DateTime(2026, 12, 16).millisecondsSinceEpoch
    ..type = _type
    ..name = _type
    ..originator = DeviceId((i) => i..id = 'd1')
    ..originatorName = _originator
    ..severity = severity
    ..acknowledged = false
    ..cleared = status == AlarmStatus.CLEARED_UNACK
    ..status = status,
);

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
    Locale locale = const Locale('en'),
    double textScale = 1,
    TextScaler? textScaler,
    AlarmSeverity severity = AlarmSeverity.CRITICAL,
    AlarmStatus status = AlarmStatus.ACTIVE_UNACK,
    // An iPhone SE.
    Size screen = const Size(375, 667),
  }) async {
    tester.view
      ..devicePixelRatio = 2
      ..physicalSize = screen * 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: S.localizationsDelegates,
        supportedLocales: S.supportedLocales,
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: textScaler ?? TextScaler.linear(textScale)),
            child: Scaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: AlarmCard(alarm: _alarm(severity, status)),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  String severityText(WidgetTester tester, AlarmSeverity severity) {
    final s = S.of(tester.element(find.byType(AlarmCard)));
    return switch (severity) {
      AlarmSeverity.MINOR => s.minor,
      AlarmSeverity.INDETERMINATE => s.indeterminate,
      _ => s.critical,
    };
  }

  testWidgets('at the normal text size the date is beside the title and the '
      'severity beside the originator', (tester) async {
    await pumpCard(tester);

    final title = tester.getRect(find.text(_type));
    final date = tester.getRect(find.text('2026-12-16'));
    final severity = tester.getRect(
      find.text(severityText(tester, AlarmSeverity.CRITICAL)),
    );
    final originator = tester.getRect(find.text(_originator));
    expect(date.top, title.top);
    expect(date.left, greaterThan(title.right));
    expect(severity.left, greaterThan(originator.right));
    expect(originator.top, greaterThanOrEqualTo(title.bottom));
  });

  testWidgets('at a large text size the title takes the full width, the '
      'date and severity share the next line and the originator comes '
      'after them', (tester) async {
    // Wide enough for the date and severity to share a line.
    await pumpCard(tester, textScale: 2, screen: const Size(600, 900));

    final title = tester.getRect(find.text(_type));
    final date = tester.getRect(find.text('2026-12-16'));
    final severity = tester.getRect(
      find.text(severityText(tester, AlarmSeverity.CRITICAL)),
    );
    final originator = tester.getRect(find.text(_originator));
    expect(date.top, greaterThanOrEqualTo(title.bottom));
    expect(severity.top, lessThan(date.bottom));
    expect(severity.left, greaterThan(date.right));
    expect(originator.top, greaterThanOrEqualTo(date.bottom));
    expect(title.left, date.left);
    expect(title.width, originator.width);
  });

  testWidgets("at Android's 200% text the card stacks too", (tester) async {
    await pumpCard(tester, textScaler: const AndroidDoubleTextScaler());

    final title = tester.getRect(find.text(_type));
    final date = tester.getRect(find.text('2026-12-16'));
    expect(date.top, greaterThanOrEqualTo(title.bottom));
    expect(tester.takeException(), isNull);
  });

  // English plus the longest severity (nl) and status (el, hi) translations,
  // and right-to-left Arabic.
  for (final locale in ['en', 'uk', 'de', 'fr', 'nl', 'el', 'hi', 'ar']) {
    for (final textScale in [1.0, 3.1]) {
      for (final (severity, status) in [
        (AlarmSeverity.CRITICAL, AlarmStatus.ACTIVE_UNACK),
        (AlarmSeverity.MINOR, AlarmStatus.CLEARED_UNACK),
        (AlarmSeverity.INDETERMINATE, AlarmStatus.ACTIVE_ACK),
      ]) {
        testWidgets('$locale at ${textScale}x: ${severity.name} and '
            '${status.name} fit the card', (tester) async {
          await pumpCard(
            tester,
            locale: Locale(locale),
            textScale: textScale,
            severity: severity,
            status: status,
          );

          expect(tester.takeException(), isNull);
          final card = tester.getRect(find.byType(AlarmCard));
          final label = tester.getRect(
            find.text(severityText(tester, severity)),
          );
          expect(label.left, greaterThanOrEqualTo(card.left));
          expect(label.right, lessThanOrEqualTo(card.right));
        });
      }
    }
  }
}
