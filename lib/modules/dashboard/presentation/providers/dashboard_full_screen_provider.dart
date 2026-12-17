// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dashboard_full_screen_provider.g.dart';

/// A dashboard shown full screen: no app bar, no bottom bar, no system bars.
@Riverpod(keepAlive: true)
class DashboardFullScreen extends _$DashboardFullScreen {
  @override
  bool build() => false;

  void enter() {
    if (state) return;
    state = true;
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  void exit() {
    if (!state) return;
    state = false;
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
  }
}
