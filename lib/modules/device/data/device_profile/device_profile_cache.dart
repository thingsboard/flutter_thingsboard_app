// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:thingsboard_app/modules/device/data/device_profile/model/cached_device_profile.dart';
import 'package:thingsboard_app/utils/services/entity_query_api.dart';
import 'package:thingsboard_app/utils/services/new_client_page_data.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

abstract class DeviceProfileCache {
  static final _cache = <String, CachedDeviceProfileInfo>{};

  static Future<CachedDeviceProfileInfo> getDeviceProfileInfo(
    ThingsboardClient tbClient,
    String name,
    String deviceId,
  ) async {
    final deviceProfile = _cache[name];
    if (deviceProfile == null) {
      final deviceR = await tbClient.getDeviceControllerApi().getDeviceById(
        deviceId: deviceId,
      );
      final device = deviceR.data!;
      final infoR = await tbClient
          .getDeviceProfileControllerApi()
          .getDeviceProfileInfoById(
            deviceProfileId: device.deviceProfileId!.id,
          );
      final cache = CachedDeviceProfileInfo(
        activeCount: null,
        inactiveCount: null,
        info: infoR.data!,
      );
      _cache[name] = cache;
      return cache;
    }
    return deviceProfile;
  }

  static Future<CachedDeviceProfileInfo> getDevicesCount(
    ThingsboardClient tbClient,
    String deviceProfileName,
  ) async {
    final baseCache = _cache[deviceProfileName]!;
    if (baseCache.activeCount != null) {
      return baseCache;
    }

    final data = await Future.wait([
      EntityQueryApi.countDevices(
        tbClient,
        deviceType: deviceProfileName,
        active: true,
      ).then((e) => CountedDevices(active: true, count: e)),
      EntityQueryApi.countDevices(
        tbClient,
        deviceType: deviceProfileName,
        active: false,
      ).then((e) => CountedDevices(active: false, count: e)),
    ]);
    final active = data.firstWhere((e) => e.active);
    final inactive = data.firstWhere((e) => !e.active);
    final updated = baseCache.copyWith(
      activeCount: active.count,
      inactiveCount: inactive.count,
    );
    _cache[deviceProfileName] = updated;
    return updated;
  }

  /// The [profiles] that have at least one device the user can see, in the
  /// same order. A profile whose count fails is kept.
  static Future<List<DeviceProfileInfo>> withDevices(
    ThingsboardClient tbClient,
    List<DeviceProfileInfo> profiles,
  ) async {
    final hasDevices = await Future.wait(
      profiles.map(
        (profile) => EntityQueryApi.countDevices(
          tbClient,
          deviceType: profile.name ?? '',
        ).then((count) => count > 0, onError: (Object _) => true),
      ),
    );
    return [
      for (final (i, profile) in profiles.indexed)
        if (hasDevices[i]) profile,
    ];
  }

  static Future<PageData<DeviceProfileInfo>> getDeviceProfileInfos(
    ThingsboardClient tbClient,
    PageLink pageLink, {
    bool invalidateCache = false,
  }) async {
    final r = await tbClient
        .getDeviceProfileControllerApi()
        .getDeviceProfileInfos(
          pageSize: pageLink.pageSize,
          page: pageLink.page,
          textSearch: pageLink.textSearch,
          sortProperty: pageLink.sortOrder?.property,
          sortOrder: pageLink.sortOrder?.direction.name,
        );
    final p = r.data!;
    final deviceProfileInfos = toPageData(
      p.data,
      p.totalPages,
      p.totalElements,
      p.hasNext,
    );
    if (invalidateCache) {
      _cache.clear();
    }
    for (final deviceProfile in deviceProfileInfos.data) {
      final existing = _cache[deviceProfile.name ?? ''];
      if (existing == null) {
        _cache[deviceProfile.name ?? ''] = CachedDeviceProfileInfo(
          activeCount: null,
          inactiveCount: null,
          info: deviceProfile,
        );
      }
    }

    return deviceProfileInfos;
  }
}

class CountedDevices {
  CountedDevices({required this.active, required this.count});
  final bool active;
  final int count;
}
