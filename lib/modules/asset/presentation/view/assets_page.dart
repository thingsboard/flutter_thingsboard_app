// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/routes/router.dart';

import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/asset/presentation/widgets/assets_base.dart';
import 'package:thingsboard_app/modules/asset/presentation/widgets/assets_list.dart';
import 'package:thingsboard_app/utils/services/profile_names.dart';
import 'package:thingsboard_app/widgets/tb_app_bar.dart';
import 'package:thingsboard_app/widgets/tb_app_search_bar.dart';

class AssetsPage extends StatefulWidget {
  const AssetsPage({
    this.searchMode = false,
    this.assetType,
    this.sort = EntitySortOption.newestFirst,
    super.key,
  });
  final bool searchMode;
  final String? assetType;
  final EntitySortOption sort;

  @override
  State<StatefulWidget> createState() => _AssetsPageState();
}

class _AssetsPageState extends State<AssetsPage> {
  late final _pageLinkController = AssetsPageLinkController()
    ..assetType = widget.assetType
    ..onSortOrder(widget.sort.toSortOrder());
  late EntitySortOption _sort = widget.sort;

  @override
  Widget build(BuildContext context) {
    final assetsList = AssetsList(
      _pageLinkController,
      searchMode: widget.searchMode,
    );
    PreferredSizeWidget appBar;
    if (widget.searchMode) {
      appBar = TbAppSearchBar(
        onSearch: (searchText) => _pageLinkController.onSearchText(searchText),
      );
    } else {
      appBar = TbAppBar(
        title: Text(_pageLinkController.assetType ?? assetsList.title(context)),
        actions: [
          EntitySortButton(
            selected: _sort,
            onSelected: (sort) {
              setState(() => _sort = sort);
              _pageLinkController.onSortOrder(sort.toSortOrder());
            },
          ),
          ProfileFilterButton(
            selected: _pageLinkController.assetType,
            loadProfiles: ProfileNames.assetProfiles,
            onSelected: (type) =>
                setState(() => _pageLinkController.onAssetType(type)),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              final assetType = _pageLinkController.assetType;
              getIt<ThingsboardAppRouter>().navigateTo(
                // translate-me-ignore-next-line
                '${AssetRoutes.assets}?search=true'
                // translate-me-ignore-next-line
                '${assetType != null ? '&assetType=${Uri.encodeComponent(assetType)}' : ''}'
                // translate-me-ignore-next-line
                '${_sort != EntitySortOption.newestFirst ? '&sort=${_sort.name}' : ''}',
              );
            },
          ),
        ],
      );
    }
    return Scaffold(appBar: appBar, body: assetsList);
  }

  @override
  void dispose() {
    _pageLinkController.dispose();
    super.dispose();
  }
}
