// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/utils/ui/tb_alert_dialog.dart';

/// Asks to confirm acknowledging or clearing an alarm; true on Yes.
Future<bool> confirmAlarmAction(
  BuildContext context, {
  required String title,
  required String text,
}) async {
  final response = await showDialog<bool>(
    context: context,
    builder: (context) {
      return TbAlertDialog(
        title: Text(title),
        content: Text(text),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              S.of(context).no,
              style: TbTextStyles.labelLarge.copyWith(
                color: Colors.black.withValues(alpha: .87),
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              S.of(context).yes,
              style: TbTextStyles.labelLarge.copyWith(
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
        ],
      );
    },
  );
  return response ?? false;
}

Future<bool> confirmAcknowledgeAlarm(BuildContext context) =>
    confirmAlarmAction(
      context,
      title: S.of(context).alarmAcknowledgeTitle,
      text: S.of(context).alarmAcknowledgeText,
    );

Future<bool> confirmClearAlarm(BuildContext context) => confirmAlarmAction(
  context,
  title: S.of(context).alarmClearTitle,
  text: S.of(context).alarmClearText,
);
