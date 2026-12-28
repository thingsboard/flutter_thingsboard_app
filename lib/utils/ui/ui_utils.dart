// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

abstract class UiUtils {
  static Future<T?> showModalBottomSheet<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    Color barrierColor = Colors.black54,
    Widget? topControl,
    bool useRootNavigator = false,
  }) {
    return showBarModalBottomSheet(
      elevation: 0,

      backgroundColor: Colors.white,
      context: context,
      builder: builder,
      barrierColor: barrierColor,
      topControl: topControl,
      useRootNavigator: useRootNavigator,
    );
  }

  static Color colorFromString(String str) {
    return HSLColor.fromAHSL(
      1,
      str.hashCode % 360,
      40 / 100,
      60 / 100,
    ).toColor();
  }
}
