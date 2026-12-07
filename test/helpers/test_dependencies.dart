// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:thingsboard_app/core/logger/tb_logger.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/notification/application/notification_service.dart';
import 'package:thingsboard_app/utils/services/device_info/i_device_info_service.dart';
import 'package:thingsboard_app/utils/services/endpoint/i_endpoint_service.dart';
import 'package:thingsboard_app/utils/services/firebase/i_firebase_service.dart';
import 'package:thingsboard_app/utils/services/loading_service/i_loading_service.dart';
import 'package:thingsboard_app/utils/services/local_database/i_local_database_service.dart';
import 'package:thingsboard_app/utils/services/overlay_service/i_overlay_service.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class MockTbLogger extends Mock implements TbLogger {}

class MockTbClientService extends Mock implements ITbClientService {}

class MockThingsboardClient extends Mock implements ThingsboardClient {}

class MockLocalDatabaseService extends Mock implements ILocalDatabaseService {}

class MockFirebaseService extends Mock implements IFirebaseService {}

class MockNotificationService extends Mock implements NotificationService {}

class MockOverlayService extends Mock implements IOverlayService {}

class MockLoadingService extends Mock implements ILoadingService {}

class MockDeviceInfoService extends Mock implements IDeviceInfoService {}

class MockEndpointService extends Mock implements IEndpointService {}

/// Registers the locator dependencies that services resolve in their field
/// initializers, so a test can construct them without booting the real app.
/// The locator is reset automatically when the current test finishes. Returns
/// the client service mock so a test can swap the client it hands out.
MockTbClientService registerTestDependencies({
  required ThingsboardClient tbClient,
  required ILocalDatabaseService localDatabase,
  required IFirebaseService firebaseService,
}) {
  final clientService = MockTbClientService();
  when(() => clientService.client).thenReturn(tbClient);

  getIt
    ..registerLazySingleton<TbLogger>(() => MockTbLogger())
    ..registerLazySingleton<ITbClientService>(() => clientService)
    ..registerLazySingleton<ILocalDatabaseService>(() => localDatabase)
    ..registerLazySingleton<IFirebaseService>(() => firebaseService);
  addTearDown(getIt.reset);
  return clientService;
}
