// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class STh extends S {
  STh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'ThingsBoard';

  @override
  String get home => 'หน้าหลัก';

  @override
  String devices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อุปกรณ์',
      one: 'อุปกรณ์',
    );
    return '$_temp0';
  }

  @override
  String get more => 'เพิ่มเติม';

  @override
  String get customers => 'ลูกค้า';

  @override
  String get assets => 'สินทรัพย์';

  @override
  String get tenants => 'ผู้เช่า';

  @override
  String get auditLogs => 'บันทึกการตรวจสอบ';

  @override
  String get noCustomersFound => 'ไม่พบลูกค้า';

  @override
  String get noAssetsFound => 'ไม่พบสินทรัพย์';

  @override
  String get noTenantsFound => 'ไม่พบผู้เช่า';

  @override
  String get noDevicesFound => 'ไม่พบอุปกรณ์';

  @override
  String get noAuditLogsFound => 'ไม่พบบันทึกการตรวจสอบ';

  @override
  String get logout => 'ออกจากระบบ';

  @override
  String get login => 'เข้าสู่ระบบ';

  @override
  String get loginToYourAccount => 'เข้าสู่ระบบบัญชีของคุณ';

  @override
  String get email => 'อีเมล';

  @override
  String get emailInvalidText => 'รูปแบบอีเมลไม่ถูกต้อง';

  @override
  String get username => 'ชื่อผู้ใช้';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get passwordForgotText => 'ลืมรหัสผ่าน?';

  @override
  String get passwordReset => 'รีเซ็ตรหัสผ่าน';

  @override
  String get passwordResetText =>
      'ป้อนอีเมลที่เชื่อมโยงกับบัญชีของคุณ แล้วเราจะส่งอีเมลพร้อมลิงก์รีเซ็ตรหัสผ่านให้คุณ';

  @override
  String get requestPasswordReset => 'ขอรีเซ็ตรหัสผ่าน';

  @override
  String get emailVersificationSuccessfullySentNotification =>
      'ส่งลิงก์ยืนยันอีเมลเรียบร้อยแล้ว!';

  @override
  String get or => 'หรือ';

  @override
  String get no => 'ไม่';

  @override
  String get yes => 'ใช่';

  @override
  String get title => 'ชื่อเรื่อง';

  @override
  String get country => 'ประเทศ';

  @override
  String get city => 'เมือง';

  @override
  String get stateOrProvince => 'รัฐ / จังหวัด';

  @override
  String get postalCode => 'รหัสไปรษณีย์';

  @override
  String get address => 'ที่อยู่';

  @override
  String get address2 => 'ที่อยู่ 2';

  @override
  String get phone => 'โทรศัพท์';

  @override
  String get alarmClearTitle => 'เคลียร์สัญญาณเตือน';

  @override
  String get alarmClearText => 'คุณแน่ใจหรือไม่ว่าต้องการเคลียร์สัญญาณเตือน?';

  @override
  String get alarmAcknowledgeTitle => 'รับทราบสัญญาณเตือน';

  @override
  String get alarmAcknowledgeText =>
      'คุณแน่ใจหรือไม่ว่าต้องการรับทราบสัญญาณเตือน?';

  @override
  String get assetName => 'ชื่อสินทรัพย์';

  @override
  String get type => 'ประเภท';

  @override
  String get label => 'ป้ายชื่อ';

  @override
  String get auditLogDetails => 'รายละเอียดบันทึกการตรวจสอบ';

  @override
  String get customerDetails => 'รายละเอียดลูกค้า';

  @override
  String get assetDetails => 'รายละเอียดสินทรัพย์';

  @override
  String get tenantDetails => 'รายละเอียดผู้เช่า';

  @override
  String get entityType => 'ประเภทเอนทิตี';

  @override
  String get actionData => 'ข้อมูลการกระทำ';

  @override
  String get failureDetails => 'รายละเอียดความล้มเหลว';

  @override
  String get allDevices => 'อุปกรณ์ทั้งหมด';

  @override
  String get active => 'ใช้งานอยู่';

  @override
  String get inactive => 'ไม่ได้ใช้งาน';

  @override
  String get deviceActive => 'ใช้งานอยู่';

  @override
  String get deviceInactive => 'ไม่ได้ใช้งาน';

  @override
  String get activeDevices => 'ใช้งานอยู่';

  @override
  String get inactiveDevices => 'ไม่ได้ใช้งาน';

  @override
  String get alarmStatusActiveAcknowledged => 'ทำงานอยู่ รับทราบแล้ว';

  @override
  String get alarmStatusActiveUnacknowledged => 'ทำงานอยู่ ยังไม่รับทราบ';

  @override
  String get alarmStatusClearedAcknowledged => 'เคลียร์แล้ว รับทราบแล้ว';

  @override
  String get alarmStatusClearedUnacknowledged => 'เคลียร์แล้ว ยังไม่รับทราบ';

  @override
  String get alarmStatusFilterActive => 'ทำงานอยู่';

  @override
  String get systemAdministrator => 'ผู้ดูแลระบบ';

  @override
  String get tenantAdministrator => 'ผู้ดูแลระบบของผู้เช่า';

  @override
  String get customer => 'ลูกค้า';

  @override
  String get changePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get currentPasswordRequireText => 'จำเป็นต้องระบุรหัสผ่านปัจจุบัน';

  @override
  String get currentPassword => 'รหัสผ่านปัจจุบัน';

  @override
  String get newPasswordRequireText => 'จำเป็นต้องระบุรหัสผ่านใหม่';

  @override
  String get newPassword => 'รหัสผ่านใหม่';

  @override
  String get newPassword2RequireText => 'จำเป็นต้องระบุรหัสผ่านใหม่อีกครั้ง';

  @override
  String get newPassword2 => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get passwordErrorNotification => 'รหัสผ่านที่ป้อนต้องตรงกัน!';

  @override
  String get profileSuccessNotification => 'อัปเดตโปรไฟล์เรียบร้อยแล้ว';

  @override
  String get passwordSuccessNotification => 'เปลี่ยนรหัสผ่านเรียบร้อยแล้ว';

  @override
  String get notImplemented => 'ยังไม่พร้อมใช้งาน!';

  @override
  String get listIsEmptyText => 'ขณะนี้รายการว่างเปล่า';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get verifyYourIdentity => 'ยืนยันตัวตนของคุณ';

  @override
  String get continueText => 'ดำเนินการต่อ';

  @override
  String get resendCode => 'ส่งรหัสอีกครั้ง';

  @override
  String resendCodeWait(num time) {
    String _temp0 = intl.Intl.pluralLogic(
      time,
      locale: localeName,
      other: '$time วินาที',
    );
    return 'ส่งรหัสอีกครั้งใน $_temp0';
  }

  @override
  String get totpAuthDescription =>
      'กรุณาป้อนรหัสความปลอดภัยจากแอปพลิเคชันยืนยันตัวตนของคุณ';

  @override
  String smsAuthDescription(Object contact) {
    return 'ส่งรหัสความปลอดภัยไปยังโทรศัพท์ของคุณที่ $contact แล้ว';
  }

  @override
  String emailAuthDescription(Object contact) {
    return 'ส่งรหัสความปลอดภัยไปยังอีเมลของคุณที่ $contact แล้ว';
  }

  @override
  String get backupCodeAuthDescription => 'กรุณาป้อนรหัสสำรองของคุณหนึ่งรหัส';

  @override
  String get toptAuthPlaceholder => 'รหัส';

  @override
  String get smsAuthPlaceholder => 'รหัส SMS';

  @override
  String get emailAuthPlaceholder => 'รหัสอีเมล';

  @override
  String get backupCodeAuthPlaceholder => 'รหัสสำรอง';

  @override
  String get verificationCodeIncorrect => 'รหัสยืนยันไม่ถูกต้อง';

  @override
  String get verificationCodeManyRequest => 'มีคำขอตรวจสอบรหัสยืนยันมากเกินไป';

  @override
  String get tryAnotherWay => 'ลองวิธีอื่น';

  @override
  String get selectWayToVerify => 'เลือกวิธียืนยันตัวตน';

  @override
  String get mfaProviderTopt => 'แอปพลิเคชันยืนยันตัวตน';

  @override
  String get mfaProviderSms => 'SMS';

  @override
  String get mfaProviderEmail => 'อีเมล';

  @override
  String get mfaProviderBackupCode => 'รหัสสำรอง';

  @override
  String get newUserText => 'ผู้ใช้ใหม่?';

  @override
  String get createAccount => 'สร้างบัญชี';

  @override
  String get emailVerification => 'การยืนยันอีเมล';

  @override
  String get emailVerificationSentText =>
      'ระบบได้ส่งอีเมลพร้อมรายละเอียดการยืนยันไปยังที่อยู่อีเมลที่ระบุ ';

  @override
  String get emailVerificationInstructionsText =>
      'กรุณาทำตามคำแนะนำในอีเมลเพื่อลงทะเบียนให้เสร็จสมบูรณ์ หมายเหตุ: หากคุณยังไม่ได้รับอีเมลสักระยะหนึ่ง กรุณาตรวจสอบโฟลเดอร์ \'สแปม\' หรือลองส่งอีเมลอีกครั้งโดยคลิกปุ่ม \'ส่งอีกครั้ง\'';

  @override
  String get resend => 'ส่งอีกครั้ง';

  @override
  String get activatingAccount => 'กำลังเปิดใช้งานบัญชี...';

  @override
  String get accountActivated => 'เปิดใช้งานบัญชีสำเร็จแล้ว!';

  @override
  String get emailVerified => 'ยืนยันอีเมลแล้ว';

  @override
  String get activatingAccountText =>
      'กำลังเปิดใช้งานบัญชีของคุณ\nกรุณารอสักครู่...';

  @override
  String accountActivatedText(Object appTitle) {
    return 'ยินดีด้วย!\nบัญชี $appTitle ของคุณได้รับการเปิดใช้งานแล้ว\nตอนนี้คุณสามารถเข้าสู่ระบบพื้นที่ $appTitle ของคุณได้แล้ว';
  }

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get accept => 'ยอมรับ';

  @override
  String get termsOfUse => 'ข้อกำหนดการใช้งาน';

  @override
  String get firstName => 'ชื่อ';

  @override
  String get lastName => 'นามสกุล';

  @override
  String get imNotARobot => 'ฉันไม่ใช่โปรแกรมอัตโนมัติ';

  @override
  String get signUp => 'ลงทะเบียน';

  @override
  String get alreadyHaveAnAccount => 'มีบัญชีอยู่แล้วใช่หรือไม่?';

  @override
  String get signIn => 'เข้าสู่ระบบ';

  @override
  String get inactiveUserAlreadyExists =>
      'มีผู้ใช้ที่ยังไม่ได้เปิดใช้งานอยู่แล้ว';

  @override
  String get inactiveUserAlreadyExistsMessage =>
      'มีผู้ใช้ที่ลงทะเบียนด้วยที่อยู่อีเมลที่ยังไม่ได้ยืนยันอยู่แล้ว\nคลิกปุ่ม \'ส่งอีกครั้ง\' หากคุณต้องการส่งอีเมลยืนยันอีกครั้ง';

  @override
  String get assignee => 'ผู้รับมอบหมาย';

  @override
  String get alarmTypes => 'ประเภทสัญญาณเตือน';

  @override
  String get details => 'รายละเอียด';

  @override
  String get status => 'สถานะ';

  @override
  String get severity => 'ระดับความรุนแรง';

  @override
  String get originator => 'ต้นทาง';

  @override
  String get startTime => 'เวลาเริ่มต้น';

  @override
  String get duration => 'ระยะเวลา';

  @override
  String durationDays(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value วัน',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value นาที',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value วินาที',
    );
    return '$_temp0';
  }

  @override
  String get viewDashboard => 'ดูแดชบอร์ด';

  @override
  String get activity => 'กิจกรรม';

  @override
  String get addCommentMessage => 'เพิ่มความคิดเห็น...';

  @override
  String get clear => 'เคลียร์';

  @override
  String get acknowledge => 'รับทราบ';

  @override
  String get edit => 'แก้ไข';

  @override
  String get editProfile => 'แก้ไขโปรไฟล์';

  @override
  String get delete => 'ลบ';

  @override
  String get edited => 'แก้ไขแล้ว';

  @override
  String get deleteComment => 'ลบความคิดเห็น';

  @override
  String get areYouSure => 'คุณแน่ใจหรือไม่?';

  @override
  String get noResultsFound => 'ไม่พบผลลัพธ์';

  @override
  String get tryRefiningYourQuery => 'กรุณาลองปรับคำค้นหา';

  @override
  String get failedToLoadTheList => 'โหลดรายการไม่สำเร็จ';

  @override
  String get tryRefreshing => 'กรุณาลองรีเฟรช';

  @override
  String get refresh => 'รีเฟรช';

  @override
  String get users => 'ผู้ใช้';

  @override
  String get unassigned => 'ยังไม่ได้มอบหมาย';

  @override
  String get failedToLoadAlarmDetails => 'โหลดรายละเอียดสัญญาณเตือนไม่สำเร็จ';

  @override
  String get somethingWentWrong => 'เกิดข้อผิดพลาดบางอย่าง';

  @override
  String get chooseRegion => 'เลือกภูมิภาค';

  @override
  String get regions => 'ภูมิภาค';

  @override
  String get selectRegion => 'เลือกภูมิภาค';

  @override
  String get northAmerica => 'อเมริกาเหนือ';

  @override
  String get europe => 'ยุโรป';

  @override
  String get northAmericaRegionShort => 'เวอร์จิเนียเหนือ';

  @override
  String get europeRegionShort => 'แฟรงก์เฟิร์ต';

  @override
  String get deviceList => 'รายการอุปกรณ์';

  @override
  String dashboards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แดชบอร์ด',
      one: 'แดชบอร์ด',
    );
    return '$_temp0';
  }

  @override
  String get updateRequired => 'จำเป็นต้องอัปเดต';

  @override
  String updateTo(Object version) {
    return 'อัปเดตเป็น $version';
  }

  @override
  String get next => 'ถัดไป';

  @override
  String get confirmation => 'การยืนยัน';

  @override
  String get wifiPassword => 'รหัสผ่าน Wi-Fi';

  @override
  String wifiHelpMessage(Object deviceName) {
    return 'หากต้องการตั้งค่าอุปกรณ์ $deviceName ของคุณต่อ กรุณาระบุข้อมูลประจำตัวของเครือข่ายของคุณ';
  }

  @override
  String wifiPasswordMessage(Object network) {
    return 'ป้อนรหัสผ่านสำหรับ $network';
  }

  @override
  String permissionsNotEnoughMessage(Object permissions) {
    return 'คุณไม่มีสิทธิ์ \"$permissions\" เพียงพอที่จะดำเนินการต่อ กรุณาให้สิทธิ์ที่จำเป็นแล้วแตะ \"ลองอีกครั้ง\"';
  }

  @override
  String get sendingWifiCredentials => 'กำลังส่งข้อมูลประจำตัว Wi-Fi';

  @override
  String get confirmingWifiConnection => 'กำลังยืนยันการเชื่อมต่อ Wi-Fi';

  @override
  String get provisionedSuccessfully => 'จัดเตรียมอุปกรณ์สำเร็จแล้ว';

  @override
  String get returnToDashboard => 'กลับไปที่แดชบอร์ด';

  @override
  String cannotEstablishSession(Object deviceName) {
    return 'ไม่สามารถสร้างเซสชันกับอุปกรณ์ $deviceName ได้ กรุณาลองอีกครั้ง';
  }

  @override
  String get claimingDevice => 'กำลังอ้างสิทธิ์อุปกรณ์';

  @override
  String get claimingMessageSuccess => 'อ้างสิทธิ์อุปกรณ์\nสำเร็จแล้ว';

  @override
  String openAppSettingsToGrantPermissionMessage(Object permissions) {
    return 'คุณไม่มีสิทธิ์ \"$permissions\" เพียงพอที่จะดำเนินการต่อ กรุณาเปิดการตั้งค่าแอปพลิเคชัน ให้สิทธิ์ แล้วแตะ \"ลองอีกครั้ง\"';
  }

  @override
  String get scanACode => 'สแกนโค้ด';

  @override
  String get allowAccess => 'อนุญาตการเข้าถึง';

  @override
  String get toggleCamera => 'สลับกล้อง';

  @override
  String get toggleFlash => 'เปิด/ปิดแฟลช';

  @override
  String get unableToUseCamera => 'ไม่สามารถใช้กล้องได้';

  @override
  String get openSettingsAndGrantAccessToCameraToContinue =>
      'เปิดการตั้งค่าและอนุญาตให้เข้าถึงกล้องเพื่อดำเนินการต่อ';

  @override
  String get notFound => 'ไม่พบ';

  @override
  String routeNotDefined(Object name) {
    return 'ไม่ได้กำหนดเส้นทาง: $name';
  }

  @override
  String get loginWith => 'เข้าสู่ระบบด้วย';

  @override
  String get scanQrCode => 'สแกนรหัส QR';

  @override
  String get searchResults => 'ผลการค้นหา';

  @override
  String get viewAll => 'ดูทั้งหมด';

  @override
  String get requestedEntityDoesNotExists => 'เอนทิตีที่ร้องขอไม่มีอยู่';

  @override
  String get noAlarmsFound => 'ไม่พบสัญญาณเตือน';

  @override
  String get filters => 'ตัวกรอง';

  @override
  String get alarmStatusList => 'รายการสถานะสัญญาณเตือน';

  @override
  String get alarmSeverityList => 'รายการระดับความรุนแรงของสัญญาณเตือน';

  @override
  String get cleared => 'เคลียร์แล้ว';

  @override
  String get acknowledged => 'รับทราบแล้ว';

  @override
  String get unacknowledged => 'ยังไม่รับทราบ';

  @override
  String get critical => 'วิกฤต';

  @override
  String get major => 'รุนแรง';

  @override
  String get minor => 'เล็กน้อย';

  @override
  String get warning => 'คำเตือน';

  @override
  String get indeterminate => 'ไม่แน่ชัด';

  @override
  String searchUsers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ค้นหาผู้ใช้',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get update => 'อัปเดต';

  @override
  String get alarmTypeList => 'รายการประเภทสัญญาณเตือน';

  @override
  String get anyType => 'ทุกประเภท';

  @override
  String get plusAlarmType => '+ ประเภทสัญญาณเตือน';

  @override
  String get all => 'ทั้งหมด';

  @override
  String get allNotifications => 'ทั้งหมด';

  @override
  String get unread => 'ยังไม่ได้อ่าน';

  @override
  String get close => 'ปิด';

  @override
  String get fatalError => 'ข้อผิดพลาดร้ายแรง';

  @override
  String get unknownError => 'ข้อผิดพลาดที่ไม่รู้จัก';

  @override
  String get sessionExpired => 'เซสชันหมดอายุแล้ว';

  @override
  String get fatalApplicationErrorOccurred =>
      'เกิดข้อผิดพลาดร้ายแรงของแอปพลิเคชัน:';

  @override
  String get connectionError => 'ข้อผิดพลาดในการเชื่อมต่อ';

  @override
  String get failedToConnectToServer => 'เชื่อมต่อเซิร์ฟเวอร์ไม่สำเร็จ';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get mobileDashboardShouldBeConfiguredInDeviceProfile =>
      'ควรกำหนดค่าแดชบอร์ดมือถือในโปรไฟล์อุปกรณ์!';

  @override
  String get openWifiSettings => 'เปิดการตั้งค่า Wi-Fi';

  @override
  String get connectToTheWifiYouUsuallyUse =>
      'เชื่อมต่อกับ Wi-Fi ที่คุณใช้เป็นประจำ';

  @override
  String get returnToTheAppAndTapReadyButton =>
      'กลับไปที่แอปพลิเคชันแล้วแตะปุ่มพร้อม';

  @override
  String get pleaseFollowTheNextStepsToReconnectnyourPhoneToYour =>
      'กรุณาทำตามขั้นตอนต่อไปนี้เพื่อเชื่อมต่อ\nโทรศัพท์ของคุณกลับไปยัง Wi-Fi ที่ใช้เป็นประจำ';

  @override
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator =>
      'ยังไม่ได้กำหนดค่าการแจ้งเตือนแบบพุช\nกรุณาติดต่อผู้ดูแลระบบของคุณ';

  @override
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase =>
      'ยังไม่ได้กำหนดค่า Firebase\n กรุณาดูเอกสารอย่างเป็นทางการของ Firebase เพื่อ\n ดูคำแนะนำเกี่ยวกับวิธีการกำหนดค่า';

  @override
  String get markAllAsRead => 'ทำเครื่องหมายทั้งหมดว่าอ่านแล้ว';

  @override
  String get profile => 'โปรไฟล์';

  @override
  String cantLaunchUrlLink(String link) {
    return 'ไม่สามารถเปิด URL: $link';
  }

  @override
  String get noDashboardsFound => 'ไม่พบแดชบอร์ด';

  @override
  String get openAppSettings => 'เปิดการตั้งค่าแอปพลิเคชัน';

  @override
  String get connectingToDevice => 'กำลังเชื่อมต่อกับอุปกรณ์';

  @override
  String get connectToDevice => 'เชื่อมต่อกับอุปกรณ์';

  @override
  String get selectWifiNetwork => 'เลือกเครือข่าย Wi-Fi';

  @override
  String get deviceProvisioning => 'การจัดเตรียมอุปกรณ์';

  @override
  String get permissions => 'สิทธิ์';

  @override
  String get unableConnectToDevice => 'ไม่สามารถเชื่อมต่อกับอุปกรณ์ได้';

  @override
  String get deviceNotAbleToFindWifiNearby =>
      'อุปกรณ์ไม่พบ Wi-Fi ในบริเวณใกล้เคียง';

  @override
  String connectionToTheWifiNetworkFailednpleaseEnsureThatYour(Object name) {
    return 'เชื่อมต่อกับเครือข่าย Wi-Fi $name ไม่สำเร็จ\nกรุณาตรวจสอบว่าโทรศัพท์ของคุณเชื่อมต่อกับเครือข่าย Wi-Fi ของอุปกรณ์แล้ว และได้เปิดใช้งานการเข้าถึงเครือข่ายภายในสำหรับแอปพลิเคชันนี้ในการตั้งค่าโทรศัพท์ของคุณ';
  }

  @override
  String unableConnectToWifiBecauseNetworksWasntFoundByDevice(Object name) {
    return 'ไม่สามารถเชื่อมต่อกับ Wi-Fi ได้ เนื่องจากอุปกรณ์ $name ไม่พบเครือข่าย';
  }

  @override
  String get pleaseFollowTheNextStepsToConnectYourPhoneTo =>
      'กรุณาทำตามขั้นตอนต่อไปนี้เพื่อเชื่อมต่อโทรศัพท์ของคุณกับอุปกรณ์';

  @override
  String connectToWifiSimilarToWifiname(Object wifiName) {
    return 'เชื่อมต่อกับ Wi-Fi ที่คล้ายกับ $wifiName';
  }

  @override
  String get ready => 'พร้อม';

  @override
  String get exitDeviceProvisioning => 'ออกจากการจัดเตรียมอุปกรณ์';

  @override
  String get noNotificationsFound => 'ไม่พบการแจ้งเตือน';

  @override
  String get markAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get url => 'URL';

  @override
  String get pleaseScanQrCodeOnYourDevice => 'กรุณาสแกนรหัส QR บนอุปกรณ์ของคุณ';

  @override
  String get search => 'ค้นหา';

  @override
  String get tenant => 'ผู้เช่า';

  @override
  String get tenantProfile => 'โปรไฟล์ผู้เช่า';

  @override
  String get user => 'ผู้ใช้';

  @override
  String get asset => 'สินทรัพย์';

  @override
  String get deviceProfile => 'โปรไฟล์อุปกรณ์';

  @override
  String get assetProfile => 'โปรไฟล์สินทรัพย์';

  @override
  String alarms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สัญญาณเตือน',
      one: 'สัญญาณเตือน',
    );
    return '$_temp0';
  }

  @override
  String get ruleChain => 'ห่วงโซ่กฎ';

  @override
  String get ruleNode => 'โหนดกฎ';

  @override
  String get edge => 'Edge';

  @override
  String get entityView => 'มุมมองเอนทิตี';

  @override
  String get widgetsBundle => 'ชุดวิดเจ็ต';

  @override
  String get widgetType => 'ประเภทวิดเจ็ต';

  @override
  String get apiUsageState => 'สถานะการใช้งาน API';

  @override
  String get tbResource => 'ทรัพยากร';

  @override
  String get otaPackage => 'แพ็กเกจ OTA';

  @override
  String get rpc => 'RPC';

  @override
  String get queue => 'คิว';

  @override
  String get notificationTarget => 'ผู้รับการแจ้งเตือน';

  @override
  String get notificationTemplate => 'เทมเพลตการแจ้งเตือน';

  @override
  String get notificationRequest => 'คำขอการแจ้งเตือน';

  @override
  String notifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'การแจ้งเตือน',
      one: 'การแจ้งเตือน',
    );
    return '$_temp0';
  }

  @override
  String get notificationRule => 'กฎการแจ้งเตือน';

  @override
  String get entityGroup => 'กลุ่มเอนทิตี';

  @override
  String get converter => 'ตัวแปลง';

  @override
  String get integration => 'การผสานรวม';

  @override
  String get schedulerEvent => 'เหตุการณ์ของตัวกำหนดเวลา';

  @override
  String get blobEntity => 'เอนทิตี Blob';

  @override
  String get role => 'บทบาท';

  @override
  String get groupPermission => 'สิทธิ์ของกลุ่ม';

  @override
  String get actionStatusSuccess => 'สำเร็จ';

  @override
  String get actionStatusFailure => 'ล้มเหลว';

  @override
  String get actionTypeAdded => 'เพิ่มแล้ว';

  @override
  String get actionTypeDeleted => 'ลบแล้ว';

  @override
  String get actionTypeUpdated => 'อัปเดตแล้ว';

  @override
  String get actionTypeAttributesUpdated => 'อัปเดตแอตทริบิวต์แล้ว';

  @override
  String get actionTypeAttributesDeleted => 'ลบแอตทริบิวต์แล้ว';

  @override
  String get actionTypeRpcCall => 'การเรียก RPC';

  @override
  String get actionTypeCredentialsUpdated => 'อัปเดตข้อมูลประจำตัวแล้ว';

  @override
  String get actionTypeAssignedToCustomer => 'มอบหมายให้ลูกค้าแล้ว';

  @override
  String get actionTypeUnassignedFromCustomer =>
      'ยกเลิกการมอบหมายจากลูกค้าแล้ว';

  @override
  String get actionTypeActivated => 'เปิดใช้งานแล้ว';

  @override
  String get actionTypeSuspended => 'ระงับแล้ว';

  @override
  String get actionTypeCredentialsRead => 'อ่านข้อมูลประจำตัวแล้ว';

  @override
  String get actionTypeAttributesRead => 'อ่านแอตทริบิวต์แล้ว';

  @override
  String get actionTypeRelationAddOrUpdate => 'อัปเดตความสัมพันธ์แล้ว';

  @override
  String get actionTypeRelationDeleted => 'ลบความสัมพันธ์แล้ว';

  @override
  String get actionTypeRelationsDeleted => 'ลบความสัมพันธ์ทั้งหมดแล้ว';

  @override
  String get actionTypeAlarmAck => 'รับทราบสัญญาณเตือนแล้ว';

  @override
  String get actionTypeAlarmClear => 'เคลียร์สัญญาณเตือนแล้ว';

  @override
  String get actionTypeAlarmDelete => 'ลบสัญญาณเตือนแล้ว';

  @override
  String get actionTypeAlarmAssigned => 'มอบหมายสัญญาณเตือนแล้ว';

  @override
  String get actionTypeAlarmUnassigned => 'ยกเลิกการมอบหมายสัญญาณเตือนแล้ว';

  @override
  String get actionTypeLogin => 'เข้าสู่ระบบ';

  @override
  String get actionTypeLogout => 'ออกจากระบบ';

  @override
  String get actionTypeLockout => 'ล็อกบัญชีแล้ว';

  @override
  String get actionTypeAssignedFromTenant => 'มอบหมายจากผู้เช่าแล้ว';

  @override
  String get actionTypeAssignedToTenant => 'มอบหมายให้ผู้เช่าแล้ว';

  @override
  String get actionTypeProvisionSuccess => 'จัดเตรียมอุปกรณ์แล้ว';

  @override
  String get actionTypeProvisionFailure => 'การจัดเตรียมอุปกรณ์ล้มเหลว';

  @override
  String get actionTypeTimeseriesUpdated => 'อัปเดตเทเลเมทรีแล้ว';

  @override
  String get actionTypeTimeseriesDeleted => 'ลบเทเลเมทรีแล้ว';

  @override
  String get actionTypeAssignedToEdge => 'มอบหมายให้ Edge แล้ว';

  @override
  String get actionTypeUnassignedFromEdge => 'ยกเลิกการมอบหมายจาก Edge แล้ว';

  @override
  String get actionTypeAddedComment => 'เพิ่มความคิดเห็นแล้ว';

  @override
  String get actionTypeUpdatedComment => 'อัปเดตความคิดเห็นแล้ว';

  @override
  String get actionTypeDeletedComment => 'ลบความคิดเห็นแล้ว';

  @override
  String get actionTypeSmsSent => 'ส่ง SMS แล้ว';

  @override
  String get actionTypeAddedToEntityGroup => 'เพิ่มลงในกลุ่มเอนทิตีแล้ว';

  @override
  String get actionTypeRemovedFromEntityGroup => 'เอาออกจากกลุ่มเอนทิตีแล้ว';

  @override
  String get actionTypeRestApiRuleEngineCall => 'การเรียกเอนจินกฎผ่าน REST API';

  @override
  String get actionTypeMadePublic => 'ทำให้เป็นสาธารณะแล้ว';

  @override
  String get actionTypeMadePrivate => 'ทำให้เป็นส่วนตัวแล้ว';

  @override
  String get actionTypeChangeOwner => 'เปลี่ยนเจ้าของแล้ว';

  @override
  String get youDontHavePermissionsToPerformThisOperation =>
      'คุณไม่มีสิทธิ์ดำเนินการนี้!';

  @override
  String get itLooksLikeYourPermissionsArentSufficientToCompleteThis =>
      'ดูเหมือนว่าสิทธิ์ของคุณไม่เพียงพอที่จะดำเนินการนี้ให้เสร็จสมบูรณ์';

  @override
  String fieldIsRequired(String field) {
    return 'จำเป็นต้องระบุ $field';
  }

  @override
  String get no2faProvidersFound => 'ไม่พบผู้ให้บริการ 2FA';

  @override
  String get pleaseContactYourSystemAdministrator =>
      'กรุณาติดต่อผู้ดูแลระบบของคุณ';

  @override
  String errorOccured(Object e) {
    return 'เกิดข้อผิดพลาด: $e';
  }

  @override
  String get unsavedChanges => 'การเปลี่ยนแปลงที่ยังไม่ได้บันทึก';

  @override
  String get youHaveUnsavedChangesAreYouSureYouWantTo =>
      'คุณมีการเปลี่ยนแปลงที่ยังไม่ได้บันทึก คุณแน่ใจหรือไม่ว่าต้องการออกจากหน้านี้?';

  @override
  String get deleteAccount => 'ลบบัญชี';

  @override
  String accountDeletionDialogBody(Object authority) {
    return 'คุณแน่ใจหรือไม่? คุณกำลังจะลบบัญชี $authority ของคุณ';
  }

  @override
  String get language => 'ภาษา';

  @override
  String get metricUnitSystem => 'เมตริก';

  @override
  String get imperialUnitSystem => 'อิมพีเรียล';

  @override
  String get hybridUnitSystem => 'ไฮบริด';

  @override
  String get autoUnitSystem => 'อัตโนมัติ';

  @override
  String get languageAuto => 'อัตโนมัติ';

  @override
  String get unitSystem => 'ระบบหน่วย';

  @override
  String get selectCountry => 'เลือกประเทศ';

  @override
  String get hideHomeDashboardToolbar => 'ซ่อนแถบเครื่องมือแดชบอร์ดหน้าหลัก';

  @override
  String get phoneNumberHelperText =>
      'หมายเลขโทรศัพท์ในรูปแบบ E.164 เช่น +1201550123';

  @override
  String get homeDashboard => 'แดชบอร์ดหน้าหลัก';

  @override
  String get security => 'ความปลอดภัย';

  @override
  String get twofactorAuthentication => 'การยืนยันตัวตนโดยใช้สองปัจจัย';

  @override
  String get verificationRequired => 'จำเป็นต้องยืนยันตัวตน';

  @override
  String get twofactorAuthenticationIsRequired =>
      'จำเป็นต้องใช้การยืนยันตัวตนโดยใช้สองปัจจัย';

  @override
  String get setUpAVerificationMethodToContinueWithYourLogin =>
      'ตั้งค่าวิธีการยืนยันตัวตนเพื่อดำเนินการเข้าสู่ระบบต่อ';

  @override
  String get setUpAVerificationMethod => 'ตั้งค่าวิธีการยืนยันตัวตน';

  @override
  String get totpSetupSuccessDescription =>
      'ในการเข้าสู่ระบบครั้งถัดไป คุณจะต้องระบุรหัสการยืนยันตัวตนโดยใช้สองปัจจัย';

  @override
  String get smsSetupSuccessDescription =>
      'ในการเข้าสู่ระบบครั้งถัดไป ระบบจะขอให้คุณป้อนรหัสความปลอดภัยที่จะส่งไปยังหมายเลขโทรศัพท์';

  @override
  String get emailSetupSuccessDescription =>
      'ในการเข้าสู่ระบบครั้งถัดไป ระบบจะขอให้คุณป้อนรหัสความปลอดภัยที่จะส่งไปยังที่อยู่อีเมลของคุณ';

  @override
  String get backupCodeSetupSuccessDescription =>
      'ในการเข้าสู่ระบบครั้งถัดไป คุณจะสามารถใช้รหัสสำรองเพื่อผ่านการยืนยันตัวตนโดยใช้สองปัจจัยได้';

  @override
  String get loginToApp => 'เข้าสู่ระบบแอปพลิเคชัน';

  @override
  String get goBack => 'ย้อนกลับ';

  @override
  String get done => 'เสร็จสิ้น';

  @override
  String get thisWillMakeYourAccountLessSecure =>
      'การดำเนินการนี้จะทำให้บัญชีของคุณมีความปลอดภัยน้อยลง';

  @override
  String areYouSureYouWantToDeactivate(Object providerName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการปิดใช้งาน $providerName?';
  }

  @override
  String get yesDeactivate => 'ใช่ ปิดใช้งาน';

  @override
  String get enterAnEmailToUseAsYourAuthenticator =>
      'ป้อนอีเมลที่จะใช้เป็นตัวยืนยันตัวตนของคุณ';

  @override
  String get enterAPhoneNumberToUseAsYourAuthenticator =>
      'ป้อนหมายเลขโทรศัพท์ที่จะใช้เป็นตัวยืนยันตัวตนของคุณ';

  @override
  String get sendCode => 'ส่งรหัส';

  @override
  String get copy => 'คัดลอก';

  @override
  String get copiedToClipboard => 'คัดลอกไปยังคลิปบอร์ดแล้ว';

  @override
  String get enter6digitsKeyFromYourAppHere => 'ป้อนรหัส 6 หลักที่นี่';

  @override
  String digitsCode(int count) {
    return 'รหัส $count หลัก';
  }

  @override
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode =>
      'คัดลอกคีย์ 32 อักขระไปยังแอปพลิเคชันยืนยันตัวตนของคุณ หรือสแกนรหัส QR ด้านล่าง';

  @override
  String get applyChanges => 'ใช้การเปลี่ยนแปลง';

  @override
  String get discardChanges => 'ละทิ้งการเปลี่ยนแปลง';

  @override
  String get yesDiscard => 'ใช่ ละทิ้ง';

  @override
  String get thisActionCannotBeUndone => 'การกระทำนี้ไม่สามารถเลิกทำได้';

  @override
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou =>
      'การยืนยันตัวตนโดยใช้สองปัจจัยช่วยปกป้องบัญชีของคุณจากการเข้าถึงโดยไม่ได้รับอนุญาต คุณเพียงแค่ป้อนรหัสความปลอดภัยเมื่อเข้าสู่ระบบ';

  @override
  String get calculatedField => 'ฟิลด์คำนวณ';

  @override
  String get apiKey => 'คีย์ API';

  @override
  String get aiModel => 'โมเดล AI';

  @override
  String get adminSettings => 'การตั้งค่าผู้ดูแลระบบ';

  @override
  String get job => 'งาน';

  @override
  String get mobileAppBundle => 'ชุดแอปมือถือ';

  @override
  String get mobileApp => 'แอปพลิเคชันมือถือ';

  @override
  String get domain => 'โดเมน';

  @override
  String get oauth2Client => 'ไคลเอ็นต์ OAuth 2.0';

  @override
  String get queueStats => 'สถิติคิว';

  @override
  String get phoneIsRequired => 'จำเป็นต้องระบุหมายเลขโทรศัพท์';

  @override
  String get phoneIsInvalid => 'หมายเลขโทรศัพท์ไม่ถูกต้อง';

  @override
  String get postalCodeIsInvalid => 'รหัสไปรษณีย์ไม่ถูกต้อง';

  @override
  String get addVerificationMethod => 'เพิ่มวิธีการยืนยัน';

  @override
  String get imageSavedToGallery =>
      'บันทึกไปยัง \'แกลเลอรีรูปภาพ\' ของแพลตฟอร์มแล้ว';

  @override
  String get failedToSaveImage => 'บันทึกรูปภาพไม่สำเร็จ';

  @override
  String nSelected(int count) {
    return 'เลือกแล้ว $count รายการ';
  }

  @override
  String get selectAll => 'เลือกทั้งหมดที่โหลดแล้ว';

  @override
  String failedToPerformOperation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'การดำเนินการ $count รายการล้มเหลว',
    );
    return '$_temp0';
  }

  @override
  String deleteSelectedNotifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบการแจ้งเตือน $count รายการหรือไม่?',
    );
    return '$_temp0';
  }

  @override
  String markSelectedNotificationsAsRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทำเครื่องหมายการแจ้งเตือน $count รายการว่าอ่านแล้วหรือไม่?',
    );
    return '$_temp0';
  }

  @override
  String gettingDataFromHost(Object host) {
    return 'กำลังรับข้อมูลจากโฮสต์ของคุณ $host';
  }

  @override
  String loggingYouIntoHost(Object host) {
    return 'กำลังนำคุณเข้าสู่ระบบโฮสต์ $host';
  }

  @override
  String switchingToNewHost(Object host) {
    return 'กำลังสลับไปยังโฮสต์ใหม่ $host';
  }

  @override
  String failedToObtainLoginTokenFromHost(Object host) {
    return 'รับโทเค็นการเข้าสู่ระบบจาก $host ไม่สำเร็จ กรุณาสแกนรหัส QR ใหม่';
  }

  @override
  String failedToConnectToHost(Object host) {
    return 'เชื่อมต่อกับ $host ไม่สำเร็จ';
  }

  @override
  String hostIsNotThingsBoard(Object host) {
    return '$host ไม่ใช่เซิร์ฟเวอร์ ThingsBoard';
  }

  @override
  String get qrCodeSessionIsNoLongerValid =>
      'เซสชันของรหัส QR ใช้ไม่ได้อีกต่อไป กรุณารีเฟรชรหัส QR แล้วสแกนอีกครั้ง';

  @override
  String get openThisLinkTitle => 'เปิดลิงก์นี้หรือไม่?';

  @override
  String get linkOpensSignInPage =>
      'ลิงก์นี้จะเปิดหน้าเข้าสู่ระบบของเซิร์ฟเวอร์นี้ คุณจะออกจากระบบเซิร์ฟเวอร์ปัจจุบันของคุณ';

  @override
  String get linkOpensSignInPageOnly =>
      'ลิงก์นี้จะเปิดหน้าเข้าสู่ระบบของเซิร์ฟเวอร์นี้';

  @override
  String linkSignsInAs(Object email) {
    return 'ลิงก์นี้จะนำคุณเข้าสู่ระบบเซิร์ฟเวอร์นี้ในชื่อ $email';
  }

  @override
  String get linkSignsIn => 'ลิงก์นี้จะนำคุณเข้าสู่ระบบเซิร์ฟเวอร์นี้';

  @override
  String get serverConnectionNotSecure =>
      'เซิร์ฟเวอร์นี้ไม่ได้ใช้การเชื่อมต่อที่ปลอดภัย';

  @override
  String get linkToOtherServerNotAllowed =>
      'แอปพลิเคชันนี้ทำงานได้กับเซิร์ฟเวอร์ของตัวเองเท่านั้น จึงไม่สามารถเปิดลิงก์นี้ได้';

  @override
  String get liveTrackingActive => 'การติดตามตำแหน่งแบบเรียลไทม์';

  @override
  String get liveTrackingPaused => 'หยุดการติดตามแบบเรียลไทม์ชั่วคราวแล้ว';

  @override
  String get liveTrackingFixes => 'พิกัด';

  @override
  String get liveTrackingSaved => 'บันทึกแล้ว';

  @override
  String get liveTrackingErrors => 'ข้อผิดพลาด';

  @override
  String liveTrackingCount(String label, int value) {
    return '$label: $value';
  }

  @override
  String get liveTrackingStop => 'หยุด';

  @override
  String get liveTrackingPause => 'หยุดชั่วคราว';

  @override
  String get liveTrackingResume => 'ทำงานต่อ';

  @override
  String get liveTrackingHide => 'ซ่อน';

  @override
  String get liveTrackingSessionTitle => 'การติดตามตำแหน่งแบบเรียลไทม์';

  @override
  String get liveTrackingTarget => 'บันทึกตำแหน่งลงในเอนทิตี';

  @override
  String get liveTrackingDashboard => 'แดชบอร์ด';

  @override
  String get liveTrackingStatus => 'สถานะ';

  @override
  String get liveTrackingStarted => 'เวลาเริ่มต้น';

  @override
  String get liveTrackingLastFix => 'พิกัดล่าสุด';

  @override
  String get liveTrackingLastError => 'ข้อผิดพลาดล่าสุด';

  @override
  String get liveTrackingErrorTargetNotFound =>
      'ไม่สามารถบันทึกลงในเอนทิตีนี้ได้ เนื่องจากเอนทิตีนี้ไม่มีอยู่แล้ว การติดตามยังคงดำเนินต่อไป อัปเดตเป้าหมายในการกระทำของแดชบอร์ด';

  @override
  String get liveTrackingErrorNoConnection =>
      'ไม่มีการเชื่อมต่อกับเซิร์ฟเวอร์ พิกัดเหล่านี้ยังไม่ได้บันทึก การบันทึกจะดำเนินต่อเมื่อคุณกลับมาออนไลน์';

  @override
  String get liveTrackingErrorUnauthorized =>
      'เซสชันของคุณสิ้นสุดแล้ว เข้าสู่ระบบอีกครั้งเพื่อบันทึกตำแหน่งต่อไป';

  @override
  String get liveTrackingErrorSavePermissionDenied =>
      'ไม่สามารถบันทึกลงในเอนทิตีนี้ได้ เนื่องจากคุณไม่มีสิทธิ์ การติดตามยังคงดำเนินต่อไป ขอให้ผู้ดูแลระบบของคุณให้สิทธิ์การเข้าถึง';

  @override
  String get liveTrackingErrorSaveFailed =>
      'บันทึกพิกัดนี้ไปยังเซิร์ฟเวอร์ไม่สำเร็จ ระบบจะลองบันทึกอีกครั้งพร้อมกับพิกัดถัดไป';

  @override
  String get liveTrackingErrorServicesDisabled =>
      'บริการระบุตำแหน่งปิดอยู่บนอุปกรณ์นี้';

  @override
  String get liveTrackingErrorPermissionDenied =>
      'สิทธิ์การเข้าถึงตำแหน่งถูกปฏิเสธ';

  @override
  String get liveTrackingErrorPermissionDeniedForever =>
      'สิทธิ์การเข้าถึงตำแหน่งถูกปฏิเสธอย่างถาวร เปิดใช้งานในการตั้งค่าแอปพลิเคชัน';

  @override
  String get liveTrackingErrorLocation => 'ไม่สามารถระบุพิกัดตำแหน่งได้';

  @override
  String get liveTrackingMenuTitle => 'การติดตามตำแหน่งแบบเรียลไทม์';

  @override
  String get liveTrackingNoRecord =>
      'ไม่มีการติดตามที่ใช้งานอยู่และไม่มีเซสชันล่าสุด';

  @override
  String get liveTrackingLastSession => 'เซสชันล่าสุด';

  @override
  String get liveTrackingStartAgain => 'เริ่มต้นอีกครั้ง';

  @override
  String get liveTrackingEnded => 'เวลาสิ้นสุด';

  @override
  String get liveTrackingEndReason => 'เหตุผลที่สิ้นสุด';

  @override
  String get liveTrackingEndReasonManual => 'หยุดด้วยตนเอง';

  @override
  String get liveTrackingEndReasonMaxDuration => 'ถึงระยะเวลาสูงสุดแล้ว';

  @override
  String get liveTrackingEndReasonInterrupted => 'ถูกขัดจังหวะ';

  @override
  String get serverUpdateRequired => 'จำเป็นต้องอัปเดตเซิร์ฟเวอร์';

  @override
  String get backToLogin => 'กลับไปหน้าเข้าสู่ระบบ';

  @override
  String serverRequiresVersion(String minVersion) {
    return 'แอปพลิเคชันนี้ใช้งานได้กับ ThingsBoard $minVersion ขึ้นไป';
  }

  @override
  String get serverLabel => 'เซิร์ฟเวอร์';

  @override
  String get versionLabel => 'เวอร์ชัน';

  @override
  String get askAdminToUpdateServer =>
      'ขอให้ผู้ดูแลเซิร์ฟเวอร์ของคุณอัปเดตเซิร์ฟเวอร์';

  @override
  String get deviceClaimFailed =>
      'ไม่สามารถอ้างสิทธิ์อุปกรณ์ได้ กรุณาลองอีกครั้ง';

  @override
  String get deviceToClaimNotFound =>
      'ไม่พบอุปกรณ์ กรุณาติดต่อผู้ให้บริการอุปกรณ์';

  @override
  String get enableAuthenticatorApp => 'เปิดใช้งานแอปพลิเคชันยืนยันตัวตน';

  @override
  String get enableSmsAuthenticator => 'เปิดใช้งานตัวยืนยันตัวตนทาง SMS';

  @override
  String get enableEmailAuthenticator => 'เปิดใช้งานตัวยืนยันตัวตนทางอีเมล';

  @override
  String get getBackupCode => 'รับรหัสสำรอง';

  @override
  String get twoFaTotpDescription =>
      'ใช้แอปพลิเคชัน เช่น Google Authenticator, Authy หรือ Duo บนโทรศัพท์ของคุณเพื่อยืนยันตัวตน แอปพลิเคชันจะสร้างรหัสความปลอดภัยสำหรับการเข้าสู่ระบบ';

  @override
  String get twoFaSmsDescription =>
      'ใช้โทรศัพท์ของคุณเพื่อยืนยันตัวตน เราจะส่งรหัสความปลอดภัยถึงคุณทางข้อความ SMS เมื่อคุณเข้าสู่ระบบ';

  @override
  String get twoFaEmailDescription =>
      'ใช้รหัสความปลอดภัยที่ส่งไปยังที่อยู่อีเมลของคุณเพื่อยืนยันตัวตน';

  @override
  String get twoFaBackupCodeDescription =>
      'รหัสผ่านแบบใช้ครั้งเดียวที่พิมพ์ได้เหล่านี้ช่วยให้คุณเข้าสู่ระบบได้เมื่อไม่มีโทรศัพท์อยู่กับตัว เช่น ขณะเดินทาง';

  @override
  String get openInAuthenticatorApp => 'เปิดในแอปพลิเคชันยืนยันตัวตน';

  @override
  String get noAuthenticatorAppFound =>
      'ไม่พบแอปพลิเคชันยืนยันตัวตน คัดลอกคีย์ไปยังแอปพลิเคชันของคุณแทน';

  @override
  String twoFaProviderEnabled(String provider) {
    return '$provider เปิดใช้งานแล้ว';
  }

  @override
  String twoFaRequiredByAdmin(String email) {
    return 'ผู้ดูแลระบบของคุณกำหนดให้ใช้การยืนยันตัวตนโดยใช้สองปัจจัยสำหรับ $email';
  }

  @override
  String get recommended => 'แนะนำ';

  @override
  String get addBackupCodesHint =>
      'เพิ่มรหัสสำรองด้วย เพื่อให้คุณยังคงเข้าสู่ระบบได้หากโทรศัพท์ของคุณสูญหาย';

  @override
  String get totpSecretKey => 'คีย์ลับ';

  @override
  String get backupCodesDescription =>
      'พิมพ์รหัสเหล่านี้เก็บไว้ให้พร้อมใช้เมื่อคุณต้องใช้เข้าสู่ระบบบัญชีของคุณ คุณสามารถใช้รหัสสำรองแต่ละรหัสได้เพียงครั้งเดียว';

  @override
  String get backupCodesWarning =>
      'เมื่อคุณออกจากหน้านี้ จะไม่สามารถแสดงรหัสเหล่านี้ได้อีก จัดเก็บรหัสไว้อย่างปลอดภัยโดยใช้ตัวเลือกด้านล่าง';

  @override
  String get downloadTxt => 'ดาวน์โหลด (txt)';

  @override
  String get navigateToDashboardUnavailable =>
      'ไม่มีแดชบอร์ดนี้ หรือคุณไม่มีสิทธิ์เข้าถึงแดชบอร์ดนี้';
}
