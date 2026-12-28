// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/core/usecases/user_details_usecase.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/more/presentation/widgets/profile_widget.dart';
import 'package:thingsboard_app/modules/profile/domain/models/unit_systems.dart';
import 'package:thingsboard_app/utils/providers/app_locale/app_locale_provider.dart';
import 'package:thingsboard_app/utils/services/overlay_service/i_overlay_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class ProfilePreviewWidget extends HookConsumerWidget {
  const ProfilePreviewWidget({super.key, required this.user});
  final User user;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userDetails = getIt<UserDetailsUseCase>()(
      UserDetailsParams(
        firstName: user.firstName ?? '',
        lastName: user.lastName ?? '',
        email: user.email,
      ),
    );
    final tableData = {
      S.of(context).email: user.email,
      S.of(context).firstName: user.firstName,
      S.of(context).lastName: user.lastName,
      S.of(context).language: languageName(
        context,
        getCurrentLocale(context, user),
      ),

      S.of(context).unitSystem: getUnitName(context),
    };

    return Column(
      spacing: 8,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            spacing: 12,
            children: [
              const Icon(
                Icons.account_circle,
                color: AppColors.iconDisabled,
                size: 44,
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Often the email, which is also shown in full below.
                    Text(
                      userDetails.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TbTextStyles.titleXs.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      getAuthorityName(context, user),
                      style: TbTextStyles.bodyMedium.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              spacing: 24,
              children: [
                Column(
                  children: tableData.entries
                      .map(
                        (e) => [
                          ListTile(
                            title: Text(
                              e.key,
                              style: TbTextStyles.bodyMedium.copyWith(
                                color: AppColors.textTertiary,
                              ),
                            ),
                            subtitle: Text(
                              e.value?.toString() ?? ' ',
                              style: TbTextStyles.bodyLarge.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),

                          const Divider(),
                        ],
                      )
                      .expand((e) => e)
                      .toList(),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    spacing: 16,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(S.of(context).security, style: TbTextStyles.titleXs),
                      Column(
                        spacing: 8,
                        children: [
                          OutlinedButton(
                            onPressed: () {
                              context.push(
                                "${LoginRoutes.login}${LoginRoutes.mfaConfigure}",
                              );
                            },
                            child: Row(
                              spacing: 4,

                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.key),
                                Flexible(
                                  child: Text(
                                    S.of(context).twofactorAuthentication,
                                    style: TbTextStyles.labelMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () {
                              _changePassword(context);
                            },
                            child: Row(
                              spacing: 4,

                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.sync_lock),
                                Flexible(
                                  child: Text(
                                    S.of(context).changePassword,
                                    style: TbTextStyles.labelMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Commented out for CE app, uncoment this code if you need this feature
                // for your users
                // if (user.authority != Authority.SYS_ADMIN)
                //   getDeleteButton(context, ref, user)
              ],
            ),
          ),
        ),
      ],
    );
  }

  String getUnitName(BuildContext context) => UnitSystems.fromString(
    user.additionalInfo?.asMap['unitSystem']?.toString(),
  ).getLocalizedName(context);
}

/// "Auto" (no `additionalInfo.lang`, the device language), as in the web UI;
/// `und` is the BCP 47 tag for an undetermined language.
const autoLanguage = Locale('und');

List<Locale> getAllLanguages() {
  final List<Locale> fixedList = List.from(S.supportedLocales);
  fixedList.removeWhere((e) => e.languageCode == 'zh' && e.countryCode == null);

  return [autoLanguage, ...fixedList];
}

/// The profile language for the ThingsBoard code [lang]: [autoLanguage]
/// without one, the selectable language for it, else [shown] (the user keeps
/// a language the app does not translate, such as `sv_SE`).
Locale profileLanguage(String? lang, Locale shown) {
  if (lang == null || lang.isEmpty) {
    return autoLanguage;
  }
  final locale = localeFromTbCode(lang);
  return locale != null && getAllLanguages().contains(locale) ? locale : shown;
}

Locale getCurrentLocale(BuildContext context, User user) => profileLanguage(
  user.additionalInfo?.asMap['lang']?.toString(),
  Localizations.localeOf(context),
);

String languageName(BuildContext context, Locale locale) =>
    locale == autoLanguage
    ? S.of(context).languageAuto
    : nativeLanguageName(locale);

Future<void> _changePassword(BuildContext context) async {
  final res = await context.push(
    '${ProfileRoutes.profile}${ProfileRoutes.changePassword}',
  );
  if (res == true && context.mounted) {
    getIt<IOverlayService>().showSuccessNotification(
      (_) => S.of(context).passwordSuccessNotification,
      duration: const Duration(milliseconds: 1500),
    );
  }
}
