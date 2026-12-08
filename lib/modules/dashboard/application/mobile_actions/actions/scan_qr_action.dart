// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/config/routes/v2/router_2.dart';

import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/mobile_action.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/mobile_action_result.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/widget_mobile_action_result.dart';
import 'package:thingsboard_app/modules/dashboard/application/mobile_actions/widget_mobile_action_type.dart';

class ScanQrAction extends MobileAction {
  @override
  Future<WidgetMobileActionResult<MobileActionResult>> execute(
    List args,
    InAppWebViewController controller,
  ) {
    return _scanQrCode();
  }

  @override
  WidgetMobileActionType get type => WidgetMobileActionType.scanQrCode;
  Future<WidgetMobileActionResult> _scanQrCode() async {
    try {
      final Barcode? barcode = await globalNavigatorKey.currentContext!.push(
        UiUtilsRoutes.qrCodeScan,
      );
      if (barcode != null && barcode.rawValue != null) {
        return WidgetMobileActionResult.successResult(
          MobileActionResult.qrCode(
            barcode.rawValue!,
            barcode.format.toString(),
          ),
        );
      } else {
        return WidgetMobileActionResult.emptyResult();
      }
    } catch (e) {
      return handleError(e);
    }
  }
}
