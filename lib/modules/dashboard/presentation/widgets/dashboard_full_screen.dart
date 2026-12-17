// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/providers/dashboard_full_screen_provider.dart';

class DashboardFullScreenButton extends ConsumerWidget {
  const DashboardFullScreenButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      tooltip: S.of(context).fullScreen,
      icon: const Icon(Icons.fullscreen),
      onPressed: () => ref.read(dashboardFullScreenProvider.notifier).enter(),
    );
  }
}

/// Hosts a dashboard page body. Draws the exit button while full screen and
/// leaves full screen when the page goes away. [active] is false while the
/// page shows no dashboard.
class DashboardFullScreenArea extends ConsumerStatefulWidget {
  const DashboardFullScreenArea({
    required this.child,
    this.active = true,
    super.key,
  });

  final Widget child;
  final bool active;

  @override
  ConsumerState<DashboardFullScreenArea> createState() =>
      _DashboardFullScreenAreaState();
}

class _DashboardFullScreenAreaState
    extends ConsumerState<DashboardFullScreenArea> {
  late final DashboardFullScreen _fullScreen;

  @override
  void initState() {
    super.initState();
    _fullScreen = ref.read(dashboardFullScreenProvider.notifier);
  }

  @override
  void didUpdateWidget(DashboardFullScreenArea oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active && !widget.active) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _fullScreen.exit());
    }
  }

  @override
  void dispose() {
    // Providers can't change while the tree is being finalized.
    WidgetsBinding.instance.addPostFrameCallback((_) => _fullScreen.exit());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fullScreen = ref.watch(dashboardFullScreenProvider);
    return Stack(
      children: [
        Positioned.fill(child: widget.child),
        if (fullScreen && widget.active)
          PositionedDirectional(
            end: 16,
            bottom: 16,
            child: SafeArea(
              child: _ExitFullScreenButton(onPressed: _fullScreen.exit),
            ),
          ),
      ],
    );
  }
}

class _ExitFullScreenButton extends StatefulWidget {
  const _ExitFullScreenButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<_ExitFullScreenButton> createState() => _ExitFullScreenButtonState();
}

class _ExitFullScreenButtonState extends State<_ExitFullScreenButton> {
  late final Timer _fade;
  bool _faded = false;

  @override
  void initState() {
    super.initState();
    _fade = Timer(
      const Duration(seconds: 3),
      () => setState(() => _faded = true),
    );
  }

  @override
  void dispose() {
    _fade.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _faded ? 0.35 : 1,
      duration: const Duration(milliseconds: 300),
      child: FloatingActionButton.small(
        heroTag: null,
        tooltip: S.of(context).exitFullScreen,
        backgroundColor: Colors.black.withValues(alpha: .6),
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        onPressed: widget.onPressed,
        child: const Icon(Icons.fullscreen_exit),
      ),
    );
  }
}
