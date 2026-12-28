// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/routes/router.dart';

import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/core/entity/entity_list_filters.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/device/presentation/widgets/devices_base.dart';
import 'package:thingsboard_app/modules/device/presentation/widgets/devices_list.dart';
import 'package:thingsboard_app/utils/services/profile_names.dart';
import 'package:thingsboard_app/widgets/tb_app_bar.dart';
import 'package:thingsboard_app/widgets/tb_app_search_bar.dart';

class DevicesListPage extends StatefulWidget {
  const DevicesListPage({
    this.deviceType,
    this.active,
    this.searchMode = false,
    this.sort = EntitySortOption.newestFirst,
    super.key,
  });
  final String? deviceType;
  final bool? active;
  final bool searchMode;
  final EntitySortOption sort;

  @override
  State<StatefulWidget> createState() => _DevicesListPageState();
}

class _DevicesListPageState extends State<DevicesListPage>
    with AutomaticKeepAliveClientMixin<DevicesListPage> {
  late final DeviceQueryController _deviceQueryController;
  late EntitySortOption _sort = widget.sort;

  @override
  void initState() {
    super.initState();
    _deviceQueryController = DeviceQueryController(
      deviceType: widget.deviceType,
      active: widget.active,
    )..onSortOption(widget.sort);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final devicesList = DevicesList(
      _deviceQueryController,
      searchMode: widget.searchMode,
      displayDeviceImage: _deviceQueryController.deviceType == null,
    );
    PreferredSizeWidget appBar;
    if (widget.searchMode) {
      appBar = TbAppSearchBar(
        onSearch: (searchText) =>
            _deviceQueryController.onSearchText(searchText),
      );
    } else {
      final deviceType = _deviceQueryController.deviceType;
      final String titleText = deviceType ?? S.of(context).allDevices;
      String? subTitleText;
      if (widget.active != null) {
        subTitleText = widget.active == true
            ? S.of(context).activeDevices
            : S.of(context).inactiveDevices;
      }
      final Column title = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titleText,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: subTitleText != null ? 16 : 20,
              height: subTitleText != null ? 20 / 16 : 24 / 20,
            ),
          ),
          if (subTitleText != null)
            Text(
              subTitleText,
              style: TextStyle(
                color: Theme.of(context).primaryTextTheme.titleLarge!.color!
                    .withAlpha((0.38 * 255).ceil()),
                fontSize: 12,
                fontWeight: FontWeight.normal,
                height: 16 / 12,
              ),
            ),
        ],
      );

      appBar = TbAppBar(
        title: title,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              final List<String> params = [];
              // translate-me-ignore-next-line
              params.add('search=true');
              if (deviceType != null) {
                // translate-me-ignore-next-line
                params.add('deviceType=${Uri.encodeComponent(deviceType)}');
              }
              if (widget.active != null) {
                // translate-me-ignore-next-line
                params.add('active=${widget.active}');
              }
              if (_sort != EntitySortOption.entityOptions.first) {
                // translate-me-ignore-next-line
                params.add('sort=${_sort.name}');
              }
              getIt<ThingsboardAppRouter>()
              // translate-me-ignore-next-line
              .navigateTo(
                '${DeviceRoutes.devicesDeviceList}?${params.join('&')}',
              );
            },
          ),
          EntityListFiltersButton<String>(
            filters: EntityListFilters(picked: {?deviceType}, sort: _sort),
            section: EntityFilterSection(
              title: S.of(context).deviceProfile,
              allLabel: S.of(context).allProfiles,
              loadItems: ProfileNames.deviceProfiles,
              label: (_, name) => name,
            ),
            onChanged: (filters) => setState(() {
              if (filters.sort != _sort) {
                _sort = filters.sort;
                _deviceQueryController.onSortOption(filters.sort);
              }
              final type = filters.picked.firstOrNull;
              if (type != deviceType) {
                _deviceQueryController.onDeviceType(type);
              }
            }),
          ),
        ],
      );
    }
    return Scaffold(appBar: appBar, body: devicesList);
  }

  @override
  void dispose() {
    _deviceQueryController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;
}
