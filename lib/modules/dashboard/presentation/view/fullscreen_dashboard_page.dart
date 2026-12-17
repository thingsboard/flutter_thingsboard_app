// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/auth/login/provider/login_provider.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/di/dashboards_di.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/providers/dashboard_full_screen_provider.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/view/dashboard_permission_error_view.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_back_handler.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_full_screen.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_widget.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_app/utils/services/endpoint/i_endpoint_service.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/widgets/tb_app_bar.dart';

class FullscreenDashboardPage extends ConsumerStatefulWidget {
  const FullscreenDashboardPage(
    this.fullscreenDashboardId, {
    super.key,
    this._dashboardTitle,
  });
  final String fullscreenDashboardId;
  final String? _dashboardTitle;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _FullscreenDashboardPageState();
}

class _FullscreenDashboardPageState
    extends ConsumerState<FullscreenDashboardPage> {
  late ValueNotifier<String> dashboardTitleValue;
  final showBackValue = ValueNotifier<bool>(false);
  late final String diKey;
  DashboardController? _dashboardController;

  @override
  Widget build(BuildContext context) {
    final havePermission = ref.watch(
      loginProvider.select((s) => s.canReadDashboards),
    );
    if (!havePermission) {
      return const DashboardPermissionErrorView(fullScreen: true);
    }

    final fullScreen = ref.watch(dashboardFullScreenProvider);
    return Scaffold(
      appBar: fullScreen
          ? null
          : PreferredSize(
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: ValueListenableBuilder<bool>(
                valueListenable: showBackValue,
                builder: (context, canGoBack, widget) {
                  return TbAppBar(
                    leading: canGoBack || context.canPop()
                        ? IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: _handleBack,
                          )
                        : null,
                    elevation: 1,
                    shadowColor: Colors.transparent,
                    title: ValueListenableBuilder<String>(
                      valueListenable: dashboardTitleValue,
                      builder: (context, title, widget) {
                        return FittedBox(
                          fit: BoxFit.fitWidth,
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(title),
                        );
                      },
                    ),
                    actions: [
                      const DashboardFullScreenButton(),
                      IconButton(
                        icon: const Icon(Icons.settings),
                        onPressed: () => getIt<ThingsboardAppRouter>()
                            .navigateTo(ProfileRoutes.fullscreenProfile),
                      ),
                    ],
                    canGoBack: canGoBack,
                  );
                },
              ),
            ),
      body: DashboardBackHandler(
        onBack: _handleBack,
        child: DashboardFullScreenArea(
          child: SafeArea(
            child: ValueListenableBuilder<String?>(
              valueListenable: getIt<IEndpointService>().listenEndpointChanges,
              builder: (context, _, _) => DashboardWidget(
                titleCallback: (title) {
                  dashboardTitleValue.value = title;
                },
                controllerCallback: (controller, _) {
                  _dashboardController = controller;

                  controller.canGoBack.addListener(() {
                    _onCanGoBack(controller.canGoBack.value);
                  });
                  controller.openDashboard(
                    widget.fullscreenDashboardId,
                    fullscreen: true,
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    diKey = UniqueKey().toString();
    DashboardsDi.init(diKey, tbClient: getIt<ITbClientService>().client);
    dashboardTitleValue = ValueNotifier(
      getIt<ICustomTranslationService>().translate(
        widget._dashboardTitle ?? 'Dashboard',
      ),
    );
  }

  @override
  void dispose() {
    DashboardsDi.dispose(diKey);
    dashboardTitleValue.dispose();
    showBackValue.dispose();
    super.dispose();
  }

  void _onCanGoBack(bool canGoBack) {
    showBackValue.value = canGoBack;
  }

  Future<void> _handleBack() async {
    if (ref.read(dashboardFullScreenProvider)) {
      ref.read(dashboardFullScreenProvider.notifier).exit();
      return;
    }
    if (await DashboardBackHandler.tryNavigateBack(_dashboardController)) {
      return;
    }
    if (!mounted) {
      return;
    }
    if (context.canPop()) {
      Navigator.of(context).pop();
    } else {
      await SystemNavigator.pop();
    }
  }
}
