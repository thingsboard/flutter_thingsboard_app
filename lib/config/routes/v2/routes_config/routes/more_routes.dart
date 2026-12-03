// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/modules/more/presentation/view/more_page.dart';

// More routes
final List<GoRoute> moreRoutes = [
  GoRoute(
    path: MoreRoutes.more,
    builder: (context, state) {
      return const MorePage();
    },
  ),
];
