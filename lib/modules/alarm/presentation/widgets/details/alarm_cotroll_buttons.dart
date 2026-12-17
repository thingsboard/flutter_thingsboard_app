// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/alarm_details/bloc.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/details/alarm_status_button.dart';
import 'package:thingsboard_app/utils/ui/tb_alert_dialog.dart';

class AlarmControlButtons extends StatelessWidget {
  const AlarmControlButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AlarmDetailsBloc, AlarmDetailsState>(
      buildWhen: (_, state) => state is AlarmDetailsLoadedState,
      builder: (context, state) {
        if (state is AlarmDetailsLoadedState) {
          return Container(
            // The page leaves the system bar inset to these buttons.
            padding: EdgeInsets.fromLTRB(
              16,
              32,
              16,
              max(32, MediaQuery.paddingOf(context).bottom + 16),
            ),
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
                            // The page may rebuild these buttons in another
                            // place while the dialog is open.
                            final bloc = context.read<AlarmDetailsBloc>();
                            final response = await showDialog<bool>(
                              context: context,
                              builder: (context) {
                                return TbAlertDialog(
                                  title: Text(S.of(context).alarmClearTitle),
                                  content: Text(S.of(context).alarmClearText),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(false);
                                      },
                                      child: Text(
                                        S.of(context).no,
                                        style: TbTextStyles.labelLarge.copyWith(
                                          color: Colors.black.withValues(
                                            alpha: .87,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(true);
                                      },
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

                            if (response == true && !bloc.isClosed) {
                              bloc.add(ClearAlarmEvent(state.alarmInfo.id!));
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
                            // The page may rebuild these buttons in another
                            // place while the dialog is open.
                            final bloc = context.read<AlarmDetailsBloc>();
                            final response = await showDialog<bool>(
                              context: context,
                              builder: (context) {
                                return TbAlertDialog(
                                  title: Text(
                                    S.of(context).alarmAcknowledgeTitle,
                                  ),
                                  content: Text(
                                    S.of(context).alarmAcknowledgeText,
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(false);
                                      },
                                      child: Text(
                                        S.of(context).no,
                                        style: TbTextStyles.labelLarge.copyWith(
                                          color: Colors.black.withValues(
                                            alpha: .87,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(true);
                                      },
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

                            if (response == true && !bloc.isClosed) {
                              bloc.add(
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
