// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/core/auth/login/provider/oauth_provider.dart';
import 'package:thingsboard_app/core/auth/reset_password/reset_password_request_page.dart';
import 'package:thingsboard_app/core/auth/signup/email_verification_page.dart';
import 'package:thingsboard_app/core/auth/signup/email_verified_page.dart';
import 'package:thingsboard_app/core/auth/signup/signup_agreement_page.dart';
import 'package:thingsboard_app/core/auth/signup/signup_page.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/main/presentation/providers/navigation_provider.dart';
import 'package:thingsboard_app/utils/services/device_info/i_device_info_service.dart';
import 'package:thingsboard_app/utils/services/loading_service/i_loading_service.dart';
import 'package:thingsboard_app/utils/services/wl_provider.dart';
import 'package:thingsboard_app/widgets/fill_scroll_view.dart';
import 'package:thingsboard_app/widgets/tb_progress_indicator.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

import '../../helpers/cutout_phone.dart';
import '../../helpers/fake_navigation.dart';
import '../../helpers/fake_wl.dart';
import '../../helpers/test_dependencies.dart';

class MockSignUpApi extends Mock implements SignUpControllerApi {}

class MockSelfRegistrationApi extends Mock
    implements SelfRegistrationControllerApi {}

final s = lookupS(const Locale('en'));

final _signUpInfo = LoginMobileInfo(
  (b) => b.selfRegistrationParams = SignUpSelfRegistrationParams(
    (p) => p
      ..title = ''
      ..fields = ListBuilder<SignUpField>([
        for (final id in [SignUpFieldId.EMAIL, SignUpFieldId.PASSWORD])
          SignUpField(
            (f) => f
              ..id = id
              ..label = id.name
              ..required_ = true,
          ),
      ])
      ..showPrivacyPolicy = true
      ..showTermsOfUse = true,
  ).toBuilder(),
);

Future<void> _pump(
  WidgetTester tester,
  Widget page, {
  bool settle = true,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        navigationProvider.overrideWith(NoPagesNavigation.new),
        wlProvider.overrideWith(FakeWl.new),
        oauthProvider.overrideWith((_) => Future.value(_signUpInfo)),
      ],
      child: MaterialApp.router(
        localizationsDelegates: S.localizationsDelegates,
        routerConfig: GoRouter(
          routes: [GoRoute(path: '/', builder: (_, _) => page)],
        ),
      ),
    ),
  );
  if (settle) await tester.pumpAndSettle();
}

Finder _button(String text) => find.ancestor(
  of: find.text(text),
  matching: find.bySubtype<ButtonStyleButton>(),
);

void main() {
  setUp(() {
    final client = MockThingsboardClient();
    registerTestDependencies(
      tbClient: client,
      localDatabase: MockLocalDatabaseService(),
      firebaseService: MockFirebaseService(),
    );
    final loading = MockLoadingService();
    when(() => loading.isLoading).thenReturn(ValueNotifier(false));
    final deviceInfo = MockDeviceInfoService();
    when(deviceInfo.getApplicationId).thenReturn('org.thingsboard.app');
    when(deviceInfo.getPlatformType).thenReturn(PlatformType.IOS);
    getIt
      ..registerSingleton<ILoadingService>(loading)
      ..registerSingleton<IDeviceInfoService>(deviceInfo);

    final signUpApi = MockSignUpApi();
    when(client.getSignUpControllerApi).thenReturn(signUpApi);
    when(
      () => signUpApi.activateUserByEmailCode(
        emailCode: any(named: 'emailCode'),
        pkgName: any(named: 'pkgName'),
        platform: any(named: 'platform'),
      ),
    ).thenAnswer((_) async => Response(requestOptions: RequestOptions()));

    final selfRegistrationApi = MockSelfRegistrationApi();
    when(client.getSelfRegistrationControllerApi)
        .thenReturn(selfRegistrationApi);
    final policy = Response(
      requestOptions: RequestOptions(),
      data: '<p>Policy text.</p>',
    );
    when(
      () => selfRegistrationApi.getPrivacyPolicy(
        pkgName: any(named: 'pkgName'),
        platform: any(named: 'platform'),
      ),
    ).thenAnswer((_) async => policy);
    when(
      () => selfRegistrationApi.getTermsOfUse(
        pkgName: any(named: 'pkgName'),
        platform: any(named: 'platform'),
      ),
    ).thenAnswer((_) async => policy);
  });

  for (final orientation in Orientation.values) {
    group(orientation.name, () {
      testWidgets('the password reset request fits a phone with a cutout', (
        tester,
      ) async {
        useCutoutPhone(tester, orientation);
        await _pump(tester, const ResetPasswordRequestPage());

        expect(tester.takeException(), isNull);
        await expectClearOfInsets(tester, find.byType(EditableText));
        await expectClearOfInsets(tester, _button(s.requestPasswordReset));
      });

      testWidgets('the activated account fits a phone with a cutout', (
        tester,
      ) async {
        useCutoutPhone(tester, orientation);
        await _pump(tester, const EmailVerifiedPage(emailCode: 'code'));

        expect(tester.takeException(), isNull);
        await expectClearOfInsets(
          tester,
          _button(s.login),
          scrollIntoView: false,
        );
        await expectClearOfInsets(tester, find.text(s.accountActivated));
      });

      testWidgets('the sent verification email fits a phone with a cutout', (
        tester,
      ) async {
        useCutoutPhone(tester, orientation);
        await _pump(
          tester,
          const EmailVerificationPage(email: 'new.user@example.com'),
        );

        expect(tester.takeException(), isNull);
        await expectClearOfInsets(
          tester,
          _button(s.resend),
          scrollIntoView: false,
        );
        await expectClearOfInsets(
          tester,
          find.text(s.emailVerificationInstructionsText),
        );
      });
    });
  }

  testWidgets('the activating account is centered on the screen', (
    tester,
  ) async {
    useCutoutPhone(tester, Orientation.portrait);
    // Narrower than the screen, as the text is with a real font.
    tester.platformDispatcher.textScaleFactorTestValue = 0.25;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _pump(
      tester,
      const EmailVerifiedPage(emailCode: 'code'),
      settle: false,
    );

    final top = tester.getRect(find.text(s.activatingAccount)).top;
    final bottom = tester.getRect(find.text(s.activatingAccountText)).bottom;
    final view = tester.view;
    final ratio = view.devicePixelRatio;
    final screenTop = view.padding.top / ratio;
    final screenBottom =
        (view.physicalSize.height - view.padding.bottom) / ratio;
    expect(
      ((top + bottom) / 2 - (screenTop + screenBottom) / 2).abs(),
      lessThan(1),
    );
    final spinner = tester.getRect(find.byType(TbProgressIndicator));
    final screenWidth = view.physicalSize.width / ratio;
    expect((spinner.center.dx - screenWidth / 2).abs(), lessThan(1));
  });

  testWidgets('the focused sign up field stays above a landscape keyboard', (
    tester,
  ) async {
    useCutoutPhone(tester, Orientation.landscape);
    await _pump(tester, const SignUpPage());
    final email = find.byType(EditableText).first;

    await openKeyboard(tester, email);

    expect(tester.takeException(), isNull);
    expectAboveKeyboard(tester, email);
  });

  testWidgets(
    'the focused password reset field keeps its label below the app bar on '
    'a small landscape phone',
    (tester) async {
      // A 360 x 640 dp Android phone held sideways: the status bar on top,
      // the navigation buttons on the right.
      const padding = FakeViewPadding(top: 24 * 2, right: 48 * 2);
      tester.view
        ..devicePixelRatio = 2
        ..physicalSize = const Size(640 * 2, 360 * 2)
        ..padding = padding
        ..viewPadding = padding;
      addTearDown(tester.view.reset);
      await _pump(tester, const ResetPasswordRequestPage());

      await openKeyboard(tester, find.byType(EditableText), height: 200);

      expect(tester.takeException(), isNull);
      final appBar = tester.getRect(find.byType(AppBar));
      final label = tester.getRect(find.text('${s.email}*'));
      expect(label.top, greaterThanOrEqualTo(appBar.bottom));
      expectAboveKeyboard(tester, find.byType(EditableText));
    },
  );

  testWidgets(
    'the focused password reset field keeps its text line visible when the '
    'keyboard leaves less room than the field with its label needs',
    (tester) async {
      // The same phone with a full-height landscape keyboard: about 41 dp are
      // left between the app bar and the keyboard.
      const padding = FakeViewPadding(top: 24 * 2, right: 48 * 2);
      tester.view
        ..devicePixelRatio = 2
        ..physicalSize = const Size(640 * 2, 360 * 2)
        ..padding = padding
        ..viewPadding = padding;
      addTearDown(tester.view.reset);
      await _pump(tester, const ResetPasswordRequestPage());

      await openKeyboard(tester, find.byType(EditableText), height: 239);

      expect(tester.takeException(), isNull);
      expectAboveKeyboard(tester, find.byType(EditableText));
    },
  );

  testWidgets('the reCAPTCHA link covers only its label, the rest of the row '
      'is the checkbox', (tester) async {
    await _pump(tester, const SignUpPage());
    final label = find.text(s.imNotARobot);
    await tester.ensureVisible(label);
    await tester.pumpAndSettle();

    final link = find.ancestor(of: label, matching: find.byType(InkWell)).first;
    final row = find.ancestor(of: label, matching: find.byType(ListTile));
    expect(tester.getSize(link).width, lessThan(tester.getSize(row).width / 2));
  });

  group('on a wide screen the form is centred and phone-wide', () {
    void useOpenFoldable(WidgetTester tester) {
      // An open iPhone Duo.
      tester.view
        ..devicePixelRatio = 3
        ..physicalSize = const Size(1314 * 3, 924 * 3);
      addTearDown(tester.view.reset);
    }

    void expectCentredAndPhoneWide(WidgetTester tester, Finder finder) {
      final rect = tester.getRect(finder);
      expect(rect.width, lessThanOrEqualTo(formMaxWidth));
      expect((rect.center.dx - 1314 / 2).abs(), lessThan(1));
    }

    testWidgets('password reset request', (tester) async {
      useOpenFoldable(tester);
      await _pump(tester, const ResetPasswordRequestPage());

      expect(tester.takeException(), isNull);
      expectCentredAndPhoneWide(tester, find.byType(TextField));
      expectCentredAndPhoneWide(tester, _button(s.requestPasswordReset));
    });

    testWidgets('sign up', (tester) async {
      useOpenFoldable(tester);
      await _pump(tester, const SignUpPage());

      expect(tester.takeException(), isNull);
      expectCentredAndPhoneWide(tester, find.byType(TextField).first);
      expectCentredAndPhoneWide(tester, _button(s.signUp));
    });
  });

  group('at the largest text size on an iPhone SE', () {
    setUp(() {
      final binding = TestWidgetsFlutterBinding.instance;
      binding.platformDispatcher.textScaleFactorTestValue = 3.1;
      binding.platformDispatcher.views.first
        ..devicePixelRatio = 2
        ..physicalSize = const Size(375, 667) * 2;
    });
    tearDown(() {
      final binding = TestWidgetsFlutterBinding.instance;
      binding.platformDispatcher.clearTextScaleFactorTestValue();
      binding.platformDispatcher.views.first.reset();
    });

    void expectOnScreen(WidgetTester tester, String text) {
      final rect = tester.getRect(find.text(text));
      expect(rect.left, greaterThanOrEqualTo(0), reason: text);
      expect(rect.right, lessThanOrEqualTo(375), reason: text);
    }

    testWidgets('the sign up links wrap', (tester) async {
      await _pump(tester, const SignUpPage());

      expect(tester.takeException(), isNull);
      for (final text in [
        s.alreadyHaveAnAccount,
        s.signIn,
        s.imNotARobot,
        s.privacyPolicy,
        s.termsOfUse,
      ]) {
        expectOnScreen(tester, text);
      }
    });

    testWidgets('Sign up stays pinned and the sign-in row ends the form', (
      tester,
    ) async {
      await _pump(tester, const SignUpPage());

      final signUp = tester.getRect(_button(s.signUp));
      expect(signUp.bottom, lessThanOrEqualTo(667));
      final signIn = find.text(s.alreadyHaveAnAccount);
      expect(tester.getRect(signIn).top, greaterThan(667));

      await tester.ensureVisible(signIn);
      await tester.pumpAndSettle();
      expect(tester.getRect(signIn).bottom, lessThanOrEqualTo(signUp.top));
      expect(tester.getRect(_button(s.signUp)), signUp);
    });

    for (final (name, page) in [
      (
        'privacy policy',
        const SignUpAgreementPage(agreement: SignUpAgreement.privacyPolicy),
      ),
      (
        'terms of use',
        const SignUpAgreementPage(agreement: SignUpAgreement.termsOfUse),
      ),
    ]) {
      testWidgets('the $name buttons stack, Accept on top', (tester) async {
        await _pump(tester, page);

        expect(tester.takeException(), isNull);
        final accept = tester.getRect(_button(s.accept));
        final cancel = tester.getRect(_button(s.cancel));
        expect(accept.right, lessThanOrEqualTo(375));
        expect(cancel.right, lessThanOrEqualTo(375));
        expect(accept.bottom, lessThanOrEqualTo(cancel.top));
      });
    }
  });
}
