// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/modules/location_tracking/domain/models/live_tracking_error.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

import '../../../../helpers/connection_error.dart';

DioException failedSave(ThingsboardError error) =>
    DioException(requestOptions: RequestOptions(), error: error);

void main() {
  group('LiveTrackingError.fromSaveException', () {
    test('a save made without a token is unauthorized', () {
      expect(
        LiveTrackingError.fromSaveException(failedSave(MissingTokenError())),
        LiveTrackingError.unauthorized,
      );
    });

    test('a token the server rejected is unauthorized', () {
      expect(
        LiveTrackingError.fromSaveException(
          failedSave(
            ThingsboardError(
              status: 401,
              errorCode: ThingsBoardErrorCode.jwtTokenExpired,
            ),
          ),
        ),
        LiveTrackingError.unauthorized,
      );
    });

    test('a save that got no answer is no connection', () {
      expect(
        LiveTrackingError.fromSaveException(unreachableServer()),
        LiveTrackingError.noConnection,
      );
      expect(
        LiveTrackingError.fromSaveException(TimeoutException(null)),
        LiveTrackingError.noConnection,
      );
    });

    test('an error is classified by its type, not by its message', () {
      expect(
        LiveTrackingError.fromSaveException(
          failedSave(ThingsboardError(message: 'Unauthorized!')),
        ),
        LiveTrackingError.saveFailed,
      );
    });
  });
}
