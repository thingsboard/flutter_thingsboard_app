// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:thingsboard_app/modules/alarm/domain/pagination/alarm_types/alarm_types_query_ctrl.dart';
import 'package:thingsboard_app/modules/alarm/domain/usecases/alarm_types/fetch_alarm_types_usecase.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/alarm_types/bloc.dart';
import 'package:thingsboard_app/modules/alarm/presentation/bloc/filters/i_alarm_filters_service.dart';
import 'package:thingsboard_app/utils/services/pagination_repository.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class AlarmTypesBloc extends Bloc<AlarmTypesEvent, AlarmTypesState> {
  AlarmTypesBloc({
    required this.paginationRepository,
    required this.fetchAlarmTypesUseCase,
    required this.filtersService,
  }) : super(const AlarmTypesSelectionEmptyState()) {
    on(_onEvent);
  }

  final PaginationRepository<PageLink, EntitySubtype> paginationRepository;
  final FetchAlarmTypesUseCase fetchAlarmTypesUseCase;
  final IAlarmFiltersService filtersService;

  AlarmTypesQueryCtrl? get _queryCtrl {
    final ctrl = paginationRepository.pageKeyController;
    return ctrl is AlarmTypesQueryCtrl ? ctrl : null;
  }

  /// A search is narrowing the loaded types.
  bool get searching => (_queryCtrl?.value.pageKey.textSearch ?? '').isNotEmpty;

  /// The loaded types are a search result while a search is on, so they
  /// don't tell whether any type is left to add.
  bool _allowToAddMore(Set<String> types) {
    return searching ||
        types.length <
            (paginationRepository.pagingController.items?.length ?? 0);
  }

  Future<void> _onEvent(
    AlarmTypesEvent event,
    Emitter<AlarmTypesState> emit,
  ) async {
    switch (event) {
      case AlarmTypesSelectedEvent():
        final Set<String> types = filtersService.getSelectedFilter(
          Filters.type,
        );
        types.add(event.type);
        filtersService.setSelectedFilter(Filters.type, data: types);
        emit(
          AlarmTypeSelectedState(
            selectedTypes: types,
            allowToAddMore: _allowToAddMore(types),
          ),
        );

      case AlarmTypesRemoveSelectedEvent():
        final Set<String> types = filtersService.getSelectedFilter(
          Filters.type,
        );
        types.remove(event.type);
        filtersService.setSelectedFilter(Filters.type, data: types);

        if (types.isNotEmpty) {
          emit(
            AlarmTypeSelectedState(
              selectedTypes: types,
              allowToAddMore: _allowToAddMore(types),
            ),
          );
        } else {
          emit(const AlarmTypesSelectionEmptyState());
        }

      case AlarmTypesResetEvent():
        emit(const AlarmTypesSelectionEmptyState());

      case AlarmTypesRefreshEvent():
        paginationRepository.refresh();

      case AlarmTypesSearchEvent():
        _queryCtrl?.onSearchText(event.searchText);

      case AlarmTypesResetUnCommittedChanges():
        final Set<String> types = filtersService.getSelectedFilter(
          Filters.type,
        );

        if (types.isNotEmpty) {
          emit(
            AlarmTypeSelectedState(
              selectedTypes: types,
              allowToAddMore: _allowToAddMore(types),
            ),
          );
        } else {
          emit(const AlarmTypesSelectionEmptyState());
        }
    }
  }
}
