// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thingsboard_app/constants/assets_path.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/domain/starred_dashboards.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/ui/content_direction.dart';
import 'package:thingsboard_app/utils/utils.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class DashboardGridCard extends StatefulWidget {
  const DashboardGridCard({
    super.key,
    required this.dashboard,
    this.starred,
    this.onStarToggled,
  });
  final DashboardInfo dashboard;

  /// Shows a star on the tile while the list is available.
  final StarredDashboards? starred;
  final VoidCallback? onStarToggled;

  @override
  State<StatefulWidget> createState() => _DashboardGridCardState();
}

class _DashboardGridCardState extends State<DashboardGridCard> {
  _DashboardGridCardState() : super();
  bool _toggling = false;

  @override
  void didUpdateWidget(DashboardGridCard oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  Future<void> _toggleStar(StarredDashboards starred, String id) async {
    setState(() => _toggling = true);
    try {
      await starred.toggle(id);
      widget.onStarToggled?.call();
    } catch (_) {
      // The client already showed the error.
    } finally {
      if (mounted) {
        setState(() => _toggling = false);
      }
    }
  }

  Widget _starButton(StarredDashboards starred) {
    final id = widget.dashboard.id!.id;
    return ListenableBuilder(
      listenable: starred,
      builder: (context, _) {
        if (!starred.available) {
          return const SizedBox.shrink();
        }
        final isStarred = starred.isStarred(id);
        return IconButton(
          tooltip: isStarred
              ? S.of(context).removeFromStarred
              : S.of(context).addToStarred,
          onPressed: _toggling ? null : () => _toggleStar(starred, id),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white.withValues(alpha: .85),
          ),
          icon: Icon(
            isStarred ? Icons.star : Icons.star_border,
            color: isStarred
                ? const Color(0xFFFAA405)
                : Colors.black.withValues(alpha: .54),
          ),
        );
      },
    );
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

    return ClipRRect(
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
                if (widget.starred case final starred?)
                  PositionedDirectional(
                    top: 4,
                    end: 4,
                    child: _starButton(starred),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          SizedBox(
            height: 44,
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
                  maxLines: 1,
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
    );
  }
}
