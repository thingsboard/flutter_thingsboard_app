// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/core/entity/entity_grid_card.dart';
import 'package:thingsboard_app/utils/ui/pagination_widgets/pagination_grid_widget.dart';

mixin EntitiesGridStateBase on ConsumerStatefulWidget {
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EntitiesGridState();
}

class _EntitiesGridState<T, P> extends BaseEntitiesState<T, P> {
  _EntitiesGridState() : super();

  @override
  Widget pagedViewBuilder(BuildContext context) {
    final heading = widget.buildHeading(context);
    final gridChildAspectRatio = widget.gridChildAspectRatio() ?? 156 / 150;
    // Clear the display cutout at the sides in landscape and the home
    // indicator or navigation bar after the last item.
    final insets = MediaQuery.paddingOf(context).copyWith(top: 0);

    final slivers = <Widget>[];
    if (heading != null) {
      slivers.add(
        SliverPadding(
          padding:
              const EdgeInsets.fromLTRB(16, 16, 16, 0) +
              insets.copyWith(bottom: 0),
          sliver: SliverToBoxAdapter(child: heading),
        ),
      );
    }

    return CustomScrollView(
      slivers: [
        ...slivers,
        SliverPadding(
          padding: const EdgeInsets.all(16) + insets,
          sliver: PagingListener(
            controller: pagingController,
            builder: (context, state, fetchNextPage) => PagedSliverGrid(
              showNewPageProgressIndicatorAsGridChild: false,
              showNewPageErrorIndicatorAsGridChild: false,
              showNoMoreItemsIndicatorAsGridChild: false,
              state: state,
              fetchNextPage: fetchNextPage,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: gridChildAspectRatio,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                crossAxisCount: gridColumnCount(
                  context,
                  MediaQuery.orientationOf(context),
                ),
              ),
              builderDelegate: PagedChildBuilderDelegate<T>(
                itemBuilder: (context, item, index) => EntityGridCard<T>(
                  item,
                  key: widget.getKey(item),
                  entityCardWidgetBuilder: widget.buildEntityGridCard,
                  onEntityTap: (i) => widget.onEntityTap(i, ref),
                  settings: widget.entityGridCardSettings(item),
                ),
                firstPageErrorIndicatorBuilder: firstPageErrorIndicatorBuilder,
                newPageErrorIndicatorBuilder: newPageErrorIndicatorBuilder,
                firstPageProgressIndicatorBuilder:
                    firstPageProgressIndicatorBuilder,
                newPageProgressIndicatorBuilder:
                    newPageProgressIndicatorBuilder,
                noItemsFoundIndicatorBuilder: noItemsFoundIndicatorBuilder,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
