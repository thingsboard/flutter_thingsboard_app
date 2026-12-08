// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';

/// Back to the login page: the one under the current page, or a new one when
/// the page was opened on its own (an app link).
void backToLogin(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(LoginRoutes.login);
  }
}
