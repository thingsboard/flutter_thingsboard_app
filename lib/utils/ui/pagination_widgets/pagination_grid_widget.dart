// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PaginationGridWidget<T, B> extends StatelessWidget {
  const PaginationGridWidget({
    required this.pagingController,
    required this.builderDelegate,
    this.heading,
    this.gridDelegate,
    this.gridChildAspectRatio,
    super.key,
  });

  final Widget? heading;
  final PagingController<T, B> pagingController;
  final PagedChildBuilderDelegate<B> builderDelegate;
  final SliverGridDelegate? gridDelegate;
  final double? gridChildAspectRatio;

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) => CustomScrollView(
        slivers: [
          SliverVisibility(
            visible: heading != null,
            sliver: SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              sliver: SliverToBoxAdapter(child: heading),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: PagingListener(
              controller: pagingController,
              builder: (context, state, fetchNextPage) => PagedSliverGrid<T, B>(
                state: state,
                fetchNextPage: fetchNextPage,
                builderDelegate: builderDelegate,
                gridDelegate:
                    gridDelegate ??
                    SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: gridChildAspectRatio ?? 156 / 150,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      crossAxisCount: gridColumnCount(context, orientation),
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Grid columns for entity cards: 2 or 4 in portrait, 4 or 5 in landscape
/// (phone or tablet), fewer when large text needs wider cards.
int gridColumnCount(BuildContext context, Orientation orientation) {
  // The equivalent of the "smallestWidth" qualifier on Android; 600 is
  // a common breakpoint for a typical 7-inch tablet.
  final isMobile = MediaQuery.sizeOf(context).shortestSide < 600;
  final count = Orientation.portrait == orientation
      ? (isMobile ? 2 : 4)
      : (isMobile ? 4 : 5);
  // The scale is measured at body text size: Android scales large sizes much
  // less.
  final minCardWidth = 100 * MediaQuery.textScalerOf(context).scale(14) / 14;
  final fit = (MediaQuery.sizeOf(context).width / minCardWidth).floor();
  return fit.clamp(1, count);
}
