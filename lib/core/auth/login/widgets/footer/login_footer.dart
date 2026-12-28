// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/core/auth/login/provider/oauth_provider.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/widgets/more_page_footer.dart';

class LoginFooter extends ConsumerWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selfRegistrationEnabled =
        ref.watch(oauthProvider).value?.selfRegistrationParams != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (selfRegistrationEnabled)
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  S.of(context).newUserText,
                  textAlign: TextAlign.center,
                  style: TbTextStyles.bodyMedium,
                ),
                TextButton(
                  onPressed: () {
                    context.push(RegisterRoutes.register);
                  },
                  child: Text(
                    S.of(context).createAccount,
                    style: TbTextStyles.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        const MorePageFooter(),
      ],
    );
  }
}
