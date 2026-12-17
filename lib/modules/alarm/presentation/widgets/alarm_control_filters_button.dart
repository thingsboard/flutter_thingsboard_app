// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/generated/l10n.dart';

class AlarmControlFiltersButton extends StatelessWidget {
  const AlarmControlFiltersButton({
    required this.onResetTap,
    required this.onCancelTap,
    required this.onUpdateTap,
    super.key,
  });

  final VoidCallback? onResetTap;
  final VoidCallback onCancelTap;
  final VoidCallback? onUpdateTap;

  static const _padding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
  static const _labelStyle = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
  );

  @override
  Widget build(BuildContext context) {
    final reset = TextButton(
      onPressed: onResetTap,
      style: ButtonStyle(padding: WidgetStateProperty.all(_padding)),
      child: Text(S.of(context).reset, style: _labelStyle),
    );
    final cancel = TextButton(
      onPressed: onCancelTap,
      style: ButtonStyle(padding: WidgetStateProperty.all(_padding)),
      child: Text(S.of(context).cancel, style: _labelStyle),
    );
    final update = FilledButton(
      onPressed: onUpdateTap,
      style: ButtonStyle(
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        padding: WidgetStateProperty.all(_padding),
      ),
      child: Text(S.of(context).update, style: _labelStyle),
    );
    // Reset on the left, Cancel and Update on the right while they fit in one
    // row; otherwise they stack, Update on top (large text, long labels).
    return OverflowBar(
      alignment: MainAxisAlignment.spaceBetween,
      overflowAlignment: OverflowBarAlignment.center,
      overflowDirection: VerticalDirection.up,
      overflowSpacing: 4,
      children: [
        reset,
        OverflowBar(
          spacing: 8,
          overflowAlignment: OverflowBarAlignment.center,
          overflowDirection: VerticalDirection.up,
          overflowSpacing: 4,
          children: [cancel, update],
        ),
      ],
    );
  }
}
