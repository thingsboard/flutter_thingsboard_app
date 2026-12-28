// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:thingsboard_app/core/auth/login/provider/login_provider.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/activity/alarm_activity_pagination_repository.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/alarm_query_keys.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/activity/alarm_activity_bloc.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/activity/alarm_activity_events.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/activity/alarm_activity_states.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/activity/activity_builder_widget.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/activity/alarm_comment_textfield.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/activity/alarm_edit_comment_textfield.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/alarm_filter_widget.dart';
import 'package:thingsboard_app/modules/alarm/presentation/widgets/assignee/user_info_avatar_widget.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/first_page_progress_builder.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/new_page_progress_builder.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/pagination_list_widget.dart';
import 'package:thingsboard_app/utils/ui/ui_utils.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class AlarmActivityWidget extends HookConsumerWidget {
  const AlarmActivityWidget(this.alarmId, {super.key});
  final AlarmId alarmId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return BlocProvider<AlarmActivityBloc>(
      create: (_) => AlarmActivityBloc.create(
        id: alarmId,
        user: ref.read(loginProvider).mobileLoginInfo!.user!,
      )..add(const AlarmActivityFetchEvent()),
      child: AlarmFilterWidget(
        filterTitle: S.of(context).activity,
        action: GestureDetector(
          behavior: HitTestBehavior.opaque,
          child: Icon(
            Icons.refresh_rounded,
            color: Colors.black.withValues(alpha: .54),
          ),
          onTap: () {
            getIt<AlarmActivityPaginationRepository>().pagingController
                .refresh();
          },
        ),
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<AlarmActivityBloc, AlarmActivityState>(
              buildWhen: (_, state) => state is AlarmActivityLoadedState,
              builder: (_, state) {
                if (state is AlarmActivityLoadedState &&
                    state.hasSomeActivity) {
                  return AlarmActivityListBox(
                    child:
                        PaginationListWidget<
                          AlarmCommentsQuery,
                          AlarmCommentInfo
                        >(
                          pagingController:
                              getIt<AlarmActivityPaginationRepository>()
                                  .pagingController,
                          builderDelegate: PagedChildBuilderDelegate(
                            itemBuilder: (_, activity, _) {
                              return ActivityBuilderWidget(
                                activity,
                                userId: ref
                                    .watch(loginProvider)
                                    .mobileLoginInfo!
                                    .user!
                                    .id!,
                              );
                            },
                            firstPageProgressIndicatorBuilder: (_) =>
                                const FirstPageProgressBuilder(),
                            newPageProgressIndicatorBuilder: (_) =>
                                const NewPageProgressBuilder(),
                            noItemsFoundIndicatorBuilder: (_) =>
                                const SizedBox.shrink(),
                          ),
                        ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Row(
                children: [
                  BlocBuilder<AlarmActivityBloc, AlarmActivityState>(
                    builder: (context, state) {
                      if (state is AlarmActivityLoadedState) {
                        return UserInfoAvatarWidget(
                          shortName: state.shortName,
                          color: UiUtils.colorFromString(state.displayName),
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: BlocBuilder<AlarmActivityBloc, AlarmActivityState>(
                      builder: (context, state) {
                        if (state is AlarmCommentEditState) {
                          return AlarmEditCommentTextField(
                            state.commentId,
                            alarmId: state.alarmId,
                            commentToEdit: state.commentToEdit,
                          );
                        }

                        return AlarmCommentTextField(alarmId);
                      },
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

/// The box of the comments list: 192 high, but at most a third of the screen
/// height.
class AlarmActivityListBox extends StatelessWidget {
  const AlarmActivityListBox({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // The list scrolls inside the page; a short landscape viewport needs
    // room outside it to scroll the page to the comment field.
    return Container(
      height: min(192, MediaQuery.sizeOf(context).height / 3),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: .03),
        border: Border(
          top: BorderSide(color: Colors.black.withValues(alpha: .12)),
          bottom: BorderSide(color: Colors.black.withValues(alpha: .12)),
        ),
      ),
      // The page keeps the bottom inset for its buttons; the list sits mid-page.
      child: MediaQuery.removePadding(
        context: context,
        removeBottom: true,
        child: child,
      ),
    );
  }
}
