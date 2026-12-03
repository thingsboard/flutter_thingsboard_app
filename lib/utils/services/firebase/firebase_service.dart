// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:firebase_core/firebase_core.dart';
import 'package:thingsboard_app/core/logger/tb_logger.dart';
import 'package:thingsboard_app/utils/services/firebase/i_firebase_service.dart';

class FirebaseService implements IFirebaseService {
  FirebaseService({required this.logger});

  final TbLogger logger;
  final _apps = <String>[];

  @override
  List<String> get apps => _apps;

  @override
  Future<FirebaseApp?> initializeApp({
    String name = defaultFirebaseAppName,
    FirebaseOptions? options,
  }) async {
    logger.debug('FirebaseService::initializeApp(name: $name)');

    try {
      final app = await Firebase.initializeApp(options: options, name: name);
      _apps.add(name);

      return app;
    } catch (e) {
      logger.error('FirebaseService:initializeApp $e');
    }

    return null;
  }

  @override
  Future<void> clearApps() async {
    try {
      for (final app in Firebase.apps) {
        await app.delete();
      }
    } catch (e) {
      logger.error('FirebaseService:clearApps $e');
    } finally {
      _apps.clear();
    }
  }
}
