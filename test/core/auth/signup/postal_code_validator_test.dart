// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:reactive_phone_form_field/reactive_phone_form_field.dart';
import 'package:thingsboard_app/core/auth/login/widgets/text_field.dart';
import 'package:thingsboard_app/core/auth/signup/postal_code_validator.dart';

FormGroup _form({IsoCode? country, String? zip}) => FormGroup(
  {
    'COUNTRY': FormControl<IsoCode>(value: country),
    'ZIP': FormControl<String>(value: zip),
  },
  validators: [const PostalCodeValidator('COUNTRY', 'ZIP')],
);

bool _zipValid(IsoCode? country, String? zip) =>
    !_form(country: country, zip: zip).control('ZIP').hasErrors;

void main() {
  test('a zip code is checked against the selected country', () {
    expect(_zipValid(IsoCode.US, '12345'), isTrue);
    expect(_zipValid(IsoCode.US, '12345-6789'), isTrue);
    expect(_zipValid(IsoCode.US, '1234'), isFalse);
    expect(_zipValid(IsoCode.DE, '10115'), isTrue);
    expect(_zipValid(IsoCode.GB, 'SW1A 1AA'), isTrue);
    expect(_zipValid(IsoCode.CA, 'K1A 0B1'), isTrue);
    expect(_zipValid(IsoCode.PL, '00-950'), isTrue);
    expect(_zipValid(IsoCode.PL, '00950'), isFalse);
  });

  test('the whole value has to match, not just a part of it', () {
    expect(_zipValid(IsoCode.AU, '2000'), isTrue);
    expect(_zipValid(IsoCode.AU, 'abc2000xyz'), isFalse);
    expect(_zipValid(IsoCode.US, '12345@example.com'), isFalse);
    expect(_zipValid(IsoCode.US, ' 12345 '), isFalse);
  });

  test('any zip code passes for a country without a known format', () {
    expect(_zipValid(IsoCode.UA, 'anything'), isTrue);
  });

  test('any zip code passes while no country is selected', () {
    expect(_zipValid(null, 'anything'), isTrue);
  });

  test('an empty zip code is left to the required check', () {
    expect(_zipValid(IsoCode.US, null), isTrue);
    expect(_zipValid(IsoCode.US, ''), isTrue);
  });

  test('changing the country checks the zip code again', () {
    final form = _form(country: IsoCode.UA, zip: '1234');
    expect(form.control('ZIP').hasErrors, isFalse);

    form.control('COUNTRY').value = IsoCode.US;
    expect(
      form.control('ZIP').errors,
      contains(TbValicationMessages.postalCode),
    );
    expect(form.invalid, isTrue);

    form.control('COUNTRY').value = IsoCode.AU;
    expect(form.control('ZIP').hasErrors, isFalse);
    expect(form.valid, isTrue);
  });

  test("keeps the zip field's own errors", () {
    final form = FormGroup(
      {
        'COUNTRY': FormControl<IsoCode>(value: IsoCode.US),
        'ZIP': FormControl<String>(
          value: '1234',
          validators: [Validators.minLength(10)],
        ),
      },
      validators: [const PostalCodeValidator('COUNTRY', 'ZIP')],
    );
    expect(
      form.control('ZIP').errors.keys,
      containsAll([
        ValidationMessage.minLength,
        TbValicationMessages.postalCode,
      ]),
    );
  });
}
