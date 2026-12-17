// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:math';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thingsboard_app/constants/assets_path.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/ui/content_direction.dart';
import 'package:thingsboard_app/utils/utils.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class DashboardGridCard extends StatefulWidget {
  const DashboardGridCard({super.key, required this.dashboard});
  final DashboardInfo dashboard;

  @override
  State<StatefulWidget> createState() => _DashboardGridCardState();
}

class _DashboardGridCardState extends State<DashboardGridCard> {
  _DashboardGridCardState() : super();

  @override
  void didUpdateWidget(DashboardGridCard oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = widget.dashboard.image != null;
    Widget image;
    if (hasImage) {
      image = Utils.imageFromTbImage(
        context,
        getIt<ITbClientService>().client,
        widget.dashboard.image,
      );
    } else {
      image = SvgPicture.asset(
        ThingsboardImage.dashboardPlaceholder,
        colorFilter: ColorFilter.mode(
          Theme.of(context).primaryColor,
          BlendMode.overlay,
        ),
        semanticsLabel: 'Dashboard',
      );
    }

    final lineHeight = MediaQuery.textScalerOf(context).scale(14) * 20 / 14;
    final titleLines = lineHeight > 28 ? 2 : 1;

    return LayoutBuilder(
      builder: (context, constraints) => ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  SizedBox.expand(
                    child: FittedBox(
                      clipBehavior: Clip.hardEdge,
                      fit: BoxFit.cover,
                      child: image,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            SizedBox(
              height: min(
                max(44, titleLines * lineHeight + 8),
                constraints.maxHeight * 0.6,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Center(
                  child: AutoSizeText(
                    getIt<ICustomTranslationService>().translate(
                      widget.dashboard.title,
                    ),
                    textDirection: contentDirection(
                      context,
                      widget.dashboard.title,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: titleLines,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      height: 20 / 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
