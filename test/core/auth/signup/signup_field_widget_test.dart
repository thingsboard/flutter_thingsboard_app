// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:reactive_phone_form_field/reactive_phone_form_field.dart';
import 'package:thingsboard_app/core/auth/signup/signup_field_widget.dart';
import 'package:thingsboard_app/core/auth/signup/signup_page.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/widgets/tb_country_picker.dart';
import 'package:thingsboard_app/widgets/tb_drop_down_text_field.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

SignUpField _field(SignUpFieldId id, String label) => SignUpField(
  (b) => b
    ..id = id
    ..label = label
    ..required_ = true,
);

Future<void> _pumpForm(
  WidgetTester tester,
  FormGroup form,
  SignUpField field, {
  PhoneController? phoneController,
}) async {
  final phone = phoneController ?? PhoneController();
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => Scaffold(
          body: ReactiveForm(
            formGroup: form,
            child: SingUpFieldWidget(field: field, phoneController: phone),
          ),
        ),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: const [
        ...S.localizationsDelegates,
        ...PhoneFieldLocalization.delegates,
        CountryNamesDelegate(),
      ],
      supportedLocales: S.supportedLocales,
    ),
  );
  await tester.pumpAndSettle();
}

Future<FormGroup> _pump(
  WidgetTester tester,
  SignUpField field, {
  PhoneController? phoneController,
}) async {
  final form = FormGroup({field.id.name: signUpFieldControl(field)});
  await _pumpForm(tester, form, field, phoneController: phoneController);
  return form;
}

/// What the country sheet reports when [isoCode] is tapped in it.
void _pick(WidgetTester tester, IsoCode isoCode) => tester
    .widget<TbDropDownTextField<IsoCode>>(
      find.byType(TbDropDownTextField<IsoCode>),
    )
    .onSelected!(isoCode);

void main() {
  testWidgets('the country shows its flag and name', (tester) async {
    final form = await _pump(tester, _field(SignUpFieldId.COUNTRY, 'Country'));
    expect(find.text('Country*'), findsOneWidget);

    form.control(SignUpFieldId.COUNTRY.name).value = IsoCode.UA;
    await tester.pumpAndSettle();

    expect(find.text('🇺🇦 Ukraine'), findsOneWidget);
  });

  testWidgets('a required country says so once touched', (tester) async {
    final form = await _pump(tester, _field(SignUpFieldId.COUNTRY, 'Country'));
    expect(find.text('Country is required.'), findsNothing);

    form.control(SignUpFieldId.COUNTRY.name).markAsTouched();
    await tester.pumpAndSettle();
    expect(find.text('Country is required.'), findsOneWidget);

    form.control(SignUpFieldId.COUNTRY.name).value = IsoCode.UA;
    await tester.pumpAndSettle();
    expect(find.text('Country is required.'), findsNothing);
  });

  testWidgets('picking a country sets the dial code of an empty phone', (
    tester,
  ) async {
    final phone = PhoneController();
    await _pump(
      tester,
      _field(SignUpFieldId.COUNTRY, 'Country'),
      phoneController: phone,
    );

    _pick(tester, IsoCode.DE);

    expect(phone.value, const PhoneNumber(isoCode: IsoCode.DE, nsn: ''));
  });

  testWidgets('picking a country keeps a typed phone as it is', (tester) async {
    const typed = PhoneNumber(isoCode: IsoCode.UA, nsn: '501234567');
    final phone = PhoneController(initialValue: typed);
    await _pump(
      tester,
      _field(SignUpFieldId.COUNTRY, 'Country'),
      phoneController: phone,
    );

    _pick(tester, IsoCode.DE);

    expect(phone.value, typed);
  });

  testWidgets('the phone shows its country and checks the number', (
    tester,
  ) async {
    final form = await _pump(
      tester,
      _field(SignUpFieldId.PHONE, 'Phone'),
      phoneController: PhoneController(),
    );
    expect(find.text('Phone*'), findsOneWidget);
    expect(find.text('+ 1'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '12');
    await tester.pumpAndSettle();
    expect(form.control(SignUpFieldId.PHONE.name).invalid, isTrue);

    await tester.enterText(find.byType(TextField), '2015550123');
    await tester.pumpAndSettle();
    expect(form.control(SignUpFieldId.PHONE.name).valid, isTrue);
  });

  testWidgets('the zip code says when it does not fit the country', (
    tester,
  ) async {
    final country = _field(SignUpFieldId.COUNTRY, 'Country');
    final zip = _field(SignUpFieldId.ZIP, 'Zip');
    final form = FormGroup({
      country.id.name: signUpFieldControl(country),
      zip.id.name: signUpFieldControl(zip),
    }, validators: signUpFormValidators([country, zip]));
    await _pumpForm(tester, form, zip);
    form.control(country.id.name).value = IsoCode.US;
    form.control(zip.id.name)
      ..value = '1234'
      ..markAsTouched();
    await tester.pumpAndSettle();

    expect(find.text('Postal code is invalid'), findsOneWidget);
  });
}
