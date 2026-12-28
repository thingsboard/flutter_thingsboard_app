// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/utils/ui/content_direction.dart';

class AlarmDetailsContentWidget extends StatelessWidget {
  const AlarmDetailsContentWidget({
    required this.title,
    required this.details,
    this.detailsStyle,
    this.showDivider = true,
    super.key,
  });

  final String title;
  final String details;
  final TextStyle? detailsStyle;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Wraps instead of overflowing: the details take half the
            // screen, and some languages' labels are wider than the rest
            // on a 360dp phone (vi «Mức độ nghiêm trọng»).
            Flexible(
              child: Text(
                title,
                style: TbTextStyles.bodyLarge.copyWith(
                  color: Colors.black.withValues(alpha: .38),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: MediaQuery.of(context).size.width / 2,
              child: Text(
                details,
                textDirection: contentDirection(context, details),
                textAlign: layoutEnd(context),
                style:
                    detailsStyle ??
                    TbTextStyles.bodyLarge.copyWith(
                      color: Colors.black.withValues(alpha: .76),
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        Visibility(
          visible: showDivider,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Divider(
              color: Colors.black.withValues(alpha: .05),
              thickness: 1,
              height: 0,
            ),
          ),
        ),
      ],
    );
  }
}
