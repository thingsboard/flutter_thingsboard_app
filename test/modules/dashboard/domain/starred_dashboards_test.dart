// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/modules/dashboard/domain/starred_dashboards.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class _MockClient extends Mock implements ThingsboardClient {}

class _MockUserApi extends Mock implements UserControllerApi {}

class _MockDashboardApi extends Mock implements DashboardControllerApi {}

Response<T> _response<T>(T data) =>
    Response(data: data, requestOptions: RequestOptions());

UserDashboardsInfo _info(List<(String, String)> starred) => UserDashboardsInfo(
  (b) => b
    ..starred = ListBuilder([
      for (final (id, title) in starred)
        StarredDashboardInfo(
          (s) => s
            ..id = id
            ..title = title,
        ),
    ]),
);

void main() {
  late _MockClient client;
  late _MockUserApi userApi;
  late _MockDashboardApi dashboardApi;
  late StarredDashboards starred;

  setUp(() {
    client = _MockClient();
    userApi = _MockUserApi();
    dashboardApi = _MockDashboardApi();
    when(() => client.isSystemAdmin()).thenReturn(false);
    when(() => client.getUserControllerApi()).thenReturn(userApi);
    when(() => client.getDashboardControllerApi()).thenReturn(dashboardApi);
    starred = StarredDashboards(client);
  });

  test('a system administrator has no stars', () async {
    when(() => client.isSystemAdmin()).thenReturn(true);
    await starred.load();
    expect(starred.available, isFalse);
    verifyNever(() => client.getUserControllerApi());
  });

  test('stars stay hidden until the list loads', () async {
    when(() => userApi.getLastVisitedDashboards(extra: any(named: 'extra')))
        .thenThrow(Exception('timeout'));
    await starred.load();
    expect(starred.available, isFalse);
  });

  test('a failed reload keeps the stars already shown', () async {
    when(() => userApi.getLastVisitedDashboards(extra: any(named: 'extra')))
        .thenAnswer((_) async => _response(_info([('a', 'A')])));
    await starred.load();
    when(() => userApi.getLastVisitedDashboards(extra: any(named: 'extra')))
        .thenThrow(Exception('timeout'));
    await starred.load();
    expect(starred.available, isTrue);
    expect(starred.isStarred('a'), isTrue);
  });

  test('loads the starred dashboards and toggles a star', () async {
    when(() => userApi.getLastVisitedDashboards(extra: any(named: 'extra')))
        .thenAnswer((_) async => _response(_info([('a', 'A')])));
    await starred.load();
    expect(starred.available, isTrue);
    expect(starred.isStarred('a'), isTrue);
    expect(starred.isStarred('b'), isFalse);

    when(
      () => userApi.reportUserDashboardAction(dashboardId: 'b', action: 'star'),
    ).thenAnswer((_) async => _response(_info([('a', 'A'), ('b', 'B')])));
    await starred.toggle('b');
    expect(starred.isStarred('b'), isTrue);

    when(
      () =>
          userApi.reportUserDashboardAction(dashboardId: 'a', action: 'unstar'),
    ).thenAnswer((_) async => _response(_info([('b', 'B')])));
    await starred.toggle('a');
    expect(starred.isStarred('a'), isFalse);
  });

  test('Starred leaves out dashboards hidden on mobile', () async {
    when(() => userApi.getLastVisitedDashboards(extra: any(named: 'extra')))
        .thenAnswer((_) async => _response(_info([('a', 'A'), ('b', 'B')])));
    await starred.load();
    for (final (id, hide) in [('a', false), ('b', true)]) {
      when(
        () => dashboardApi.getDashboardInfoById(
          dashboardId: id,
          extra: any(named: 'extra'),
        ),
      ).thenAnswer(
        (_) async => _response(
          DashboardInfo(
            (b) => b
              ..id = DashboardId((d) => d..id = id).toBuilder()
              ..title = id.toUpperCase()
              ..mobileHide = hide,
          ),
        ),
      );
    }

    final page = await starred.page();
    expect(page.data.map((d) => d.title), ['A']);
  });

  test('a dashboard the user can no longer read keeps its tile', () async {
    when(() => userApi.getLastVisitedDashboards(extra: any(named: 'extra')))
        .thenAnswer((_) async => _response(_info([('a', 'A'), ('b', 'B')])));
    await starred.load();
    when(
      () => dashboardApi.getDashboardInfoById(
        dashboardId: 'a',
        extra: any(named: 'extra'),
      ),
    ).thenAnswer(
      (_) async => _response(
        DashboardInfo(
          (b) => b
            ..id = DashboardId((id) => id..id = 'a').toBuilder()
            ..title = 'A',
        ),
      ),
    );
    when(
      () => dashboardApi.getDashboardInfoById(
        dashboardId: 'b',
        extra: any(named: 'extra'),
      ),
    ).thenThrow(Exception('403'));

    final page = await starred.page();
    expect(page.data.map((d) => d.title), ['A', 'B']);
    expect(page.data.last.id?.id, 'b');
    expect(page.hasNext, isFalse);
  });
}
