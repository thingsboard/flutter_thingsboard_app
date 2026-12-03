// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Read from the device's QR code by the provisioning action.
class EspProvisioningArgs {
  const EspProvisioningArgs({
    required this.deviceName,
    required this.deviceSecretKey,
    required this.name,
    required this.pop,
  });

  final String deviceName;
  final String deviceSecretKey;
  final String name;
  final String pop;
}
