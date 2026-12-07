// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// No imports on purpose: app code reads paths from here without pulling in the
// page widgets that the route lists in routes_config/routes/ depend on.

abstract final class RootRoutes {
  static const root = '/';
}

abstract final class LoginRoutes {
  static const login = '/login';
  static const resetPasswordRequest = '/resetPasswordRequest';
  static const updateRequired = '/updateRequired';
  static const serverUpdateRequired = '/serverUpdateRequired';
  static const mfaConfirm = '/mfaConfirm';
  static const mfaForce = '/mfaForce';
  static const mfaForceSuccess = '/mfaForceSuccess';
  static const mfaConfigure = '/mfaConfigure';
}

abstract final class RegisterRoutes {
  static const register = '/register';
  static const reacaptcha = '/tbRecaptcha';
  static const privacyPolicy = '/privacyPolicy';
  static const termsOfUse = '/termsOfUse';
  static const verifyEmail = '/emailVerification';
  static const emailVerified = '/signup/emailVerified';
  static const values = {
    RegisterRoutes.privacyPolicy,
    RegisterRoutes.reacaptcha,
    RegisterRoutes.register,
    RegisterRoutes.termsOfUse,
    RegisterRoutes.verifyEmail,
    RegisterRoutes.emailVerified,
  };
  static bool isRegisterRoute(String path) => values.contains(path);
}

abstract final class SelectRegionRoutes {
  static const selectRegion = '/selectRegion';
  static const chooseRegion = '/chooseRegion';
}

abstract final class HomeRoutes {
  static const home = '/home';
}

abstract final class AlarmRoutes {
  static const alarms = '/alarms';
  static const alarmDetails = '/alarmDetails';
}

abstract final class DeviceRoutes {
  static const devices = '/devices';
  static const devicesPage = '/devicesPage';
  static const deviceList = '/deviceList';
  static const devicesDeviceList = '$devices$deviceList';
  static const device = '/device';
}

abstract final class DashboardRoutes {
  static const dashboards = '/dashboards';
  static const dashboard = '/dashboard';
  static const fullscreenDashboard = '/fullscreenDashboard';
}

abstract final class AssetRoutes {
  static const assets = '/assets';
  static const asset = '/asset';
}

abstract final class CustomerRoutes {
  static const customers = '/customers';
  static const customer = '/customer';
}

abstract final class TenantRoutes {
  static const tenants = '/tenants';
  static const tenant = '/tenant';
}

abstract final class AuditLogRoutes {
  static const auditLogs = '/auditLogs';
  static const auditLogDetais = '/auditLogDetails';
}

abstract final class NotificationRoutes {
  static const notifications = '/notifications';
}

abstract final class ProfileRoutes {
  static const profile = '/profile';
  static const changePassword = '/changePassword';
  static const editeProfile = '/edit';
  static const fullscreenProfile = '$profile?fullscreen=true';
  static const profileEdit = '$profile$editeProfile';
}

abstract final class MoreRoutes {
  static const more = '/more';
}

abstract final class UrlRoutes {
  static const url = '/url';
}

abstract final class LocationTrackingRoutes {
  static const liveTracking = '/liveTracking';
}

abstract final class EspProvisioningRoutes {
  static const espBleProvisioning = '/espBleProvisioning';
  static const espSoftApProvisioning = '/espSoftApProvisioning';
}

abstract final class UiUtilsRoutes {
  static const qrCodeScan = '/qrCodeScan';
}

abstract final class VersionRoutes {
  static const updateRequired = '/updateRequired';
}

const noAuthPath = '/api/noauth/qr';
