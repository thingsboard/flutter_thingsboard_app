// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/providers/dashboard_full_screen_provider.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_full_screen.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/services/wl_provider.dart';
import 'package:thingsboard_app/widgets/tb_app_bar.dart';

class DashboardsAppbar extends ConsumerWidget {
  const DashboardsAppbar({
    required this.body,
    this.dashboardState = false,
    super.key,
    this.leading,
    this.title,
    this.fullScreenButton = false,
    this.actions = const [],
    this.searchBar,
  });

  final Widget? leading;

  /// The page title; without one the header shows the logo, as on Home.
  final String? title;
  final Widget body;
  final bool dashboardState;

  /// The body is a dashboard that can go full screen, which hides this bar.
  final bool fullScreenButton;

  /// Shown before the built-in actions.
  final List<Widget> actions;

  /// Replaces the bar while the page searches.
  final PreferredSizeWidget? searchBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wlState = ref.watch(wlProvider);
    final fullScreen =
        fullScreenButton && ref.watch(dashboardFullScreenProvider);
    return Scaffold(
      appBar: fullScreen
          ? null
          : searchBar ??
                TbAppBar(
                  leading: leading,
                  elevation: dashboardState ? 0 : 8,
                  title: switch (title) {
                    final title? => Text(title),
                    null => Center(
                      child: SizedBox(
                        height: kToolbarHeight - 8,
                        child: wlState.logo,
                      ),
                    ),
                  },
                  actions: [
                    ...actions,
                    if (fullScreenButton) const DashboardFullScreenButton(),
                    if (getIt<ITbClientService>().client.isSystemAdmin())
                      IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          getIt<ThingsboardAppRouter>()
                          // translate-me-ignore-next-line
                          .navigateTo('${TenantRoutes.tenants}?search=true');
                        },
                      ),
                    if (leading != null && title == null && !fullScreenButton)
                      const SizedBox(width: 56),
                  ],
                ),
      body: body,
    );
  }
}
