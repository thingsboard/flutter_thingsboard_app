// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/config/routes/v2/route_paths.dart';
import 'package:thingsboard_app/constants/assets_path.dart';
import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/device/data/device_profile/device_profile_cache.dart';
import 'package:thingsboard_app/modules/device/data/device_profile/model/cached_device_profile.dart';
import 'package:thingsboard_app/utils/services/entity_query_api.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/ui/content_direction.dart';
import 'package:thingsboard_app/utils/utils.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

/// Lists the device profiles that have at least one device the user can see.
mixin DeviceProfilesBase on EntitiesBase<DeviceProfileInfo, PageLink> {
  final RefreshDeviceCounts refreshDeviceCounts = RefreshDeviceCounts();

  DeviceProfilesPageLinkController get profilePageKeys;

  @override
  String title(BuildContext context) => S.of(context).devices(2);

  @override
  String noItemsFoundText(BuildContext context) => S.of(context).noDevicesFound;
  final tbClient = getIt<ITbClientService>().client;

  /// Reads server pages from [pageLink] on until one has a profile with
  /// devices or the server has no more pages. Each server page after one
  /// without devices can be larger (see [_nextServerPageLink]), so a long run of
  /// profiles without devices takes fewer requests.
  @override
  Future<PageData<DeviceProfileInfo>> fetchEntities(
    PageLink pageLink, {
    bool refresh = false,
  }) async {
    var serverPageLink = pageLink;
    var invalidateCache = refresh;
    while (true) {
      final page = await DeviceProfileCache.getDeviceProfileInfos(
        tbClient,
        serverPageLink,
        invalidateCache: invalidateCache,
      );
      invalidateCache = false;
      final withDevices = await DeviceProfileCache.withDevices(
        tbClient,
        page.data,
      );
      if (withDevices.isNotEmpty || !page.hasNext) {
        profilePageKeys.setNextOffset(
          pageLink,
          (serverPageLink.page + 1) * serverPageLink.pageSize,
        );
        return PageData(
          withDevices,
          page.totalPages,
          page.totalElements,
          page.hasNext,
        );
      }
      serverPageLink = _nextServerPageLink(serverPageLink, pageLink.pageSize);
    }
  }

  @override
  void onEntityTap(DeviceProfileInfo deviceProfile, WidgetRef ref) {
    getIt<ThingsboardAppRouter>().navigateTo(
      '${DeviceRoutes.devicesDeviceList}?deviceType=${Uri.encodeComponent(deviceProfile.name ?? '')}',
    );
  }

  @override
  Future<void> onRefresh() {
    if (refreshDeviceCounts.onRefresh != null) {
      return refreshDeviceCounts.onRefresh!();
    } else {
      return Future.value();
    }
  }

  @override
  Widget? buildHeading(BuildContext context) {
    return AllDevicesCard(refreshDeviceCounts);
  }

  @override
  Widget buildEntityGridCard(
    BuildContext context,
    DeviceProfileInfo deviceProfile,
  ) {
    return DeviceProfileCard(deviceProfile);
  }

  @override
  double? gridChildAspectRatio() {
    return 156 / 200;
  }
}

/// How many times the list's page size a server page read by
/// [DeviceProfilesBase] can grow to.
const _maxServerPageGrowth = 4;

/// The server page after [pageLink]: the largest page size, from
/// [pageLink]'s up to [pageSize] × [_maxServerPageGrowth] and doubling, at
/// which a page starts where [pageLink] ends.
PageLink _nextServerPageLink(PageLink pageLink, int pageSize) {
  final offset = (pageLink.page + 1) * pageLink.pageSize;
  var size = pageLink.pageSize;
  while (size * 2 <= pageSize * _maxServerPageGrowth &&
      offset % (size * 2) == 0) {
    size *= 2;
  }
  return PageLink(
    size,
    offset ~/ size,
    pageLink.textSearch,
    pageLink.sortOrder,
  );
}

/// Page keys for [DeviceProfilesBase]: a page can span several server pages,
/// so the next page starts after the last profile it read.
class DeviceProfilesPageLinkController extends PageLinkController {
  DeviceProfilesPageLinkController({super.pageSize});

  final _nextOffset = Expando<int>();

  void setNextOffset(PageLink pageKey, int offset) =>
      _nextOffset[pageKey] = offset;

  @override
  PageLink nextPageKey(PageLink pageKey) => PageLink(
    pageKey.pageSize,
    (_nextOffset[pageKey] ?? (pageKey.page + 1) * pageKey.pageSize) ~/
        pageKey.pageSize,
    pageKey.textSearch,
    pageKey.sortOrder,
  );
}

class RefreshDeviceCounts {
  Future<void> Function()? onRefresh;
}

class AllDevicesCard extends StatefulWidget {
  const AllDevicesCard(this.refreshDeviceCounts, {super.key});
  final RefreshDeviceCounts refreshDeviceCounts;

  @override
  State<StatefulWidget> createState() => _AllDevicesCardState();
}

class _AllDevicesCardState extends State<AllDevicesCard> {
  final StreamController<int?> _activeDevicesCount =
      StreamController.broadcast();
  final StreamController<int?> _inactiveDevicesCount =
      StreamController.broadcast();
  final tbClient = getIt<ITbClientService>().client;
  @override
  void initState() {
    super.initState();
    widget.refreshDeviceCounts.onRefresh = _countDevices;
    _countDevices();
  }

  @override
  void didUpdateWidget(AllDevicesCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    widget.refreshDeviceCounts.onRefresh = _countDevices;
  }

  @override
  void dispose() {
    _activeDevicesCount.close();
    _inactiveDevicesCount.close();
    widget.refreshDeviceCounts.onRefresh = null;
    super.dispose();
  }

  Future<void> _countDevices() {
    _activeDevicesCount.add(null);
    _inactiveDevicesCount.add(null);
    final Future<int> activeDevicesCount = EntityQueryApi.countDevices(
      tbClient,
      active: true,
    );
    final Future<int> inactiveDevicesCount = EntityQueryApi.countDevices(
      tbClient,
      active: false,
    );
    final Future<List<int>> countsFuture = Future.wait([
      activeDevicesCount,
      inactiveDevicesCount,
    ]);
    countsFuture
        .then((counts) {
          if (mounted) {
            _activeDevicesCount.add(counts[0]);
            _inactiveDevicesCount.add(counts[1]);
          }
        })
        .catchError((Object e) {
          // Stops the spinners; pull to refresh or "Try again" counts again.
          if (mounted) {
            _activeDevicesCount.addError(e);
            _inactiveDevicesCount.addError(e);
          }
        });
    return countsFuture;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha((255 * 0.05).ceil()),
              blurRadius: 6.0,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Card(
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          elevation: 0,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        S.of(context).allDevices,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          height: 20 / 14,
                        ),
                      ),
                    ),
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
              const Divider(height: 1),
              // Grows with the text scale: the counts must not be clipped.
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Flexible(
                      fit: FlexFit.tight,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          constraints: const BoxConstraints(minHeight: 40),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: StreamBuilder<int?>(
                            stream: _activeDevicesCount.stream,
                            builder: (context, snapshot) {
                              if (snapshot.hasData || snapshot.hasError) {
                                return _buildDeviceCount(
                                  context,
                                  true,
                                  snapshot.data,
                                );
                              } else {
                                return const Center(
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        onTap: () {
                          getIt<ThingsboardAppRouter>()
                          // translate-me-ignore-next-line
                          .navigateTo(
                            '${DeviceRoutes.devicesDeviceList}?active=true',
                          );
                        },
                      ),
                    ),
                    const VerticalDivider(width: 1),
                    Flexible(
                      fit: FlexFit.tight,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          constraints: const BoxConstraints(minHeight: 40),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: StreamBuilder<int?>(
                            stream: _inactiveDevicesCount.stream,
                            builder: (context, snapshot) {
                              if (snapshot.hasData || snapshot.hasError) {
                                return _buildDeviceCount(
                                  context,
                                  false,
                                  snapshot.data,
                                );
                              } else {
                                return const Center(
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        onTap: () {
                          getIt<ThingsboardAppRouter>()
                          // translate-me-ignore-next-line
                          .navigateTo(
                            '${DeviceRoutes.devicesDeviceList}?active=false',
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      onTap: () {
        getIt<ThingsboardAppRouter>().navigateTo(
          DeviceRoutes.devicesDeviceList,
        );
      },
    );
  }
}

class DeviceProfileCard extends StatefulWidget {
  const DeviceProfileCard(this.deviceProfile, {super.key});
  final DeviceProfileInfo deviceProfile;

  @override
  State<StatefulWidget> createState() => _DeviceProfileCardState();
}

class _DeviceProfileCardState extends State<DeviceProfileCard> {
  late Future<CachedDeviceProfileInfo> countedProfile;

  @override
  void initState() {
    super.initState();
    _countDevices();
  }

  final tbClient = getIt<ITbClientService>().client;
  @override
  void didUpdateWidget(DeviceProfileCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    _countDevices();
  }

  void _countDevices() {
    countedProfile = DeviceProfileCache.getDevicesCount(
      tbClient,
      widget.deviceProfile.name ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    final entity = widget.deviceProfile;
    final hasImage = entity.image != null;
    Widget image;
    if (hasImage) {
      image = Utils.imageFromTbImage(
        context,
        tbClient,
        entity.image,
        width: 64,
        height: 64,
      );
    } else {
      image = SvgPicture.asset(
        width: 64,
        height: 64,
        ThingsboardImage.deviceProfilePlaceholder,
        semanticsLabel: 'Device profile',
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Column(
        children: [
          Expanded(
            child: Padding(padding: const EdgeInsets.all(16), child: image),
          ),
          SizedBox(
            height: 44,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Center(
                child: AutoSizeText(
                  entity.name ?? '',
                  textDirection: contentDirection(context, entity.name ?? ''),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    height: 20 / 14,
                  ),
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            child: FutureBuilder<CachedDeviceProfileInfo>(
              future: countedProfile,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  return _buildDeviceCount(
                    context,
                    true,
                    snapshot.data?.activeCount,
                  );
                } else {
                  return const SizedBox(
                    height: 40,
                    child: Center(
                      child: SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      ),
                    ),
                  );
                }
              },
            ),
            onTap: () {
              getIt<ThingsboardAppRouter>().navigateTo(
                // translate-me-ignore-next-line
                '${DeviceRoutes.devicesDeviceList}?active=true&deviceType=${Uri.encodeComponent(entity.name ?? '')}',
              );
            },
          ),
          const Divider(height: 1),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            child: FutureBuilder<CachedDeviceProfileInfo>(
              future: countedProfile,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  return _buildDeviceCount(
                    context,
                    false,
                    snapshot.data?.inactiveCount,
                  );
                } else {
                  return const SizedBox(
                    height: 40,
                    child: Center(
                      child: SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      ),
                    ),
                  );
                }
              },
            ),
            onTap: () {
              getIt<ThingsboardAppRouter>().navigateTo(
                // translate-me-ignore-next-line
                '${DeviceRoutes.devicesDeviceList}?active=false&deviceType=${Uri.encodeComponent(entity.name ?? '')}',
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget _buildDeviceCount(BuildContext context, bool active, int? count) {
  final Color color = active
      ? const Color(0xFF008A00)
      : const Color(0xFFAFAFAF);
  return Padding(
    padding: const EdgeInsets.all(12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // The count always shows; a long label gives way on narrow cells
        // and large text.
        Flexible(
          child: Row(
            children: [
              Stack(
                children: [
                  Icon(Icons.devices_other, size: 16, color: color),
                  if (!active)
                    CustomPaint(
                      size: const Size.square(16),
                      painter: StrikeThroughPainter(color: color, offset: 2),
                    ),
                ],
              ),
              const SizedBox(width: 8.67),
              Flexible(
                child: Text(
                  active
                      ? S.of(context).activeDevices
                      : S.of(context).inactiveDevices,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    height: 16 / 12,
                    color: color,
                  ),
                ),
              ),
              const SizedBox(width: 8.67),
              Text(
                count?.toString() ?? '–',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  height: 16 / 12,
                  color: color,
                ),
              ),
            ],
          ),
        ),
        const Icon(Icons.chevron_right, size: 16, color: Color(0xFFACACAC)),
      ],
    ),
  );
}

class StrikeThroughPainter extends CustomPainter {
  StrikeThroughPainter({required this.color, this.offset = 0});
  final Color color;
  final double offset;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    paint.strokeWidth = 1.5;
    canvas.drawLine(
      Offset(offset, offset),
      Offset(size.width - offset, size.height - offset),
      paint,
    );
    paint.color = Colors.white;
    canvas.drawLine(
      const Offset(2, 0),
      Offset(size.width + 2, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant StrikeThroughPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
