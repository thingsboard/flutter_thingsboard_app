// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:math';

import 'package:flutter/material.dart';

/// The widest a form gets, so it keeps a phone's width on a tablet or an
/// open foldable.
const formMaxWidth = 560.0;

/// [padding] widened on both sides so the content between is at most
/// [maxContentWidth] of [width]; [padding] itself when that is null.
EdgeInsets capContentWidth(
  EdgeInsets padding,
  double width, {
  double? maxContentWidth,
}) {
  if (maxContentWidth == null || !width.isFinite) return padding;
  final extra = max(0.0, (width - padding.horizontal - maxContentWidth) / 2);
  return padding + EdgeInsets.symmetric(horizontal: extra);
}

/// A page at least as large as the screen, so a [Spacer] or [Expanded] in
/// [child] pushes content to the bottom; on a short screen it scrolls.
/// With [maxContentWidth] the content is centred and at most that wide, and
/// the whole width still scrolls.
class FillScrollView extends StatelessWidget {
  const FillScrollView({
    super.key,
    this.padding = EdgeInsets.zero,
    this.maxContentWidth,
    required this.child,
  });

  final EdgeInsets padding;
  final double? maxContentWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = capContentWidth(
          this.padding,
          constraints.maxWidth,
          maxContentWidth: maxContentWidth,
        );
        return SingleChildScrollView(
          padding: padding,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: (constraints.maxWidth - padding.horizontal).clamp(
                0,
                double.infinity,
              ),
              minHeight: (constraints.maxHeight - padding.vertical).clamp(
                0,
                double.infinity,
              ),
            ),
            child: IntrinsicHeight(child: child),
          ),
        );
      },
    );
  }
}
