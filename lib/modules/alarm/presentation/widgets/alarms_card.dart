// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/alarm/domain/usecases/details/acknowledge_alarm_usecase.dart';
import 'package:thingsboard_app/modules/alarm/domain/usecases/details/clear_alarm_usecase.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_action_confirm_dialog.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_dashboard.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarms_base.dart';
import 'package:thingsboard_app/thingsboard_client_extensions.dart';
import 'package:thingsboard_app/utils/services/communication/events/alarm_status_updated_event.dart';
import 'package:thingsboard_app/utils/services/communication/i_communication_service.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_app/utils/translation_utils.dart';
import 'package:thingsboard_app/utils/ui/content_direction.dart';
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
  bool _updating = false;

  Future<void> _changeStatus(
    AlarmId id,
    Future<bool> Function(BuildContext) confirm,
    Future<AlarmInfo> Function(AlarmId) change,
  ) async {
    if (!mounted || !await confirm(context)) {
      return;
    }
    // A list reload while the dialog was open may have replaced this card;
    // the change still goes to the alarm the sheet was opened for.
    if (mounted) {
      setState(() => _updating = true);
    }
    try {
      await change(id);
      getIt<ICommunicationService>().fire(const AlarmStatusUpdatedEvent());
    } catch (_) {
      // The client already showed the error.
    } finally {
      if (mounted) {
        setState(() => _updating = false);
      }
    }
  }

  void _openDetails() => getIt<ThingsboardAppRouter>().navigateTo(
    // translate-me-ignore-next-line
    '${AlarmRoutes.alarms}${AlarmRoutes.alarmDetails}/${widget.alarm.id?.id}',
  );

  /// Details, Clear, Acknowledge and the alarm's dashboard, as on the details
  /// page; an action the alarm's status rules out is shown disabled.
  Future<void> _showActions() async {
    final alarm = widget.alarm;
    final dashboardId = alarm.detailsDashboardId;
    final action = await showModalBottomSheet<VoidCallback>(
      context: context,
      showDragHandle: true,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        Widget tile(IconData icon, String label, VoidCallback? onTap) =>
            ListTile(
              leading: Icon(icon),
              title: Text(label),
              enabled: onTap != null,
              onTap: () => Navigator.of(context).pop(onTap),
            );
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              tile(Icons.info_outline, S.of(context).details, _openDetails),
              tile(
                Icons.clear,
                S.of(context).clear,
                alarm.status.canClear
                    ? () => _changeStatus(
                        alarm.id!,
                        confirmClearAlarm,
                        getIt<ClearAlarmUseCase>().call,
                      )
                    : null,
              ),
              tile(
                Icons.done,
                S.of(context).acknowledge,
                alarm.status.canAcknowledge
                    ? () => _changeStatus(
                        alarm.id!,
                        confirmAcknowledgeAlarm,
                        getIt<AcknowledgeAlarmUseCase>().call,
                      )
                    : null,
              ),
              if (dashboardId != null)
                tile(
                  Icons.dashboard_outlined,
                  S.of(context).viewDashboard,
                  () => openAlarmDashboard(alarm, dashboardId),
                ),
            ],
          ),
        );
      },
    );
    action?.call();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _openDetails,
      child: Container(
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
                    child: Row(
                      children: [
                        Flexible(
                          fit: FlexFit.tight,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Flexible(
                                    fit: FlexFit.tight,
                                    child: Text(
                                      customTranslationService.translate(
                                        widget.alarm.type,
                                      ),
                                      textDirection: contentDirection(
                                        context,
                                        widget.alarm.type,
                                      ),
                                      textAlign: layoutStart(context),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TbTextStyles.labelLarge,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    entityDateFormat.format(
                                      DateTime.fromMillisecondsSinceEpoch(
                                        widget.alarm.createdTime!,
                                      ),
                                    ),
                                    style: TbTextStyles.bodyMedium.copyWith(
                                      color: Colors.black.withValues(
                                        alpha: .54,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Flexible(
                                    fit: FlexFit.tight,
                                    child: Text(
                                      customTranslationService.translate(
                                        widget.alarm.originatorName,
                                      ),
                                      style: TbTextStyles.bodyMedium.copyWith(
                                        color: Colors.black.withValues(
                                          alpha: .54,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    widget.alarm.severity
                                        .getTranslatedAlarmSeverity(context),
                                    style: TbTextStyles.labelMedium.copyWith(
                                      color: widget.alarm.severity.toColor(),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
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
                            widget.alarm.status.getTranslatedAlarmStatus(
                              context,
                            ),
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
                            tooltip: S.of(context).more,
                            onPressed: _updating ? null : _showActions,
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
      ),
    );
  }
}
