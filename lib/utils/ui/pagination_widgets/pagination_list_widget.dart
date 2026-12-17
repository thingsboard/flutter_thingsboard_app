// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PaginationListWidget<T, B> extends StatelessWidget {
  const PaginationListWidget({
    required this.pagingController,
    required this.builderDelegate,
    this.separatorWidgetBuilder,
    this.heading,
    super.key,
  });

  final Widget? heading;
  final PagingController<T, B> pagingController;
  final PagedChildBuilderDelegate<B> builderDelegate;
  final IndexedWidgetBuilder? separatorWidgetBuilder;

  @override
  Widget build(BuildContext context) {
    // Clear the display cutout at the sides in landscape and the home
    // indicator or navigation bar after the last item.
    final insets = MediaQuery.paddingOf(context).copyWith(top: 0);
    return CustomScrollView(
      slivers: [
        SliverVisibility(
          visible: heading != null,
          sliver: SliverPadding(
            padding:
                const EdgeInsets.fromLTRB(16, 16, 16, 0) +
                insets.copyWith(bottom: 0),
            sliver: SliverToBoxAdapter(child: heading),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16) + insets,
          sliver: PagingListener(
            controller: pagingController,
            builder: (context, state, fetchNextPage) =>
                PagedSliverList<T, B>.separated(
                  state: state,
                  fetchNextPage: fetchNextPage,
                  builderDelegate: builderDelegate,
                  separatorBuilder:
                      separatorWidgetBuilder ??
                      (_, _) => const SizedBox(height: 16),
                ),
          ),
        ),
      ],
    );
  }
}
