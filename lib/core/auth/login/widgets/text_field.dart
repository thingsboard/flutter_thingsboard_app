// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/generated/l10n.dart';

class TbValicationMessages {
  static const invalidCode = 'invalidCode';
  static const tooManyRequests = 'tooManyRequest';

  /// Carries the server's own message as `{'message': ...}`.
  static const rejected = 'rejected';

  static const postalCode = 'postalCode';
}

extension RejectCode on AbstractControl<Object?> {
  /// Clears a rejected verification code and focuses the field for the next
  /// one, keeping [reason] (a [TbValicationMessages] key) on screen.
  void rejectCode(String reason, {String? message}) {
    value = null;
    setErrors({
      reason: {'message': ?message},
    });
    markAsTouched();
    if (this case final FormControl<Object?> control) control.focus();
  }
}

class TbTextField extends HookWidget {
  const TbTextField({
    super.key,
    this.hint = '',
    this.label = '',
    this.onSubmit,
    this.type,
    this.obscureText = false,
    this.autoFillHints,
    this.onMaxLengthReched,
    this.autoFocus = false,
    this.prefixIcon,
    this.suffixIcon,
    required this.formControlName,
    this.onPressed,
    this.readOnly = false,
  });
  final bool obscureText;
  final VoidCallback? onMaxLengthReched;
  final String hint;
  final String label;
  final VoidCallback? onSubmit;
  final String formControlName;
  final Iterable<String>? autoFillHints;
  final TextInputType? type;
  final bool autoFocus;
  final Widget? prefixIcon;
  final VoidCallback? onPressed;
  final Widget? suffixIcon;
  final bool readOnly;

  static final _leftToRightTypes = [
    TextInputType.emailAddress,
    TextInputType.number,
    TextInputType.phone,
    TextInputType.url,
    TextInputType.visiblePassword,
  ];

  /// Emails, passwords, codes and numbers read left to right in every
  /// language, as RTL guidelines ask.
  bool get _leftToRight =>
      obscureText ||
      _leftToRightTypes.contains(type) ||
      (autoFillHints ?? const <String>[]).any(
        const {
          AutofillHints.email,
          AutofillHints.password,
          AutofillHints.newPassword,
          AutofillHints.oneTimeCode,
        }.contains,
      );

  @override
  Widget build(BuildContext context) {
    final form = ReactiveForm.of(context) as FormControlCollection?;
    final node = useFocusNode();
    final formControl = form?.control(formControlName);
    final bool isRequired = (formControl?.validators ?? []).contains(
      Validators.required,
    );
    final MaxLengthValidator? maxLengthValidator =
        (formControl?.validators ?? [])
            .whereType<MaxLengthValidator>()
            .firstOrNull;

    final int? counterMaxValue = maxLengthValidator?.maxLength;
    final isVisible = useState(false);
    final isTouched = useRef(false);
    final isError = useRef(false);
    final isErrorState = useState(false);
    // final theme = Theme.of(context);
    final counter = useState(0);
    final errorColor =
        Theme.of(context).inputDecorationTheme.errorStyle?.color ??
        AppColors.textError;
    //  final iconStateColor = isErrorState.value ? AppColors.textError : null;

    useEffect(() {
      void updateState() {
        isError.value = formControl?.invalid ?? false;
        isErrorState.value = isError.value && isTouched.value;
      }

      final errors = formControl?.statusChanged.listen((e) {
        isError.value = e == ControlStatus.invalid;
        updateState();
      });

      final touches = formControl?.touchChanges.listen((e) {
        isTouched.value = e;
        updateState();
      });
      // Also when the value is set in code, like a cleared rejected code.
      final values = formControl?.valueChanges.listen((value) {
        counter.value = value?.toString().length ?? 0;
      });
      void cancel() {
        touches?.cancel();
        errors?.cancel();
        values?.cancel();
      }

      return cancel;
    }, [formControl]);

    final field = ReactiveTextField(
      focusNode: node,
      readOnly: readOnly,
      onTap: (control) {
        if (onPressed != null) {
          onPressed?.call();
          node.unfocus();
        }
      },
      onChanged: (control) {
        if ((control.value?.toString().length ?? 0) == counterMaxValue) {
          onMaxLengthReched?.call();
        }
      },
      autofocus: autoFocus,
      // Room for the error or counter line under the field when it is
      // scrolled into view. Without either line the field also fits a
      // landscape phone with the keyboard open, where a taller area would be
      // revealed from its bottom edge and push the label under the app bar.
      scrollPadding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        counterMaxValue != null || isErrorState.value ? 56 : 20,
      ),
      onSubmitted: (_) => onSubmit?.call(),
      maxLength: counterMaxValue,
      cursorHeight: TbTextStyles.bodyLarge.fontSize,
      obscureText: obscureText && !isVisible.value,
      keyboardType: type,
      autofillHints: autoFillHints,
      formControlName: formControlName,
      validationMessages: {
        ValidationMessage.required: (error) =>
            S.of(context).fieldIsRequired(label),
        ValidationMessage.email: (error) => S.of(context).emailInvalidText,
        ValidationMessage.mustMatch: (error) => 'Fields must match',
        ValidationMessage.minLength: (error) {
          final desc = error as Map;
          return '$label is too short, required length is ${desc['requiredLength']}';
        },
        ValidationMessage.maxLength: (error) {
          final desc = error as Map;
          return '$label is too long, required lenght is ${desc['requiredLength']}';
        },
        TbValicationMessages.tooManyRequests: (error) =>
            S.of(context).verificationCodeManyRequest,
        TbValicationMessages.invalidCode: (error) =>
            S.of(context).verificationCodeIncorrect,
        TbValicationMessages.rejected: (error) =>
            (error as Map)['message'] as String? ?? S.of(context).unknownError,
        TbValicationMessages.postalCode: (error) =>
            S.of(context).postalCodeIsInvalid,
      },
      style: TbTextStyles.bodyLarge.copyWith(
        color: isErrorState.value ? errorColor : null,
      ),
      decoration: InputDecoration(
        counterText: maxLengthValidator != null
            ? '${counter.value}/$counterMaxValue'
            : null,
        suffixIcon:
            suffixIcon ??
            (obscureText
                ? IconButton(
                    splashRadius: 10,

                    icon: Icon(
                      !isVisible.value
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color:
                          Theme.of(context)
                              .inputDecorationTheme
                              .suffixIconColor ??
                          AppColors.iconDisabled,
                      size: 24,
                    ),

                    onPressed: () {
                      isVisible.value = !isVisible.value;
                    },
                  )
                : const SizedBox(width: 24)),
        prefixIcon: prefixIcon,
        labelText: isRequired ? '$label*' : label,
        hintText: hint,
        errorMaxLines: 4,

        isDense: true,
        border: const OutlineInputBorder(),
        // Override theme styles when there's an error state
        labelStyle: isErrorState.value
            ? TbTextStyles.bodyLarge.copyWith(color: errorColor)
            : null,
        floatingLabelStyle: isErrorState.value
            ? WidgetStateTextStyle.resolveWith((Set<WidgetState> states) {
                return TbTextStyles.labelSmall.copyWith(color: errorColor);
              })
            : null,
      ),
    );
    // The whole field, not only its text: an RTL layout would put the suffix
    // before the text and indent it.
    return _leftToRight
        ? Directionality(textDirection: TextDirection.ltr, child: field)
        : field;
  }
}
