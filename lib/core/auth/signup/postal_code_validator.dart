// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:reactive_forms/reactive_forms.dart';
import 'package:reactive_phone_form_field/reactive_phone_form_field.dart';
import 'package:thingsboard_app/core/auth/login/widgets/text_field.dart';

/// The postal code formats the web UI checks, by country.
const _postalCodePatterns = <IsoCode, String>{
  IsoCode.AU: '[0-9]{4}',
  IsoCode.AT: '[0-9]{4}',
  IsoCode.BE: '[0-9]{4}',
  IsoCode.BR: '[0-9]{5}-?[0-9]{3}',
  IsoCode.CA: '(?!.*[DFIOQU])[A-VXY][0-9][A-Z][ -]?[0-9][A-Z][0-9]',
  IsoCode.DK: '[0-9]{3,4}',
  IsoCode.FO: '[0-9]{3,4}',
  IsoCode.DE: '[0-9]{5}',
  IsoCode.HU: '[0-9]{4}',
  IsoCode.IT: '[0-9]{5}',
  IsoCode.JP: r'\d{3}-\d{4}',
  IsoCode.LU: r'(L\s*([-—–]))\s*?\d{4}',
  IsoCode.NL: r'[1-9][0-9]{3}\s?[a-zA-Z]{2}',
  IsoCode.PL: '[0-9]{2}-[0-9]{3}',
  IsoCode.ES: '((0[1-9]|5[0-2])|[1-4][0-9])[0-9]{3}',
  IsoCode.SE: r'\d{3}\s?\d{2}',
  IsoCode.GB:
      '[A-Za-z]{1,2}[0-9Rr][0-9A-Za-z]? [0-9][ABD-HJLNP-UW-Zabd-hjlnp-uw-z]{2}',
  IsoCode.US: r'(\d{5}(-\d{4})?)',
};

/// The zip as it is both checked and sent: trimmed, null when nothing is left.
String? trimmedPostalCode(String? zip) {
  final value = zip?.trim();
  return value == null || value.isEmpty ? null : value;
}

/// A form group validator that sets [TbValicationMessages.postalCode] on the
/// zip control when it does not fit the postal code format of the country
/// picked in the country control.
///
/// The whole [trimmedPostalCode] has to match. A country without a known
/// format, no country, or an empty zip passes.
class PostalCodeValidator extends Validator<dynamic> {
  const PostalCodeValidator(this.countryControlName, this.zipControlName);

  final String countryControlName;
  final String zipControlName;

  @override
  Map<String, dynamic>? validate(AbstractControl<dynamic> control) {
    if (control is! FormGroup) return null;
    final zip = control.control(zipControlName);
    final country = control.control(countryControlName).value as IsoCode?;
    final pattern = _postalCodePatterns[country];
    final value = trimmedPostalCode(zip.value as String?);

    if (pattern != null &&
        value != null &&
        !RegExp('^(?:$pattern)\$').hasMatch(value)) {
      zip.setErrors({...zip.errors, TbValicationMessages.postalCode: true});
    } else {
      zip.removeError(TbValicationMessages.postalCode);
    }
    return null;
  }
}
