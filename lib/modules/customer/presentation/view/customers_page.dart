// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/routes/router.dart';

import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/core/entity/entity_list_controls.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/customer/presentation/widgets/customers_list.dart';
import 'package:thingsboard_app/widgets/tb_app_bar.dart';
import 'package:thingsboard_app/widgets/tb_app_search_bar.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class CustomersPage extends StatefulWidget {
  const CustomersPage({
    this.searchMode = false,
    this.sort = EntitySortOption.newestFirst,
    super.key,
  });
  final bool searchMode;
  final EntitySortOption sort;

  @override
  State<StatefulWidget> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  late final _pageLinkController = PageLinkController()
    ..onSortOrder(_sortOrder(widget.sort));
  late EntitySortOption _sort = widget.sort;

  static SortOrder? _sortOrder(EntitySortOption sort) =>
      sort.toSortOrder(nameProperty: 'title');

  @override
  Widget build(BuildContext context) {
    final customersList = CustomersList(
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
        title: Text(customersList.title(context)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // translate-me-ignore-next-line
              getIt<ThingsboardAppRouter>().navigateTo(
                '${CustomerRoutes.customers}?search=true'
                // translate-me-ignore-next-line
                '${_sort != EntitySortOption.entityOptions.first ? '&sort=${_sort.name}' : ''}',
              );
            },
          ),
          EntitySortButton(
            sort: _sort,
            onChanged: (sort) => setState(() {
              _sort = sort;
              _pageLinkController.onSortOrder(_sortOrder(sort));
            }),
          ),
        ],
      );
    }
    return Scaffold(appBar: appBar, body: customersList);
  }

  @override
  void dispose() {
    _pageLinkController.dispose();
    super.dispose();
  }
}
