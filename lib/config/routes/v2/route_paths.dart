// Copyright © 2021-2026 ThingsBoard, Inc.
//
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// No imports on purpose: app code reads paths from here without pulling in the
// page widgets that the route lists in routes_config/routes/ depend on.

abstract final class RootRoutes {
  static const root = '/';
}

class LoginRoutes {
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

class HomeRoutes {
  static const home = '/home';
}

class AlarmRoutes {
  static const alarms = '/alarms';
  static const alarmDetails = '/alarmDetails';
}

class DeviceRoutes {
  static const devices = '/devices';
  static const devicesPage = '/devicesPage';
  static const deviceList = '/deviceList';
  static const device = '/device';
}

class DashboardRoutes {
  static const dashboards = '/dashboards';
  static const dashboard = '/dashboard';
  static const fullscreenDashboard = '/fullscreenDashboard';
}

class AssetRoutes {
  static const assets = '/assets';
  static const asset = '/asset';
}

class CustomerRoutes {
  static const customers = '/customers';
  static const customer = '/customer';
}

class TenantRoutes {
  static const tenants = '/tenants';
  static const tenant = '/tenant';
}

class AuditLogRoutes {
  static const auditLogs = '/auditLogs';
  static const auditLogDetais = '/auditLogDetails';
}

class NotificationRoutes {
  static const notifications = '/notifications';
}

class ProfileRoutes {
  static const profile = '/profile';
  static const changePassword = '/changePassword';
  static const editeProfile = '/edit';
  static const fullscreenProfile = '$profile?fullscreen=true';
}

class MoreRoutes {
  static const more = '/more';
}

class UrlRoutes {
  static const url = '/url';
}

class LocationTrackingRoutes {
  static const liveTracking = '/liveTracking';
}

class EspProvisioningRoutes {
  static const espBleProvisioning = '/espBleProvisioning';
  static const espSoftApProvisioning = '/espSoftApProvisioning';
}

class UiUtilsRoutes {
  static const qrCodeScan = '/qrCodeScan';
}

class VersionRoutes {
  static const updateRequired = '/updateRequired';
}

const noAuthPath = '/api/noauth/qr';
