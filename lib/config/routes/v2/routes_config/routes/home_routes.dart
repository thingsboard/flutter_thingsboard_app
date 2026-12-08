// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/modules/home/presentation/view/home_page.dart';

/// Guard for a route that only works with a [T] as `extra`: opened by a bare
/// path (a link, a layout custom page, a widget action), it leads home.
GoRouterRedirect requireExtra<T extends Object>() =>
    (_, state) => state.extra is T ? null : HomeRoutes.home;

// Root and home routes
final homeRoutes = [
  GoRoute(path: HomeRoutes.home, builder: (context, state) => const HomePage()),
];
