// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/alarm_details/bloc.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_action_confirm_dialog.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/details/alarm_status_button.dart';

class AlarmControlButtons extends StatelessWidget {
  const AlarmControlButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AlarmDetailsBloc, AlarmDetailsState>(
      buildWhen: (_, state) => state is AlarmDetailsLoadedState,
      builder: (context, state) {
        if (state is AlarmDetailsLoadedState) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color.fromRGBO(255, 255, 255, 0.00), Colors.white],
                stops: [0.0088, 0.083],
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: AlarmStatusButton(
                    text: S.of(context).clear,
                    onTap: state.clear
                        ? () async {
                            if (await confirmClearAlarm(context) &&
                                context.mounted) {
                              context.read<AlarmDetailsBloc>().add(
                                ClearAlarmEvent(state.alarmInfo.id!),
                              );
                            }
                          }
                        : null,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: AlarmStatusButton(
                    text: S.of(context).acknowledge,
                    onTap: state.acknowledge
                        ? () async {
                            if (await confirmAcknowledgeAlarm(context) &&
                                context.mounted) {
                              context.read<AlarmDetailsBloc>().add(
                                AcknowledgeAlarmEvent(state.alarmInfo.id!),
                              );
                            }
                          }
                        : null,
                  ),
                ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
