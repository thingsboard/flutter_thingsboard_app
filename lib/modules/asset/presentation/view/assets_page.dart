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
                '${_sort != EntitySortOption.entityOptions.first ? '&sort=${_sort.name}' : ''}',
              );
            },
          ),
          EntityListFiltersButton<String>(
            filters: EntityListFilters(
              picked: {?_pageLinkController.assetType},
              sort: _sort,
            ),
            section: EntityFilterSection(
              title: S.of(context).assetProfile,
              allLabel: S.of(context).allProfiles,
              loadItems: ProfileNames.assetProfiles,
              label: (_, name) => name,
            ),
            onChanged: (filters) => setState(() {
              if (filters.sort != _sort) {
                _sort = filters.sort;
                _pageLinkController.onSortOrder(filters.sort.toSortOrder());
              }
              final type = filters.picked.firstOrNull;
              if (type != _pageLinkController.assetType) {
                _pageLinkController.onAssetType(type);
              }
            }),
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
