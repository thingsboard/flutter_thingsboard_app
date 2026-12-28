// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';

/// A list card's [title] with its [date] at the end of the line, or under the
/// title when the text is scaled up more than [maxSideBySideScale], where the
/// date would leave the title only a letter or two.
class TitleDateRow extends StatelessWidget {
  const TitleDateRow({
    super.key,
    required this.title,
    required this.date,
    this.spacing = 8,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  static const maxSideBySideScale = 1.5;

  /// Whether the text is scaled up more than [maxSideBySideScale], measured
  /// at body text size: Android scales large sizes much less.
  static bool stacks(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(14) / 14 > maxSideBySideScale;

  final Widget title;
  final Widget date;
  final double spacing;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    if (stacks(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [title, date],
      );
    }
    return Row(
      crossAxisAlignment: crossAxisAlignment,
      spacing: spacing,
      children: [
        Expanded(child: title),
        date,
      ],
    );
  }
}
