// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/widgets.dart';
import 'package:timeago/timeago.dart' as timeago;

/// [time] relative to now ("5 minutes ago", or "5m" when [short]) in the
/// app's language, or in English for one timeago has no messages for:
/// Georgian (ka), Lithuanian (lt), Slovak (sk) and Slovenian (sl) as of
/// timeago 3.7.1.
/// A new app language needs a case here; time_ago_test checks every one.
String timeAgo(BuildContext context, DateTime time, {bool short = false}) {
  final locale = Localizations.localeOf(context);
  final messages = _messages(locale, short);
  if (messages == null) {
    return timeago.format(time, locale: short ? 'en_short' : 'en');
  }
  final key = '${locale.toLanguageTag()}${short ? '_short' : ''}';
  timeago.setLocaleMessages(key, messages);
  return timeago.format(time, locale: key);
}

timeago.LookupMessages? _messages(Locale locale, bool short) =>
    switch (locale.languageCode) {
      'ar' => short ? timeago.ArShortMessages() : timeago.ArMessages(),
      'ca' => short ? timeago.CaShortMessages() : timeago.CaMessages(),
      'cs' => short ? timeago.CsShortMessages() : timeago.CsMessages(),
      'da' => short ? timeago.DaShortMessages() : timeago.DaMessages(),
      'de' => short ? timeago.DeShortMessages() : timeago.DeMessages(),
      'el' => short ? timeago.GrShortMessages() : timeago.GrMessages(),
      'es' => short ? timeago.EsShortMessages() : timeago.EsMessages(),
      'fi' => short ? timeago.FiShortMessages() : timeago.FiMessages(),
      'fr' => short ? timeago.FrShortMessages() : timeago.FrMessages(),
      'he' => short ? timeago.HeShortMessages() : timeago.HeMessages(),
      'hi' => short ? timeago.HiShortMessages() : timeago.HiMessages(),
      // timeago's Hungarian reads «ezelőtt 5 napok e»; ours says «5 napja».
      'hu' => _HuMessages(short: short),
      'id' => short ? timeago.IdShortMessages() : timeago.IdMessages(),
      'it' => short ? timeago.ItShortMessages() : timeago.ItMessages(),
      // Japanese, Korean and Polish have no short form.
      'ja' => timeago.JaMessages(),
      'ko' => timeago.KoMessages(),
      'lv' => short ? timeago.LvShortMessages() : timeago.LvMessages(),
      'nl' => short ? timeago.NlShortMessages() : timeago.NlMessages(),
      'no' => short ? timeago.NbNoShortMessages() : timeago.NbNoMessages(),
      'pl' => timeago.PlMessages(),
      // Brazilian and European Portuguese (pt_PT) share the Brazilian
      // messages: «há 5 minutos» reads the same in both.
      'pt' => short ? timeago.PtBrShortMessages() : timeago.PtBrMessages(),
      'ro' => short ? timeago.RoShortMessages() : timeago.RoMessages(),
      'sv' => short ? timeago.SvShortMessages() : timeago.SvMessages(),
      'th' => short ? timeago.ThShortMessages() : timeago.ThMessages(),
      'tr' => short ? timeago.TrShortMessages() : timeago.TrMessages(),
      'uk' => short ? timeago.UkShortMessages() : timeago.UkMessages(),
      'vi' => short ? timeago.ViShortMessages() : timeago.ViMessages(),
      // Chinese has no short form; the plain `zh` translation is Simplified.
      'zh' => switch (locale.countryCode) {
        'TW' => timeago.ZhMessages(),
        _ => timeago.ZhCnMessages(),
      },
      _ => null,
    };

/// Hungarian relative time: the "-ja/-je" ago forms («5 perce», «2 órája»),
/// which need no prefix or suffix.
class _HuMessages implements timeago.LookupMessages {
  const _HuMessages({required this.short});

  final bool short;

  @override
  String prefixAgo() => '';
  @override
  String prefixFromNow() => '';
  @override
  String suffixAgo() => '';
  @override
  String suffixFromNow() => '';
  @override
  String lessThanOneMinute(int seconds) => short ? 'most' : 'néhány másodperce';
  @override
  String aboutAMinute(int minutes) => short ? '1 perce' : 'egy perce';
  @override
  String minutes(int minutes) => '$minutes perce';
  @override
  String aboutAnHour(int minutes) =>
      short ? '~1 órája' : 'körülbelül egy órája';
  @override
  String hours(int hours) => '$hours órája';
  @override
  String aDay(int hours) => short ? '1 napja' : 'egy napja';
  @override
  String days(int days) => '$days napja';
  @override
  String aboutAMonth(int days) =>
      short ? '~1 hónapja' : 'körülbelül egy hónapja';
  @override
  String months(int months) => '$months hónapja';
  @override
  String aboutAYear(int year) => short ? '~1 éve' : 'körülbelül egy éve';
  @override
  String years(int years) => '$years éve';
  @override
  String wordSeparator() => ' ';
}
