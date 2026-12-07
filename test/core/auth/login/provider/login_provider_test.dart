// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/core/auth/login/provider/login_provider.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/location_tracking/application/i_live_location_tracking_service.dart';
import 'package:thingsboard_app/modules/notification/application/notification_service.dart';
import 'package:thingsboard_app/utils/services/communication/events/user_loaded_event.dart';
import 'package:thingsboard_app/utils/services/communication/i_communication_service.dart';
import 'package:thingsboard_app/utils/services/custom_translation/i_custom_translation_service.dart';
import 'package:thingsboard_app/utils/services/device_info/i_device_info_service.dart';
import 'package:thingsboard_app/utils/services/overlay_service/i_overlay_service.dart';
import 'package:thingsboard_app/utils/services/web_view_data/i_web_view_data_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

import '../../../../helpers/connection_error.dart';
import '../../../../helpers/mock_image_cache.dart';
import '../../../../helpers/test_dependencies.dart';

class MockCommunicationService extends Mock implements ICommunicationService {}

class MockOverlayService extends Mock implements IOverlayService {}

class MockDeviceInfoService extends Mock implements IDeviceInfoService {}

class MockLiveLocationTrackingService extends Mock
    implements ILiveLocationTrackingService {}

class MockCustomTranslationService extends Mock
    implements ICustomTranslationService {}

class MockNotificationService extends Mock implements NotificationService {}

class MockMobileAppControllerApi extends Mock
    implements MobileAppControllerApi {}

class MockAuthUser extends Mock implements AuthUser {}

class MockWebViewDataService extends Mock implements IWebViewDataService {}

void main() {
  late MockTbClientService clientService;
  late MockThingsboardClient client;
  late MockMobileAppControllerApi mobileApi;
  late MockOverlayService overlay;
  late MockWebViewDataService webViewData;
  late MockCacheManager images;

  setUpAll(() {
    registerFallbackValue(RequestConfig());
    registerFallbackValue(
      LoginRequest(
        (b) => b
          ..username = ''
          ..password = '',
      ),
    );
  });

  setUp(() {
    client = MockThingsboardClient();
    mobileApi = MockMobileAppControllerApi();
    overlay = MockOverlayService();
    clientService = registerTestDependencies(
      tbClient: client,
      localDatabase: MockLocalDatabaseService(),
      firebaseService: MockFirebaseService(),
    );

    final communication = MockCommunicationService();
    when(() => communication.on<UserLoadedEvent>())
        .thenAnswer((_) => const Stream.empty());
    final deviceInfo = MockDeviceInfoService();
    when(() => deviceInfo.getApplicationId()).thenReturn('org.thingsboard.app');
    when(() => deviceInfo.getPlatformType()).thenReturn(PlatformType.ANDROID);
    final notifications = MockNotificationService();
    when(() => notifications.cleanUpStalePushRegistration())
        .thenAnswer((_) async {});
    webViewData = MockWebViewDataService();
    when(() => webViewData.clear()).thenAnswer((_) async {});
    images = useMockImageCache();
    when(images.emptyCache).thenAnswer((_) async {});
    final liveLocation = MockLiveLocationTrackingService();
    when(() => liveLocation.teardownForLogout()).thenAnswer((_) async {});
    getIt
      ..registerLazySingleton<ICommunicationService>(() => communication)
      ..registerLazySingleton<IOverlayService>(() => overlay)
      ..registerLazySingleton<IDeviceInfoService>(() => deviceInfo)
      ..registerLazySingleton<ILiveLocationTrackingService>(() => liveLocation)
      ..registerLazySingleton<NotificationService>(() => notifications)
      ..registerLazySingleton<ICustomTranslationService>(
        () => MockCustomTranslationService(),
      )
      ..registerLazySingleton<IWebViewDataService>(() => webViewData);

    // A fully authenticated session whose user can't be loaded.
    when(() => client.isAuthenticated()).thenReturn(true);
    when(() => client.isPreVerificationToken()).thenReturn(false);
    when(() => client.isMfaConfigurationToken()).thenReturn(false);
    when(() => client.getAuthUser()).thenReturn(null);
    when(() => client.getMobileAppControllerApi()).thenReturn(mobileApi);
    when(
      () => mobileApi.getUserMobileInfo(
        pkgName: any(named: 'pkgName'),
        platform: any(named: 'platform'),
        extra: any(named: 'extra'),
      ),
    ).thenThrow(ThingsboardError(message: 'Internal error', status: 500));
    when(() => client.logout(requestConfig: any(named: 'requestConfig')))
        .thenAnswer((_) async {});
  });

  void answerDialog(List<bool?> answers) {
    when(() => overlay.showConfirmDialog(content: any(named: 'content')))
        .thenAnswer((_) async => answers.removeAt(0));
  }

  Future<ProviderContainer> buildLogin() async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(loginProvider);
    // build() schedules the initial user load on the event loop.
    await pumpEventQueue();
    return container;
  }

  test('a failed user load asks the user and logs out on request', () async {
    answerDialog([false]);

    await buildLogin();

    verify(() => overlay.showConfirmDialog(content: any(named: 'content')))
        .called(1);
    verify(() => client.logout(requestConfig: any(named: 'requestConfig')))
        .called(1);
  });

  test('an unreachable server offers retry in the connection-error dialog, '
      'which replaces the plain one', () async {
    when(
      () => mobileApi.getUserMobileInfo(
        pkgName: any(named: 'pkgName'),
        platform: any(named: 'platform'),
        extra: any(named: 'extra'),
      ),
    ).thenThrow(unreachableServer());
    when(
      () => overlay.showConnectionErrorRetryDialog(
        content: any(named: 'content'),
      ),
    ).thenAnswer((_) async => false);

    await buildLogin();

    verify(
      () => overlay.showConnectionErrorRetryDialog(
        content: any(named: 'content'),
      ),
    ).called(1);
    verifyNever(
      () => overlay.showConfirmDialog(content: any(named: 'content')),
    );
    verify(() => client.logout(requestConfig: any(named: 'requestConfig')))
        .called(1);
  });

  test('retry loads the user again', () async {
    answerDialog([true, false]);

    await buildLogin();

    verify(
      () => mobileApi.getUserMobileInfo(
        pkgName: any(named: 'pkgName'),
        platform: any(named: 'platform'),
        extra: any(named: 'extra'),
      ),
    ).called(2);
    verify(() => client.logout(requestConfig: any(named: 'requestConfig')))
        .called(1);
  });

  test('a session replaced during the load is left alone', () async {
    final completer = Completer<Never>();
    when(
      () => mobileApi.getUserMobileInfo(
        pkgName: any(named: 'pkgName'),
        platform: any(named: 'platform'),
        extra: any(named: 'extra'),
      ),
    ).thenAnswer((_) => completer.future);

    await buildLogin();
    // A QR endpoint switch re-created the client while the user was loading.
    when(() => clientService.client).thenReturn(MockThingsboardClient());
    completer.completeError(ThingsboardError(message: 'Internal error'));
    await pumpEventQueue();

    verifyNever(
      () => overlay.showConfirmDialog(content: any(named: 'content')),
    );
    verifyNever(
      () => client.logout(requestConfig: any(named: 'requestConfig')),
    );
  });

  test(
    'logging in again after leaving a forced 2FA setup opens it again',
    () async {
      final userLoaded = StreamController<UserLoadedEvent>.broadcast();
      addTearDown(userLoaded.close);
      when(() => getIt<ICommunicationService>().on<UserLoadedEvent>())
          .thenAnswer((_) => userLoaded.stream);
      final mfaUser = MockAuthUser();
      when(() => mfaUser.authority)
          .thenReturn(Authority.MFA_CONFIGURATION_TOKEN);
      when(mfaUser.isMfaConfigurationToken).thenReturn(true);
      when(() => client.login(any())).thenAnswer((_) async {
        when(() => client.getAuthUser()).thenReturn(mfaUser);
        when(() => client.isMfaConfigurationToken()).thenReturn(true);
        userLoaded.add(const UserLoadedEvent());
        return LoginResponse((b) => b..token = '');
      });
      when(() => client.isAuthenticated()).thenReturn(false);
      final container = await buildLogin();
      var setupOpened = 0;
      container.listen(loginProvider, (_, next) {
        if (next.userScope == Authority.MFA_CONFIGURATION_TOKEN) setupOpened++;
      });
      when(() => client.isAuthenticated()).thenReturn(true);

      for (var i = 0; i < 2; i++) {
        await container.read(loginProvider.notifier).login('user', 'secret');
        await pumpEventQueue();
      }

      expect(setupOpened, 2);
    },
  );

  group('logout', () {
    test('clears what web pages keep after the server session ends', () async {
      final container = await buildLogin();

      await container.read(loginProvider.notifier).logout();

      verifyInOrder([
        () => client.logout(requestConfig: any(named: 'requestConfig')),
        () => webViewData.clear(),
      ]);
    });

    test('finishes when clearing web page data fails', () async {
      when(() => webViewData.clear()).thenThrow(Exception('platform'));
      final container = await buildLogin();

      await container.read(loginProvider.notifier).logout();

      verify(() => client.logout(requestConfig: any(named: 'requestConfig')))
          .called(1);
    });

    test('removes the cached images', () async {
      final container = await buildLogin();

      await container.read(loginProvider.notifier).logout();

      verifyInOrder([
        () => client.logout(requestConfig: any(named: 'requestConfig')),
        images.emptyCache,
      ]);
    });

    test('finishes when clearing cached images fails', () async {
      when(images.emptyCache).thenThrow(Exception('disk'));
      final container = await buildLogin();

      await container.read(loginProvider.notifier).logout();

      verify(() => client.logout(requestConfig: any(named: 'requestConfig')))
          .called(1);
    });
  });
}
