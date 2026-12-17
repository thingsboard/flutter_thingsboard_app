// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/core/auth/2FA/setup/providers/two_factor_setup_account_settings_provider/two_factor_setup_account_settings_provider.dart';
import 'package:thingsboard_app/core/auth/2FA/setup/widgets/totp_configure_widget.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/services/export_module.dart';
import 'package:thingsboard_app/utils/services/overlay_service/i_overlay_service.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/widgets/fill_scroll_view.dart';
import 'package:thingsboard_app/widgets/pinned_footer_scroll_view.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

/// Above this text scale Copy and Download stack instead of sharing a row.
const _maxSideBySideScale = 1.5;

class BackupCodeConfigureWidget
    extends TwoFaConfigWidget<BackupCodeTwoFaAccountConfig> {
  const BackupCodeConfigureWidget({
    required super.config,
    required super.loading,
    required super.onConfigured,
    super.alternative,
  });
  Future<void> saveConfig() async {
    try {
      await getIt<ITbClientService>().client
          .getTwoFactorAuthConfigControllerApi()
          .verifyAndSaveTwoFaAccountConfig(twoFaAccountConfig: config);
    } catch (e) {
      // getIt<IOverlayService>().showErrorNotification(
      //   (ctx) => "Error saving codes: $e",
      // );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only a freshly generated config carries its codes.
    final codes = config.codes?.toList() ?? const <String>[];
    final codesText = codes.join('\n');
    useEffect(() {
      saveConfig();
      return null;
    }, []);
    // Measured at body text size: Android scales large sizes much less.
    final stackButtons =
        MediaQuery.textScalerOf(context).scale(14) / 14 > _maxSideBySideScale;
    final copyButton = OutlinedButton.icon(
      onPressed: () async {
        await Clipboard.setData(ClipboardData(text: codesText));
        getIt<IOverlayService>().showSuccessNotification(
          duration: const Duration(seconds: 3),
          (_) => S.of(context).copiedToClipboard,
        );
      },
      icon: const Icon(Icons.copy),
      label: Text(S.of(context).copy),
    );
    final downloadButton = OutlinedButton.icon(
      onPressed: () {
        final bytes = utf8.encode(codesText);
        TbDashboardExportModule.saveWithFilePicker('backup-codes.txt', bytes);
      },
      icon: const Icon(Icons.download),
      label: Text(S.of(context).downloadTxt),
    );
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          ref.invalidate(acountTwoFactorSettingsProvider);
        }
      },
      child: PinnedFooterScrollView(
        maxContentWidth: formMaxWidth,
        padding: const EdgeInsets.only(bottom: 16),
        footer: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onConfigured,
                child: Text(S.of(context).done),
              ),
            ),
            ?alternative,
          ],
        ),
        child: Column(
          spacing: 20,
          children: [
            Column(
              spacing: 8,
              children: [
                Text(
                  S.of(context).backupCodesDescription,
                  style: TbTextStyles.bodyMedium,
                ),
                Text(
                  S.of(context).backupCodesWarning,
                  style: TbTextStyles.bodyMedium,
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.bordersLight),
              ),
              child: SelectableRegion(
                selectionControls: MaterialTextSelectionControls(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12,
                  children: chunkList(codes, 2)
                      .map(
                        (e) => Wrap(
                          alignment: WrapAlignment.spaceAround,
                          spacing: 16,
                          runSpacing: 12,
                          children: [
                            Text(e[0], style: TbTextStyles.labelLarge),
                            Text(e[1], style: TbTextStyles.labelLarge),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            if (stackButtons)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [copyButton, downloadButton],
              )
            else
              Row(
                spacing: 8,
                children: [
                  Expanded(child: copyButton),
                  Expanded(child: downloadButton),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Future<void> getCodes(FormGroup form) async {
    loading.value = true;
    try {
      await getIt<ITbClientService>().client
          .getTwoFactorAuthConfigControllerApi()
          .generateTwoFaAccountConfig(providerType: config.providerType);
    } catch (e) {
      // getIt<IOverlayService>().showErrorNotification(
      //   (ctx) => "Error sending code: $e",
      // );
    }
    loading.value = false;
  }
}

List<List<T>> chunkList<T>(Iterable<T> list, int chunkSize) {
  final List<List<T>> chunks = [];
  for (int i = 0; i < list.length; i += chunkSize) {
    chunks.add(list.toList().sublist(i, i + chunkSize));
  }
  return chunks;
}
