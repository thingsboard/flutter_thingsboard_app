// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/auth/2FA/confirm/two_factor_authentication_page.dart';
import 'package:thingsboard_app/core/auth/2FA/setup/two_factor_auth_config_success.dart';
import 'package:thingsboard_app/core/auth/2FA/setup/two_factor_auth_force_description.dart';
import 'package:thingsboard_app/core/auth/2FA/setup/two_factor_auth_setup.dart';
import 'package:thingsboard_app/core/auth/2FA/two_fa_provider_type_parser.dart';
import 'package:thingsboard_app/core/auth/login/view/login_page.dart';
import 'package:thingsboard_app/core/auth/reset_password/reset_password_request_page.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/version/presentation/view/server_update_required_page.dart';
import 'package:thingsboard_app/modules/version/presentation/view/update_required_page.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

// Authentication routes
final loginRoutes = [
  GoRoute(
    path: LoginRoutes.login,
    routes: [
      GoRoute(
        path: LoginRoutes.resetPasswordRequest,
        builder: (context, state) {
          return const ResetPasswordRequestPage();
        },
      ),
      GoRoute(
        path: LoginRoutes.serverUpdateRequired,
        builder: (context, state) => const ServerUpdateRequiredPage(),
      ),
      GoRoute(
        path: LoginRoutes.updateRequired,
        builder: (context, state) {
          return const UpdateRequiredPage();
        },
      ),
      GoRoute(
        path: LoginRoutes.mfaConfirm,
        builder: (context, state) {
          final skip =
              state.uri.queryParameters['skipDefault'].toString() == 'true';
          final providerQuery = state.uri.queryParameters['selectedProvider'];
          final providerType = providerQuery != null
              ? tryParseTwoFaProviderType(providerQuery)
              : null;

          return TwoFactorAuthenticationPage(
            skipDefault: skip,
            selectedProvider: providerType,
          );
        },
      ),
      GoRoute(
        path: LoginRoutes.mfaForce,
        builder: (context, state) => TwoFactorAuthForceDescription(
          email: getIt<ITbClientService>().client.getAuthUser()?.sub,
        ),
      ),
      GoRoute(
        path: LoginRoutes.mfaForceSuccess,
        builder: (context, state) {
          final providerQuery = state.uri.queryParameters['selectedProvider'];
          final providerType =
              tryParseTwoFaProviderType(providerQuery) ??
              TwoFaProviderType.unknownDefaultOpenApi;

          final force =
              bool.tryParse(state.uri.queryParameters['force'].toString()) ??
              false;
          return TwoFactorAuthConfigSuccess(isForce: force, type: providerType);
        },
      ),
      GoRoute(
        path: LoginRoutes.mfaConfigure,
        builder: (context, state) {
          final force =
              bool.tryParse(state.uri.queryParameters['force'].toString()) ??
              false;
          final providerQuery = state.uri.queryParameters['selectedProvider'];
          final providerType = providerQuery != null
              ? tryParseTwoFaProviderType(providerQuery)
              : null;

          return TwoFactorAuthSetup(
            isForce: force,
            selectedProvider: providerType,
          );
        },
      ),
    ],
    builder: (context, state) {
      final redirect = state.uri.queryParameters['redirect'];
      return LoginPage(riderectUrl: redirect);
    },
  ),
];
