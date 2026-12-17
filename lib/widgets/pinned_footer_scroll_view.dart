// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/widgets/fill_scroll_view.dart';

/// Scrolls [child] above [footer], which stays pinned below the scroll while
/// the keyboard is closed. While the keyboard is open, [footer] scrolls after
/// [child] instead, so the focused field gets all the room the keyboard
/// leaves, unless the view is still at least [minPinnedHeightWithKeyboard]
/// tall. Without a [footer] it is a plain scroll view. With
/// [maxContentWidth] the content and the footer are centred and at most that
/// wide, and the whole width still scrolls.
class PinnedFooterScrollView extends StatelessWidget {
  const PinnedFooterScrollView({
    super.key,
    required this.child,
    this.footer,
    this.padding = EdgeInsets.zero,
    this.pinnedFooterPadding = EdgeInsets.zero,
    this.maxContentWidth,
    this.minPinnedHeight = 0,
    this.minPinnedHeightWithKeyboard = double.infinity,
  });

  final Widget child;
  final Widget? footer;

  /// Padding of the scrolling content, the footer included while it scrolls.
  final EdgeInsets padding;

  /// Padding around [footer] while it is pinned.
  final EdgeInsets pinnedFooterPadding;

  final double? maxContentWidth;

  /// When the view is less tall than this, [footer] scrolls after [child]
  /// even while the keyboard is closed.
  final double minPinnedHeight;

  /// While the keyboard is open, [footer] stays pinned only when the view is
  /// at least this tall. By default it always scrolls after [child] then.
  final double minPinnedHeightWithKeyboard;

  @override
  Widget build(BuildContext context) {
    // Rebuilt by the layout change the keyboard causes; the inset is read from
    // the view because a Scaffold body's MediaQuery has it removed.
    return LayoutBuilder(
      builder: (context, constraints) {
        final footer = this.footer;
        final padding = capContentWidth(
          this.padding,
          constraints.maxWidth,
          maxContentWidth: maxContentWidth,
        );
        final pinnedFooterPadding = capContentWidth(
          this.pinnedFooterPadding,
          constraints.maxWidth,
          maxContentWidth: maxContentWidth,
        );
        final keyboardOpen = View.of(context).viewInsets.bottom > 0;
        final pinned =
            constraints.maxHeight >=
            (keyboardOpen ? minPinnedHeightWithKeyboard : minPinnedHeight);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    child,
                    if (footer != null && !pinned) ...[
                      const SizedBox(height: 16),
                      footer,
                    ],
                  ],
                ),
              ),
            ),
            if (footer != null && pinned)
              Padding(padding: pinnedFooterPadding, child: footer),
          ],
        );
      },
    );
  }
}
