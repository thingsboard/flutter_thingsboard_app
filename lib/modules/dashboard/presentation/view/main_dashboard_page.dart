// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/controller/dashboard_page_controller.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/providers/dashboard_full_screen_provider.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_back_handler.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_full_screen.dart';
import 'package:thingsboard_app/modules/dashboard/presentation/widgets/dashboard_widget.dart';
import 'package:thingsboard_app/utils/services/endpoint/i_endpoint_service.dart';
import 'package:thingsboard_app/widgets/tb_app_bar.dart';

class MainDashboardPage extends ConsumerStatefulWidget {
  const MainDashboardPage({required this.controller, super.key});

  final DashboardPageController controller;

  @override
  ConsumerState<MainDashboardPage> createState() => _MainDashboardPageState();
}

class _MainDashboardPageState extends ConsumerState<MainDashboardPage>
    with TickerProviderStateMixin {
  final dashboardTitleValue = ValueNotifier('Dashboard');
  final hasRightLayout = ValueNotifier(false);

  late final Animation<double> rightLayoutMenuAnimation;
  late final AnimationController rightLayoutMenuController;

  DashboardController? _dashboardController;
  ValueNotifier<bool>? _dashboardLoadingCtrl;

  Future<void> _handleBack() async {
    if (ref.read(dashboardFullScreenProvider)) {
      ref.read(dashboardFullScreenProvider.notifier).exit();
      return;
    }
    if (await DashboardBackHandler.tryNavigateBack(_dashboardController)) {
      return;
    }
    await widget.controller.closeDashboard();
    if (!mounted) return;
    _dashboardLoadingCtrl?.value = true;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: dashboardTitleValue,
      builder: (context, title, _) {
        final fullScreen = ref.watch(dashboardFullScreenProvider);
        return Scaffold(
          appBar: fullScreen
              ? null
              : TbAppBar(
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: _handleBack,
                  ),
                  elevation: 1,
                  shadowColor: Colors.transparent,
                  title: Text(title, style: TbTextStyles.titleXs),
                  actions: [
                    const DashboardFullScreenButton(),
                    ValueListenableBuilder<bool>(
                      valueListenable: hasRightLayout,
                      builder: (context, hasRightLayout, widget) {
                        if (hasRightLayout) {
                          return IconButton(
                            onPressed: () =>
                                _dashboardController?.toggleRightLayout(),
                            icon: AnimatedIcon(
                              progress: rightLayoutMenuAnimation,
                              icon: AnimatedIcons.menu_close,
                            ),
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                  ],
                ),
          body: ValueListenableBuilder<int>(
            valueListenable: widget.controller.pageCtrl.currentIndex,
            builder: (context, pageIndex, child) {
              return DashboardBackHandler(
                interceptBack: pageIndex == 1,
                onBack: _handleBack,
                child: DashboardFullScreenArea(
                  active: pageIndex == 1,
                  child: child!,
                ),
              );
            },
            child: ValueListenableBuilder<String?>(
              valueListenable: getIt<IEndpointService>().listenEndpointChanges,
              builder: (context, value, _) {
                return SafeArea(
                  bottom: false,
                  child: DashboardWidget(
                    titleCallback: (title) {
                      dashboardTitleValue.value = title;
                    },
                    controllerCallback: (controller, loadingCtrl) {
                      _dashboardController = controller;
                      _dashboardLoadingCtrl = loadingCtrl;
                      widget.controller.setDashboardController(controller);

                      controller.hasRightLayout.addListener(() {
                        hasRightLayout.value = controller.hasRightLayout.value;
                      });
                      controller.rightLayoutOpened.addListener(() {
                        if (controller.rightLayoutOpened.value) {
                          rightLayoutMenuController.forward();
                        } else {
                          rightLayoutMenuController.reverse();
                        }
                      });
                    },
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    rightLayoutMenuController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    rightLayoutMenuAnimation = CurvedAnimation(
      curve: Curves.linear,
      parent: rightLayoutMenuController,
    );

    widget.controller.setDashboardTitleNotifier(dashboardTitleValue);
  }

  @override
  void dispose() {
    rightLayoutMenuController.dispose();
    super.dispose();
  }
}
