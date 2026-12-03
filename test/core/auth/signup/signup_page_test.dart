// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:reactive_phone_form_field/reactive_phone_form_field.dart';
import 'package:thingsboard_app/core/auth/signup/signup_page.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

SignUpField _field(SignUpFieldId id, {bool required = true}) => SignUpField(
  (b) => b
    ..id = id
    ..label = id.name
    ..required_ = required,
);

FormControl<String> _control(SignUpFieldId id, String? value) =>
    FormControl(value: value, validators: signUpFieldValidators(_field(id)));

FormGroup _form(List<SignUpFieldId> ids) {
  final fields = ids.map(_field).toList();
  return FormGroup({
    for (final field in fields) field.id.name: signUpFieldControl(field),
  }, validators: signUpFormValidators(fields));
}

void main() {
  test('the email field rejects a malformed address', () {
    expect(
      _control(SignUpFieldId.EMAIL, 'bad@').errors,
      contains(ValidationMessage.email),
    );
    expect(_control(SignUpFieldId.EMAIL, 'user@example.com').valid, isTrue);
  });

  test('other text fields take any text', () {
    expect(_control(SignUpFieldId.FIRST_NAME, 'bad@').valid, isTrue);
  });

  test('a required field rejects an empty value', () {
    expect(
      _control(SignUpFieldId.EMAIL, null).errors,
      contains(ValidationMessage.required),
    );
  });

  test('passwords need at least 6 characters', () {
    for (final id in [SignUpFieldId.PASSWORD, SignUpFieldId.REPEAT_PASSWORD]) {
      expect(
        _control(id, 'abcde').errors,
        contains(ValidationMessage.minLength),
      );
      expect(_control(id, 'abcdef').valid, isTrue);
    }
  });

  test('the repeated password has to match', () {
    final form = _form([SignUpFieldId.PASSWORD, SignUpFieldId.REPEAT_PASSWORD]);
    form.control(SignUpFieldId.PASSWORD.name).value = 'abcdef';
    form.control(SignUpFieldId.REPEAT_PASSWORD.name).value = 'abcdeg';
    expect(
      form.control(SignUpFieldId.REPEAT_PASSWORD.name).errors,
      contains(ValidationMessage.mustMatch),
    );
  });

  test('a required phone rejects an empty number', () {
    final phone = signUpFieldControl(_field(SignUpFieldId.PHONE));
    expect(phone.errors, contains(PhoneValidationMessage.required));
  });

  test('an optional phone may stay empty but must be valid once typed', () {
    final phone = signUpFieldControl(
      _field(SignUpFieldId.PHONE, required: false),
    ) as FormControl<PhoneNumber>;
    expect(phone.valid, isTrue);

    phone.value = const PhoneNumber(isoCode: IsoCode.UA, nsn: '12');
    expect(phone.errors, contains(PhoneValidationMessage.invalidPhoneNumber));

    phone.value = const PhoneNumber(isoCode: IsoCode.UA, nsn: '501234567');
    expect(phone.valid, isTrue);
  });

  test('a required country has to be picked', () {
    final country = signUpFieldControl(
      _field(SignUpFieldId.COUNTRY),
    ) as FormControl<IsoCode>;
    expect(country.errors, contains(ValidationMessage.required));

    country.value = IsoCode.UA;
    expect(country.valid, isTrue);
  });

  test('a zip code is checked against the picked country', () {
    final form = _form([SignUpFieldId.COUNTRY, SignUpFieldId.ZIP]);
    form.control(SignUpFieldId.COUNTRY.name).value = IsoCode.US;
    form.control(SignUpFieldId.ZIP.name).value = '1234';
    expect(form.control(SignUpFieldId.ZIP.name).hasErrors, isTrue);

    form.control(SignUpFieldId.ZIP.name).value = '12345';
    expect(form.valid, isTrue);
  });

  test('the country is sent by its English name', () {
    expect(signUpFieldValue(IsoCode.UA), 'Ukraine');
    expect(signUpFieldValue(IsoCode.DE), 'Germany');
  });

  test('the phone is sent in E.164 format', () {
    expect(
      signUpFieldValue(
        const PhoneNumber(isoCode: IsoCode.UA, nsn: '501234567'),
      ),
      '+380501234567',
    );
  });

  test('an empty phone or field is not sent', () {
    expect(
      signUpFieldValue(const PhoneNumber(isoCode: IsoCode.US, nsn: '')),
      isNull,
    );
    expect(signUpFieldValue(null), isNull);
  });

  test('text fields are sent as typed', () {
    expect(signUpFieldValue('Kyiv'), 'Kyiv');
  });

  test('an empty phone takes the dial code of the picked country', () async {
    final form = _form([SignUpFieldId.COUNTRY, SignUpFieldId.PHONE]);
    final phone = PhoneController();
    final link = phoneFollowsCountry(form, phone);
    addTearDown(() => link?.cancel());

    form.control(SignUpFieldId.COUNTRY.name).value = IsoCode.DE;
    await Future<void>.delayed(Duration.zero);

    expect(phone.value.isoCode, IsoCode.DE);
  });

  test('a typed phone keeps its own country', () async {
    final form = _form([SignUpFieldId.COUNTRY, SignUpFieldId.PHONE]);
    final phone = PhoneController(
      initialValue: const PhoneNumber(isoCode: IsoCode.UA, nsn: '501234567'),
    );
    final link = phoneFollowsCountry(form, phone);
    addTearDown(() => link?.cancel());

    form.control(SignUpFieldId.COUNTRY.name).value = IsoCode.DE;
    await Future<void>.delayed(Duration.zero);

    expect(phone.value.isoCode, IsoCode.UA);
  });

  test('without both fields nothing is linked', () {
    final phone = PhoneController();
    expect(phoneFollowsCountry(_form([SignUpFieldId.PHONE]), phone), isNull);
    expect(phoneFollowsCountry(_form([SignUpFieldId.COUNTRY]), phone), isNull);
  });
}
