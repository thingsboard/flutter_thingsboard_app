// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/core/usecases/user_details_usecase.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/profile/presentation/widgets/profile_preview_widget.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

void main() {
  const shown = Locale('fr');

  group('profileLanguage', () {
    test('is Auto without a language, as the web UI shows it', () {
      expect(profileLanguage(null, shown), autoLanguage);
      expect(profileLanguage('', shown), autoLanguage);
    });

    test('is the selectable language for a ThingsBoard code', () {
      expect(profileLanguage('de_DE', shown), const Locale('de'));
      expect(profileLanguage('zh_TW', shown), const Locale('zh', 'TW'));
    });

    test('is the shown language for one the app does not translate', () {
      expect(profileLanguage('sv_SE', shown), shown);
    });
  });

  group('header', () {
    setUp(() {
      getIt.registerSingleton<UserDetailsUseCase>(const UserDetailsUseCase());
      addTearDown(getIt.reset);
    });

    // An iPhone SE at iOS's largest accessibility text size.
    testWidgets('at the largest text the email in the header ends with an '
        'ellipsis and the security buttons wrap', (tester) async {
      tester.view
        ..devicePixelRatio = 2
        ..physicalSize = const Size(375 * 2, 667 * 2);
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = 3.12;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final user = User(
        (b) => b
          ..email = 'tenant@thingsboard.org'
          ..authority = Authority.TENANT_ADMIN
          ..tenantId.id = 'tenant-1'
          ..tenantId.entityType = EntityType.TENANT
          ..customerId.id = '13814000-1dd2-11b2-8080-808080808080'
          ..customerId.entityType = EntityType.CUSTOMER,
      );
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            localizationsDelegates: S.localizationsDelegates,
            supportedLocales: S.supportedLocales,
            home: Scaffold(body: ProfilePreviewWidget(user: user)),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final header = find.text('tenant@thingsboard.org').first;
      expect(tester.widget<Text>(header).maxLines, 1);
      expect(tester.widget<Text>(header).overflow, TextOverflow.ellipsis);
      expect(
        tester.renderObject<RenderParagraph>(header).didExceedMaxLines,
        isTrue,
      );
      // As on the More page: the name or email first, the role under it.
      expect(
        tester.getRect(header).bottom,
        lessThanOrEqualTo(
          tester.getRect(find.text('Tenant Administrator')).top,
        ),
      );
    });
  });
}
