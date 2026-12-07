// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/device/data/device_profile/device_profile_cache.dart';
import 'package:thingsboard_app/modules/device/presentation/widgets/device_profiles_base.dart';
import 'package:thingsboard_app/modules/device/presentation/widgets/device_profiles_grid.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

import '../../../../helpers/test_dependencies.dart';

class MockEntityQueryApi extends Mock implements EntityQueryControllerApi {}

class MockDeviceProfileApi extends Mock implements DeviceProfileControllerApi {}

class MockTranslations extends Mock implements ICustomTranslationService {}

void main() {
  late MockThingsboardClient client;
  late MockEntityQueryApi entityQuery;

  setUpAll(() => registerFallbackValue(EntityCountQuery()));

  setUp(() {
    client = MockThingsboardClient();
    entityQuery = MockEntityQueryApi();
    when(() => client.getEntityQueryControllerApi()).thenReturn(entityQuery);
    registerTestDependencies(
      tbClient: client,
      localDatabase: MockLocalDatabaseService(),
      firebaseService: MockFirebaseService(),
    );
  });

  void countsAnswer(Future<Response<int>> Function() answer) => when(
    () => entityQuery.countEntitiesByQuery(
      entityCountQuery: any(named: 'entityCountQuery'),
    ),
  ).thenAnswer((_) => answer());

  Future<Response<int>> count(int value) async =>
      Response(data: value, requestOptions: RequestOptions());

  Future<RefreshDeviceCounts> pumpCard(
    WidgetTester tester, {
    double textScale = 1,
  }) async {
    final refresh = RefreshDeviceCounts();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
          child: Scaffold(
            body: SizedBox(width: 360, child: AllDevicesCard(refresh)),
          ),
        ),
      ),
    );
    await tester.pump();
    return refresh;
  }

  testWidgets('a failed count stops the spinners and counts again on refresh', (
    tester,
  ) async {
    countsAnswer(
      () => Future.error(
        DioException.connectionError(
          requestOptions: RequestOptions(),
          reason: 'offline',
        ),
      ),
    );
    final refresh = await pumpCard(tester);

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('–'), findsNWidgets(2));

    countsAnswer(() => count(7));
    await refresh.onRefresh!();
    await tester.pump();

    expect(find.text('7'), findsNWidgets(2));
  });

  testWidgets('a failed count stops the spinners of a device profile', (
    tester,
  ) async {
    final profiles = MockDeviceProfileApi();
    when(() => client.getDeviceProfileControllerApi()).thenReturn(profiles);
    final profile = DeviceProfileInfo((b) => b..name = 'Thermometer');
    when(
      () => profiles.getDeviceProfileInfos(
        pageSize: any(named: 'pageSize'),
        page: any(named: 'page'),
        textSearch: any(named: 'textSearch'),
        sortProperty: any(named: 'sortProperty'),
        sortOrder: any(named: 'sortOrder'),
      ),
    ).thenAnswer(
      (_) async => Response(
        data: PageDataDeviceProfileInfo((b) => b..data.add(profile)),
        requestOptions: RequestOptions(),
      ),
    );
    // The card counts the devices of a profile the list has cached.
    await DeviceProfileCache.getDeviceProfileInfos(
      client,
      PageLink(10),
      invalidateCache: true,
    );
    countsAnswer(
      () => Future.error(
        DioException.connectionError(
          requestOptions: RequestOptions(),
          reason: 'offline',
        ),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        home: Scaffold(
          body: SizedBox(width: 200, child: DeviceProfileCard(profile)),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('–'), findsNWidgets(2));
  });

  group('device profiles without devices', () {
    late MockDeviceProfileApi profiles;
    late DeviceProfilesPageLinkController keys;
    late DeviceProfilesGrid grid;
    // The (page size, page) of each server page read.
    late List<(int, int)> serverReads;

    setUp(() {
      profiles = MockDeviceProfileApi();
      when(() => client.getDeviceProfileControllerApi()).thenReturn(profiles);
      getIt.registerLazySingleton<ICustomTranslationService>(
        () => MockTranslations(),
      );
      keys = DeviceProfilesPageLinkController(pageSize: 3);
      grid = DeviceProfilesGrid(keys);
      serverReads = [];
    });

    /// The tenant's profile names, in server order; each server page is the
    /// slice its page size and page select.
    void tenantProfiles(List<String> names) =>
        when(
          () => profiles.getDeviceProfileInfos(
            pageSize: any(named: 'pageSize'),
            page: any(named: 'page'),
            textSearch: any(named: 'textSearch'),
            sortProperty: any(named: 'sortProperty'),
            sortOrder: any(named: 'sortOrder'),
          ),
        ).thenAnswer((invocation) async {
          final pageSize = invocation.namedArguments[#pageSize] as int;
          final page = invocation.namedArguments[#page] as int;
          serverReads.add((pageSize, page));
          return Response(
            data: PageDataDeviceProfileInfo(
              (b) => b
                ..data.addAll(
                  names
                      .skip(page * pageSize)
                      .take(pageSize)
                      .map((name) => DeviceProfileInfo((b) => b..name = name)),
                )
                ..hasNext = (page + 1) * pageSize < names.length,
            ),
            requestOptions: RequestOptions(),
          );
        });

    /// Devices per profile name; counting 'Broken' fails.
    void deviceCounts(Map<String, int> counts) =>
        when(
          () => entityQuery.countEntitiesByQuery(
            entityCountQuery: any(named: 'entityCountQuery'),
          ),
        ).thenAnswer((invocation) async {
          final query =
              invocation.namedArguments[#entityCountQuery] as EntityCountQuery;
          final type =
              (query.entityFilter! as DeviceTypeFilter).deviceTypes!.first;
          if (type == 'Broken') {
            throw DioException.connectionError(
              requestOptions: RequestOptions(),
              reason: 'offline',
            );
          }
          return Response(
            data: counts[type] ?? 0,
            requestOptions: RequestOptions(),
          );
        });

    List<String?> names(PageData<DeviceProfileInfo> page) =>
        page.data.map((profile) => profile.name).toList();

    List<String> unused(int count, String prefix) =>
        List.generate(count, (i) => '$prefix $i');

    test('hides device profiles that have no devices', () async {
      tenantProfiles(['Thermometer', 'Unused', 'Gateway']);
      deviceCounts({'Thermometer': 3, 'Gateway': 1});

      final page = await grid.fetchEntities(keys.value.pageKey);

      expect(names(page), ['Thermometer', 'Gateway']);
      expect(page.hasNext, isFalse);
    });

    test('keeps a device profile whose device count fails', () async {
      tenantProfiles(['Broken', 'Unused']);
      deviceCounts({});

      final page = await grid.fetchEntities(keys.value.pageKey);

      expect(names(page), ['Broken']);
    });

    test('ends the list when no device profile has devices', () async {
      tenantProfiles(unused(5, 'Unused'));
      deviceCounts({});

      final page = await grid.fetchEntities(keys.value.pageKey);

      expect(page.data, isEmpty);
      expect(page.hasNext, isFalse);
    });

    test('skips server pages without devices in growing pages and continues '
        'after them', () async {
      tenantProfiles([
        ...unused(30, 'Unused'),
        'Thermometer',
        ...unused(5, 'Spare'),
        'Gateway',
      ]);
      deviceCounts({'Thermometer': 2, 'Gateway': 5});

      final first = keys.value.pageKey;
      final firstPage = await grid.fetchEntities(first);
      expect(names(firstPage), ['Thermometer']);
      expect(firstPage.hasNext, isTrue);
      // Profiles 0-35: the page size doubles while a page starts where the
      // last one ended, up to four times the list's page size.
      expect(serverReads, [(3, 0), (3, 1), (6, 1), (12, 1), (12, 2)]);

      final next = keys.nextPageKey(first);
      expect((next.pageSize, next.page), (3, 12));
      expect(names(await grid.fetchEntities(next)), ['Gateway']);
      expect(first.page, 0);
    });
  });

  // Android's largest font size: a clipped count is a layout overflow.
  testWidgets('the counts grow with the text instead of being clipped', (
    tester,
  ) async {
    countsAnswer(() => count(12));
    await pumpCard(tester, textScale: 2);

    expect(tester.takeException(), isNull);
    // A fixed-height cell clips the text without a layout error: each
    // count must get the full height its text needs.
    for (final count in find.text('12').evaluate()) {
      final text = tester.renderObject<RenderParagraph>(
        find.byWidget(count.widget),
      );
      expect(
        text.size.height,
        greaterThanOrEqualTo(text.getMinIntrinsicHeight(text.size.width)),
      );
    }
  });
}
