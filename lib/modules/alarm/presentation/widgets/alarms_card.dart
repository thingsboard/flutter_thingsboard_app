// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarms_base.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_app/utils/translation_utils.dart';
import 'package:thingsboard_app/utils/ui/content_direction.dart';
import 'package:thingsboard_app/widgets/title_date_row.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class AlarmCard extends StatefulWidget {
  const AlarmCard({super.key, required this.alarm});
  final AlarmInfo alarm;

  @override
  State<StatefulWidget> createState() => _AlarmCardState();
}

class _AlarmCardState extends State<AlarmCard> {
  final entityDateFormat = DateFormat('yyyy-MM-dd');
  final ICustomTranslationService customTranslationService = getIt();

  @override
  Widget build(BuildContext context) {
    final title = Text(
      customTranslationService.translate(widget.alarm.type),
      textDirection: contentDirection(context, widget.alarm.type),
      textAlign: layoutStart(context),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TbTextStyles.labelLarge,
    );
    final date = Text(
      entityDateFormat.format(
        DateTime.fromMillisecondsSinceEpoch(widget.alarm.createdTime!),
      ),
      style: TbTextStyles.bodyMedium.copyWith(
        color: Colors.black.withValues(alpha: .54),
      ),
    );
    final severity = Text(
      widget.alarm.severity.getTranslatedAlarmSeverity(context),
      style: TbTextStyles.labelMedium.copyWith(
        color: widget.alarm.severity.toColor(),
      ),
    );
    final originator = Text(
      customTranslationService.translate(widget.alarm.originatorName),
      style: TbTextStyles.bodyMedium.copyWith(
        color: Colors.black.withValues(alpha: .54),
      ),
    );
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadiusDirectional.only(
          topStart: Radius.circular(4),
          bottomStart: Radius.circular(4),
        ),
        border: BorderDirectional(
          start: BorderSide(color: widget.alarm.severity.toColor(), width: 4),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Flexible(
            fit: FlexFit.tight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  // Stacked, the title gets the full width and the severity
                  // moves to the date's line.
                  child: TitleDateRow.stacks(context)
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 4,
                          children: [
                            title,
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8,
                              children: [date, severity],
                            ),
                            originator,
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            TitleDateRow(spacing: 5, title: title, date: date),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 5,
                              children: [
                                Expanded(child: originator),
                                severity,
                              ],
                            ),
                          ],
                        ),
                ),
                Divider(
                  height: 24,
                  thickness: 1,
                  color: Colors.black.withValues(alpha: .05),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: Text(
                          widget.alarm.status.getTranslatedAlarmStatus(context),
                          style: TbTextStyles.bodyMedium.copyWith(
                            color: Colors.black.withValues(alpha: .76),
                          ),
                        ),
                      ),
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: Theme.of(context).primaryColor
                            .withValues(alpha: .06),
                        child: IconButton(
                          icon: Icon(
                            Icons.more_vert,
                            size: 18,
                            color: Theme.of(context).primaryColor,
                          ),
                          padding: const EdgeInsets.all(7.0),
                          onPressed: () => getIt<ThingsboardAppRouter>().navigateTo(
                            // translate-me-ignore-next-line
                            '${AlarmRoutes.alarms}${AlarmRoutes.alarmDetails}/${widget.alarm.id?.id}',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
