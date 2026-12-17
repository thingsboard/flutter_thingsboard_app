// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';

/// Names of the tenant's profiles that have at least one entity, sorted.
/// The asset type and the device type filters take these names.
abstract final class ProfileNames {
  static Future<List<String>> assetProfiles() async {
    final res = await getIt<ITbClientService>().client
        .getAssetProfileControllerApi()
        .getAssetProfileNames(activeOnly: true);
    return _sortedNames(res.data?.map((e) => e.name));
  }

  static Future<List<String>> deviceProfiles() async {
    final res = await getIt<ITbClientService>().client
        .getDeviceProfileControllerApi()
        .getDeviceProfileNames(activeOnly: true);
    return _sortedNames(res.data?.map((e) => e.name));
  }

  static List<String> _sortedNames(Iterable<String?>? names) =>
      [...?names?.nonNulls]
        ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
}
