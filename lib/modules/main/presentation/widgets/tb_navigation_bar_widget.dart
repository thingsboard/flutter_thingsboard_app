// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:thingsboard_app/modules/main/domain/models/main_navigation_item.dart';
import 'package:thingsboard_app/modules/main/presentation/widgets/bottom_navbar_items.dart';

class TbNavigationBarWidget extends StatelessWidget {
  const TbNavigationBarWidget({
    super.key,
    this.backgroundColor,
    required this.customBottomBarItems,
    this.currentIndex = 0,
    required this.onTap,
    this.lineIndicatorWidth = 2,
    this.gradient,
    this.selectedTextStyle,
    this.unSelectedTextStyle,
  });

  final Color? backgroundColor;
  final List<TbMainNavigationItem> customBottomBarItems;
  final int currentIndex;
  final double lineIndicatorWidth;
  final ValueChanged<int> onTap;
  final LinearGradient? gradient;
  final TextStyle? selectedTextStyle;
  final TextStyle? unSelectedTextStyle;

  @override
  Widget build(BuildContext context) {
    final bottomTheme = BottomNavigationBarTheme.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor ?? bottomTheme.backgroundColor,
        gradient: gradient,
      ),
      child: SingleChildScrollView(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: customBottomBarItems
              .mapIndexed(
                (index, item) => Expanded(
                  child: BottomNavbarItems(
                    label: item.title,
                    icon: item.icon,
                    currentIndex: currentIndex,
                    lineIndicatorWidth: lineIndicatorWidth,
                    index: index,
                    onTap: onTap,
                    selectedTextStyle:
                        selectedTextStyle ??
                        TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1.3,
                          letterSpacing: .4,
                          color: bottomTheme.selectedItemColor,
                        ),
                    unSelectedTextStyle:
                        unSelectedTextStyle ??
                        TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1.3,
                          letterSpacing: .4,
                          color: bottomTheme.unselectedItemColor,
                        ),
                    showAdditionalIcon: item.showAdditionalIcon,
                    additionalIcon: item.additionalIconLarge,
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
