// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/auth/signup/email_verification_page.dart';
import 'package:thingsboard_app/core/auth/signup/email_verified_page.dart';
import 'package:thingsboard_app/core/auth/signup/signup_agreement_page.dart';
import 'package:thingsboard_app/core/auth/signup/signup_page.dart';
import 'package:thingsboard_app/utils/ui/tb_recaptcha.dart';

final registerRoutes = [
  GoRoute(
    path: RegisterRoutes.register,
    builder: (context, state) {
      return const SignUpPage();
    },
  ),
  GoRoute(
    path: RegisterRoutes.reacaptcha,
    builder: (context, state) =>
        TbRecaptcha.fromQuery(state.uri.queryParameters),
  ),
  GoRoute(
    path: RegisterRoutes.privacyPolicy,
    builder: (context, state) {
      return const SignUpAgreementPage(
        agreement: SignUpAgreement.privacyPolicy,
      );
    },
  ),
  GoRoute(
    path: RegisterRoutes.termsOfUse,
    builder: (context, state) {
      return const SignUpAgreementPage(agreement: SignUpAgreement.termsOfUse);
    },
  ),
  GoRoute(
    path: RegisterRoutes.verifyEmail,
    builder: (context, state) {
      final email = Uri.decodeComponent(
        state.uri.queryParameters['email'].toString(),
      );
      return EmailVerificationPage(email: email);
    },
  ),
  GoRoute(
    path: RegisterRoutes.emailVerified,
    builder: (context, state) {
      final emailCode = state.uri.queryParameters['emailCode'].toString();

      return EmailVerifiedPage(emailCode: emailCode);
    },
  ),
];
