// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/alarm_types/bloc.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_app/widgets/tb_progress_indicator.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class TypesListWidget extends StatefulWidget {
  const TypesListWidget({required this.onChanged, super.key});

  final VoidCallback onChanged;

  @override
  State<TypesListWidget> createState() => _TypesListWidgetState();
}

class _TypesListWidgetState extends State<TypesListWidget> {
  final _bloc = getIt<AlarmTypesBloc>();

  @override
  void initState() {
    super.initState();
    // The search of the last opening is cleared here, not on close: closing
    // can come after the alarms page has closed the bloc.
    if (_bloc.searching) {
      _bloc.add(const AlarmTypesSearchEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    final onChanged = widget.onChanged;
    final customTranslationService = getIt<ICustomTranslationService>();
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
        minHeight: MediaQuery.of(context).size.height * 0.3,
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 16, top: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    S.of(context).alarmTypes,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    alignment: AlignmentDirectional.centerEnd,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black.withValues(alpha: 0.12)),
                borderRadius: BorderRadius.circular(4),
              ),
              margin: const EdgeInsets.only(left: 12, right: 12, bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        hintStyle: TextStyle(
                          color: Colors.black.withValues(alpha: 0.38),
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                        hintText: S.of(context).search,
                        contentPadding: const EdgeInsets.fromLTRB(
                          16,
                          12,
                          16,
                          12,
                        ),
                        isDense: true,
                      ),
                      onChanged: (text) =>
                          _bloc.add(AlarmTypesSearchEvent(searchText: text)),
                    ),
                  ),
                  Icon(
                    Icons.search,
                    color: Colors.black.withValues(alpha: 0.54),
                  ),
                  const SizedBox(width: 16),
                ],
              ),
            ),
            Flexible(
              child: PagingListener(
                controller: getIt<AlarmTypesBloc>()
                    .paginationRepository
                    .pagingController,
                builder: (context, state, fetchNextPage) =>
                    PagedListView<PageLink, EntitySubtype>.separated(
                      state: state,
                      fetchNextPage: fetchNextPage,
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      builderDelegate: PagedChildBuilderDelegate(
                        itemBuilder: (context, item, index) {
                          final type = item.type ?? '';
                          return BlocBuilder<AlarmTypesBloc, AlarmTypesState>(
                            bloc: getIt<AlarmTypesBloc>(),
                            builder: (context, state) {
                              final picked =
                                  state is AlarmTypeSelectedState &&
                                  state.selectedTypes.contains(type);
                              return GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                // The sheet stays open to pick more types.
                                onTap: () {
                                  getIt<AlarmTypesBloc>().add(
                                    picked
                                        ? AlarmTypesRemoveSelectedEvent(
                                            type: type,
                                          )
                                        : AlarmTypesSelectedEvent(type: type),
                                  );
                                  onChanged();
                                },
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        customTranslationService.translate(
                                          item.type,
                                        ),
                                        style: const TextStyle(
                                          fontSize: 16,
                                          height: 1.5,
                                        ),
                                      ),
                                    ),
                                    if (picked)
                                      Padding(
                                        padding:
                                            const EdgeInsetsDirectional.only(
                                              start: 8,
                                            ),
                                        child: Icon(
                                          Icons.check,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        firstPageProgressIndicatorBuilder: (_) {
                          return Container(
                            height: 200,
                            color: const Color(0x99FFFFFF),
                            child: const Center(
                              child: TbProgressIndicator(size: 50.0),
                            ),
                          );
                        },
                      ),
                      separatorBuilder: (_, _) =>
                          const Divider(thickness: 1, height: 32),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
