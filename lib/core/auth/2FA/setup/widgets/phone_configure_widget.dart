// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:reactive_phone_form_field/reactive_phone_form_field.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/core/auth/2FA/setup/widgets/code_widget.dart';
import 'package:thingsboard_app/core/auth/2FA/setup/widgets/totp_configure_widget.dart';
import 'package:thingsboard_app/core/auth/2FA/two_fa_code_rejection.dart';
import 'package:thingsboard_app/core/auth/2FA/two_fa_providers_helper.dart';
import 'package:thingsboard_app/core/auth/login/provider/login_provider.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/silent_request.dart';
import 'package:thingsboard_app/widgets/fill_scroll_view.dart';
import 'package:thingsboard_app/widgets/pinned_footer_scroll_view.dart';
import 'package:thingsboard_app/widgets/tb_country_picker.dart';
import 'package:thingsboard_app/widgets/tb_drop_down_text_field.dart';
import 'package:thingsboard_app/widgets/tb_phone_field.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class PhoneConfigureWidget extends TwoFaConfigWidget<SmsTwoFaAccountConfig> {
  const PhoneConfigureWidget({
    required super.config,
    required super.loading,
    required super.onConfigured,
    super.alternative,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final codeSent = useState(false);
    final providerData = getTwoFaProviderData(TwoFaProviderType.SMS);

    final form = useMemoized(
      () => FormGroup({
        'phone': FormControl<PhoneNumber>(
          validators: [PhoneValidators.valid, PhoneValidators.required],
        ),
        'countryCode': FormControl<IsoCode>(value: IsoCode.US),
      }),
    );

    final phoneController = useMemoized(
      () => PhoneController(
        initialValue: PhoneNumber(isoCode: IsoCode.fromJson('US'), nsn: ''),
      ),
    );

    if (!codeSent.value) {
      return ReactiveForm(
        formGroup: form,
        child: PinnedFooterScrollView(
          maxContentWidth: formMaxWidth,
          padding: const EdgeInsets.symmetric(vertical: 8),
          footer: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              SizedBox(
                width: double.infinity,
                child: ReactiveFormConsumer(
                  builder: (context, formGroup, _) {
                    return FilledButton(
                      onPressed:
                          formGroup.control('phone').invalid || loading.value
                          ? null
                          : () async {
                              await _handleSendCode(form, codeSent);
                            },
                      child: loading.value
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(S.of(context).sendCode),
                    );
                  },
                ),
              ),
              ?alternative,
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              Text(
                S.of(context).enterAPhoneNumberToUseAsYourAuthenticator,
                style: TbTextStyles.bodyMedium,
              ),
              TbDropDownTextField<IsoCode>(
                formControlName: 'countryCode',
                selectedItemBuilder: (country) =>
                    countryDisplayName(context, country),
                label: S.of(context).country,
                bottomSheetBuilder: (context, value) => const TbCountryPicker(),
                onSelected: (country) {
                  if (country != null) {
                    phoneController.value = PhoneNumber(
                      isoCode: country,
                      nsn: phoneController.value.nsn,
                    );
                  }
                },
              ),
              TbPhoneField(controller: phoneController),
            ],
          ),
        ),
      );
    }

    final PhoneNumber phoneNumber = form.control('phone').value as PhoneNumber;
    return CodeWidget(
      alternative: alternative,
      resend: () async {
        await _sendCode(form);
      },
      data: providerData,
      onSubmnit: (control) async {
        await _onCodeSubmit(
          control,
          form,
          ref.read(loginProvider.notifier).logout,
        );
      },
      title: providerData.descFunction(context, phoneNumber.international),
      resendTimeoutSeconds: 30,
    );
  }

  Future<void> _handleSendCode(
    FormGroup form,
    ValueNotifier<bool> codeSent,
  ) async {
    if (await _sendCode(form)) {
      codeSent.value = true;
    }
  }

  Future<bool> _sendCode(FormGroup form) async {
    loading.value = true;
    try {
      final PhoneNumber phoneNumber =
          form.control('phone').value as PhoneNumber;

      final updatedConfig = config.rebuild(
        (b) => b..phoneNumber = phoneNumber.international,
      );
      await getIt<ITbClientService>().client
          .getTwoFactorAuthConfigControllerApi()
          .submitTwoFaAccountConfig(twoFaAccountConfig: updatedConfig);
      return true;
    } catch (e) {
      return false;
    } finally {
      loading.value = false;
    }
  }

  Future<void> _onCodeSubmit(
    AbstractControl<dynamic> control,
    FormGroup form,
    Future<void> Function() logout,
  ) async {
    final code = control.value?.toString();
    if (code == null || code.isEmpty) {
      return;
    }

    loading.value = true;
    try {
      final phoneNumber = form.control('phone').value as PhoneNumber;

      final updatedConfig = config.rebuild(
        (b) => b..phoneNumber = phoneNumber.international,
      );
      await getIt<ITbClientService>().client
          .getTwoFactorAuthConfigControllerApi()
          .verifyAndSaveTwoFaAccountConfig(
            twoFaAccountConfig: updatedConfig,
            verificationCode: code,
            extra: silentRequestExtra(),
          );
      onConfigured();
    } catch (e) {
      control.showCodeRejection(e, logout: logout);
    } finally {
      loading.value = false;
    }
  }
}
