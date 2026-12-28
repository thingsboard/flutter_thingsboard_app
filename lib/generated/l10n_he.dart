// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class SHe extends S {
  SHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'ThingsBoard';

  @override
  String get home => 'דף הבית';

  @override
  String devices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התקנים',
      one: 'התקן',
    );
    return '$_temp0';
  }

  @override
  String get more => 'עוד';

  @override
  String get customers => 'לקוחות';

  @override
  String get assets => 'נכסים';

  @override
  String get tenants => 'דיירים';

  @override
  String get auditLogs => 'יומני ביקורת';

  @override
  String get noCustomersFound => 'לא נמצאו לקוחות';

  @override
  String get noAssetsFound => 'לא נמצאו נכסים';

  @override
  String get noTenantsFound => 'לא נמצאו דיירים';

  @override
  String get noDevicesFound => 'לא נמצאו התקנים';

  @override
  String get noAuditLogsFound => 'לא נמצאו יומני ביקורת';

  @override
  String get logout => 'התנתקות';

  @override
  String get login => 'כניסה';

  @override
  String get loginToYourAccount => 'כניסה לחשבון שלך';

  @override
  String get email => 'דוא״ל';

  @override
  String get emailInvalidText => 'פורמט דוא״ל שגוי.';

  @override
  String get username => 'שם משתמש';

  @override
  String get password => 'סיסמה';

  @override
  String get passwordForgotText => 'שכחת את הסיסמה?';

  @override
  String get passwordReset => 'איפוס סיסמה';

  @override
  String get passwordResetText =>
      'יש להזין את כתובת הדוא״ל המשויכת לחשבון שלך ונשלח הודעת דוא״ל עם קישור לאיפוס הסיסמה';

  @override
  String get requestPasswordReset => 'בקשת איפוס סיסמה';

  @override
  String get emailVersificationSuccessfullySentNotification =>
      'קישור לאימות הדוא״ל נשלח בהצלחה!';

  @override
  String get or => 'או';

  @override
  String get no => 'לא';

  @override
  String get yes => 'כן';

  @override
  String get title => 'כותרת';

  @override
  String get country => 'מדינה';

  @override
  String get city => 'עיר';

  @override
  String get stateOrProvince => 'מדינה / מחוז';

  @override
  String get postalCode => 'מיקוד';

  @override
  String get address => 'כתובת';

  @override
  String get address2 => 'כתובת 2';

  @override
  String get phone => 'טלפון';

  @override
  String get alarmClearTitle => 'סיום אזעקה';

  @override
  String get alarmClearText => 'האם לסיים את האזעקה?';

  @override
  String get alarmAcknowledgeTitle => 'הכרה באזעקה';

  @override
  String get alarmAcknowledgeText => 'האם לבצע הכרה באזעקה?';

  @override
  String get assetName => 'שם נכס';

  @override
  String get type => 'סוג';

  @override
  String get label => 'תווית';

  @override
  String get auditLogDetails => 'פרטי יומן ביקורת';

  @override
  String get customerDetails => 'פרטי לקוח';

  @override
  String get assetDetails => 'פרטי נכס';

  @override
  String get tenantDetails => 'פרטי דייר';

  @override
  String get entityType => 'סוג ישות';

  @override
  String get actionData => 'נתוני פעולה';

  @override
  String get failureDetails => 'פרטי הכישלון';

  @override
  String get allDevices => 'כל ההתקנים';

  @override
  String get active => 'פעיל';

  @override
  String get inactive => 'לא פעיל';

  @override
  String get deviceActive => 'פעיל';

  @override
  String get deviceInactive => 'לא פעיל';

  @override
  String get activeDevices => 'פעילים';

  @override
  String get inactiveDevices => 'לא פעילים';

  @override
  String get alarmStatusActiveAcknowledged => 'פעילה, הוכרה';

  @override
  String get alarmStatusActiveUnacknowledged => 'פעילה, לא הוכרה';

  @override
  String get alarmStatusClearedAcknowledged => 'הסתיימה, הוכרה';

  @override
  String get alarmStatusClearedUnacknowledged => 'הסתיימה, לא הוכרה';

  @override
  String get alarmStatusFilterActive => 'פעילות';

  @override
  String get systemAdministrator => 'מנהל מערכת';

  @override
  String get tenantAdministrator => 'מנהל דייר';

  @override
  String get customer => 'לקוח';

  @override
  String get changePassword => 'שינוי סיסמה';

  @override
  String get currentPasswordRequireText => 'יש להזין את הסיסמה הנוכחית.';

  @override
  String get currentPassword => 'סיסמה נוכחית';

  @override
  String get newPasswordRequireText => 'יש להזין סיסמה חדשה.';

  @override
  String get newPassword => 'סיסמה חדשה';

  @override
  String get newPassword2RequireText => 'יש להזין שוב את הסיסמה החדשה.';

  @override
  String get newPassword2 => 'אישור סיסמה חדשה';

  @override
  String get passwordErrorNotification => 'הסיסמאות שהוזנו חייבות להיות זהות!';

  @override
  String get profileSuccessNotification => 'הפרופיל עודכן בהצלחה';

  @override
  String get passwordSuccessNotification => 'הסיסמה שונתה בהצלחה';

  @override
  String get notImplemented => 'לא מומש!';

  @override
  String get listIsEmptyText => 'הרשימה ריקה כרגע.';

  @override
  String get tryAgain => 'ניסיון חוזר';

  @override
  String get verifyYourIdentity => 'אימות הזהות שלך';

  @override
  String get continueText => 'המשך';

  @override
  String get resendCode => 'שליחת הקוד מחדש';

  @override
  String resendCodeWait(num time) {
    String _temp0 = intl.Intl.pluralLogic(
      time,
      locale: localeName,
      other: '$time שניות',
      two: '$time שניות',
      one: 'שנייה אחת',
    );
    return 'שליחת הקוד מחדש בעוד $_temp0';
  }

  @override
  String get totpAuthDescription => 'יש להזין את קוד האבטחה מיישום האימות שלך.';

  @override
  String smsAuthDescription(Object contact) {
    return 'קוד אבטחה נשלח לטלפון שלך במספר $contact.';
  }

  @override
  String emailAuthDescription(Object contact) {
    return 'קוד אבטחה נשלח לכתובת הדוא״ל שלך $contact.';
  }

  @override
  String get backupCodeAuthDescription => 'יש להזין אחד מקודי הגיבוי שלך.';

  @override
  String get toptAuthPlaceholder => 'קוד';

  @override
  String get smsAuthPlaceholder => 'קוד SMS';

  @override
  String get emailAuthPlaceholder => 'קוד דוא״ל';

  @override
  String get backupCodeAuthPlaceholder => 'קוד גיבוי';

  @override
  String get verificationCodeIncorrect => 'קוד האימות שגוי';

  @override
  String get verificationCodeManyRequest => 'יותר מדי בקשות לבדיקת קוד האימות';

  @override
  String get tryAnotherWay => 'ניסיון בדרך אחרת';

  @override
  String get selectWayToVerify => 'בחירת דרך אימות';

  @override
  String get mfaProviderTopt => 'יישום אימות';

  @override
  String get mfaProviderSms => 'SMS';

  @override
  String get mfaProviderEmail => 'דוא״ל';

  @override
  String get mfaProviderBackupCode => 'קוד גיבוי';

  @override
  String get newUserText => 'משתמש חדש?';

  @override
  String get createAccount => 'יצירת חשבון';

  @override
  String get emailVerification => 'אימות דוא״ל';

  @override
  String get emailVerificationSentText =>
      'הודעת דוא״ל עם פרטי האימות נשלחה לכתובת הדוא״ל שצוינה ';

  @override
  String get emailVerificationInstructionsText =>
      'יש לפעול לפי ההוראות שבהודעת הדוא״ל כדי להשלים את תהליך ההרשמה. הערה: אם הודעת הדוא״ל לא התקבלה זמן מה, יש לבדוק את תיקיית \'דואר זבל\' או לנסות לשלוח שוב את הדוא״ל בלחיצה על הלחצן \'שליחה חוזרת\'.';

  @override
  String get resend => 'שליחה חוזרת';

  @override
  String get activatingAccount => 'מתבצעת הפעלת החשבון...';

  @override
  String get accountActivated => 'החשבון הופעל בהצלחה!';

  @override
  String get emailVerified => 'כתובת הדוא״ל אומתה';

  @override
  String get activatingAccountText =>
      'החשבון שלך נמצא כעת בתהליך הפעלה.\nנא להמתין...';

  @override
  String accountActivatedText(Object appTitle) {
    return 'ברכות!\nהחשבון שלך ב-$appTitle הופעל.\nכעת ניתן להתחבר למרחב ה-$appTitle שלך.';
  }

  @override
  String get privacyPolicy => 'מדיניות פרטיות';

  @override
  String get cancel => 'ביטול';

  @override
  String get accept => 'אישור';

  @override
  String get termsOfUse => 'תנאי שימוש';

  @override
  String get firstName => 'שם פרטי';

  @override
  String get lastName => 'שם משפחה';

  @override
  String get imNotARobot => 'אני לא רובוט';

  @override
  String get signUp => 'הרשמה';

  @override
  String get alreadyHaveAnAccount => 'כבר יש לך חשבון?';

  @override
  String get signIn => 'כניסה';

  @override
  String get inactiveUserAlreadyExists => 'כבר קיים משתמש לא פעיל';

  @override
  String get inactiveUserAlreadyExistsMessage =>
      'כבר קיים משתמש רשום עם כתובת דוא״ל שלא אומתה.\nיש ללחוץ על הלחצן \'שליחה חוזרת\' כדי לשלוח שוב את הודעת האימות בדוא״ל.';

  @override
  String get assignee => 'אחראי';

  @override
  String get alarmTypes => 'סוגי אזעקות';

  @override
  String get details => 'פרטים';

  @override
  String get status => 'מצב';

  @override
  String get severity => 'חומרה';

  @override
  String get originator => 'יוזם';

  @override
  String get startTime => 'שעת התחלה';

  @override
  String get duration => 'משך';

  @override
  String durationDays(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value ימים',
      two: 'יומיים',
      one: 'יום אחד',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value שעות',
      two: 'שעתיים',
      one: 'שעה אחת',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value דקות',
      two: '$value דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value שניות',
      two: '$value שניות',
      one: 'שנייה אחת',
    );
    return '$_temp0';
  }

  @override
  String get viewDashboard => 'הצגת לוח מחוונים';

  @override
  String get activity => 'פעילות';

  @override
  String get addCommentMessage => 'הוספת הערה...';

  @override
  String get clear => 'סיום';

  @override
  String get acknowledge => 'הכרה';

  @override
  String get edit => 'עריכה';

  @override
  String get editProfile => 'עריכת פרופיל';

  @override
  String get delete => 'מחיקה';

  @override
  String get edited => 'נערכה';

  @override
  String get deleteComment => 'מחיקת הערה';

  @override
  String get areYouSure => 'האם להמשיך?';

  @override
  String get noResultsFound => 'לא נמצאו תוצאות';

  @override
  String get tryRefiningYourQuery => 'נא לנסות לחדד את השאילתה';

  @override
  String get failedToLoadTheList => 'טעינת הרשימה נכשלה';

  @override
  String get tryRefreshing => 'נא לנסות לרענן';

  @override
  String get refresh => 'רענון';

  @override
  String get users => 'משתמשים';

  @override
  String get unassigned => 'לא משויכת';

  @override
  String get failedToLoadAlarmDetails => 'טעינת פרטי האזעקה נכשלה';

  @override
  String get somethingWentWrong => 'משהו השתבש';

  @override
  String get chooseRegion => 'בחירת אזור';

  @override
  String get regions => 'אזורים';

  @override
  String get selectRegion => 'בחירת אזור';

  @override
  String get northAmerica => 'צפון אמריקה';

  @override
  String get europe => 'אירופה';

  @override
  String get northAmericaRegionShort => 'צפון וירג׳יניה';

  @override
  String get europeRegionShort => 'פרנקפורט';

  @override
  String get deviceList => 'רשימת התקנים';

  @override
  String dashboards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לוחות מחוונים',
      one: 'לוח מחוונים',
    );
    return '$_temp0';
  }

  @override
  String get updateRequired => 'נדרש עדכון';

  @override
  String updateTo(Object version) {
    return 'עדכון לגרסה $version';
  }

  @override
  String get next => 'הבא';

  @override
  String get confirmation => 'אישור';

  @override
  String get wifiPassword => 'סיסמת Wi-Fi';

  @override
  String wifiHelpMessage(Object deviceName) {
    return 'כדי להמשיך בהגדרת ההתקן $deviceName, יש להזין את פרטי הגישה של הרשת שלך.';
  }

  @override
  String wifiPasswordMessage(Object network) {
    return 'יש להזין סיסמה עבור $network';
  }

  @override
  String permissionsNotEnoughMessage(Object permissions) {
    return 'אין מספיק הרשאות עבור \"$permissions\" כדי להמשיך. יש להעניק את ההרשאות הנדרשות ולהקיש על \"ניסיון חוזר\".';
  }

  @override
  String get sendingWifiCredentials => 'שליחת פרטי גישה ל-Wi-Fi';

  @override
  String get confirmingWifiConnection => 'אימות החיבור ל-Wi-Fi';

  @override
  String get provisionedSuccessfully => 'ההתקן הוקצה בהצלחה';

  @override
  String get returnToDashboard => 'חזרה ללוח המחוונים';

  @override
  String cannotEstablishSession(Object deviceName) {
    return 'לא ניתן ליצור סשן עם ההתקן $deviceName. נא לנסות שוב';
  }

  @override
  String get claimingDevice => 'תביעת בעלות על התקן';

  @override
  String get claimingMessageSuccess => 'הבעלות על ההתקן\nנתבעה בהצלחה';

  @override
  String openAppSettingsToGrantPermissionMessage(Object permissions) {
    return 'אין מספיק הרשאות עבור \"$permissions\" כדי להמשיך. יש לפתוח את הגדרות היישום, להעניק הרשאות ולהקיש על \"ניסיון חוזר\".';
  }

  @override
  String get scanACode => 'סריקת קוד';

  @override
  String get allowAccess => 'מתן גישה';

  @override
  String get toggleCamera => 'החלפת מצלמה';

  @override
  String get toggleFlash => 'החלפת מצב הפלאש';

  @override
  String get unableToUseCamera => 'לא ניתן להשתמש במצלמה';

  @override
  String get openSettingsAndGrantAccessToCameraToContinue =>
      'יש לפתוח את ההגדרות ולהעניק גישה למצלמה כדי להמשיך';

  @override
  String get notFound => 'לא נמצא';

  @override
  String routeNotDefined(Object name) {
    return 'הנתיב לא מוגדר: $name';
  }

  @override
  String get loginWith => 'כניסה באמצעות';

  @override
  String get scanQrCode => 'סריקת קוד QR';

  @override
  String get searchResults => 'תוצאות חיפוש';

  @override
  String get viewAll => 'הצגת הכול';

  @override
  String get requestedEntityDoesNotExists => 'הישות המבוקשת אינה קיימת.';

  @override
  String get noAlarmsFound => 'לא נמצאו אזעקות';

  @override
  String get filters => 'מסננים';

  @override
  String get alarmStatusList => 'רשימת מצבי אזעקה';

  @override
  String get alarmSeverityList => 'רשימת רמות חומרה';

  @override
  String get cleared => 'הסתיימה';

  @override
  String get acknowledged => 'הוכרה';

  @override
  String get unacknowledged => 'לא הוכרה';

  @override
  String get critical => 'קריטית';

  @override
  String get major => 'חמורה';

  @override
  String get minor => 'קלה';

  @override
  String get warning => 'אזהרה';

  @override
  String get indeterminate => 'לא מוגדרת';

  @override
  String searchUsers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'חיפוש משתמשים',
      one: 'חיפוש משתמש',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'איפוס';

  @override
  String get update => 'עדכון';

  @override
  String get alarmTypeList => 'רשימת סוגי אזעקות';

  @override
  String get anyType => 'כל סוג';

  @override
  String get plusAlarmType => '+ סוג אזעקה';

  @override
  String get all => 'הכול';

  @override
  String get allNotifications => 'הכול';

  @override
  String get unread => 'לא נקראו';

  @override
  String get close => 'סגירה';

  @override
  String get fatalError => 'שגיאה חמורה';

  @override
  String get unknownError => 'שגיאה לא ידועה.';

  @override
  String get sessionExpired => 'תוקף ההתחברות פג';

  @override
  String get fatalApplicationErrorOccurred => 'אירעה שגיאה חמורה ביישום:';

  @override
  String get connectionError => 'שגיאת חיבור';

  @override
  String get failedToConnectToServer => 'החיבור לשרת נכשל';

  @override
  String get retry => 'ניסיון חוזר';

  @override
  String get mobileDashboardShouldBeConfiguredInDeviceProfile =>
      'יש להגדיר לוח מחוונים לנייד בפרופיל ההתקן!';

  @override
  String get openWifiSettings => 'פתיחת הגדרות Wi-Fi';

  @override
  String get connectToTheWifiYouUsuallyUse =>
      'יש להתחבר לרשת ה-Wi-Fi הרגילה שלך';

  @override
  String get returnToTheAppAndTapReadyButton =>
      'יש לחזור ליישום ולהקיש על הלחצן מוכן';

  @override
  String get pleaseFollowTheNextStepsToReconnectnyourPhoneToYour =>
      'יש לבצע את השלבים הבאים כדי לחבר מחדש\nאת הטלפון לרשת ה-Wi-Fi הרגילה שלך';

  @override
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator =>
      'התראות Push לא הוגדרו.\nנא לפנות למנהל המערכת.';

  @override
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase =>
      'Firebase לא הוגדר.\n יש לעיין בתיעוד הרשמי של Firebase לקבלת\n הנחיות לביצוע ההגדרה.';

  @override
  String get markAllAsRead => 'סימון הכול כנקרא';

  @override
  String get profile => 'פרופיל';

  @override
  String cantLaunchUrlLink(String link) {
    return 'לא ניתן לפתוח את כתובת ה-URL: $link';
  }

  @override
  String get noDashboardsFound => 'לא נמצאו לוחות מחוונים';

  @override
  String get openAppSettings => 'פתיחת הגדרות היישום';

  @override
  String get connectingToDevice => 'מתבצע חיבור להתקן';

  @override
  String get connectToDevice => 'התחברות להתקן';

  @override
  String get selectWifiNetwork => 'בחירת רשת Wi-Fi';

  @override
  String get deviceProvisioning => 'הקצאת התקנים';

  @override
  String get permissions => 'הרשאות';

  @override
  String get unableConnectToDevice => 'לא ניתן להתחבר להתקן';

  @override
  String get deviceNotAbleToFindWifiNearby =>
      'ההתקן אינו מצליח למצוא רשת Wi-Fi בקרבת מקום';

  @override
  String connectionToTheWifiNetworkFailednpleaseEnsureThatYour(Object name) {
    return 'החיבור לרשת ה-Wi-Fi $name נכשל.\nיש לוודא שהטלפון מחובר לרשת ה-Wi-Fi של ההתקן ושהגישה לרשת המקומית מופעלת עבור יישום זה בהגדרות המכשיר.';
  }

  @override
  String unableConnectToWifiBecauseNetworksWasntFoundByDevice(Object name) {
    return 'לא ניתן להתחבר ל-Wi-Fi כי ההתקן $name לא מצא רשתות';
  }

  @override
  String get pleaseFollowTheNextStepsToConnectYourPhoneTo =>
      'יש לבצע את השלבים הבאים כדי לחבר את הטלפון להתקן';

  @override
  String connectToWifiSimilarToWifiname(Object wifiName) {
    return 'יש להתחבר לרשת Wi-Fi הדומה ל-$wifiName';
  }

  @override
  String get ready => 'מוכן';

  @override
  String get exitDeviceProvisioning => 'יציאה מהקצאת ההתקן';

  @override
  String get noNotificationsFound => 'לא נמצאו התראות';

  @override
  String get markAsRead => 'סימון כנקרא';

  @override
  String get url => 'URL';

  @override
  String get pleaseScanQrCodeOnYourDevice => 'יש לסרוק את קוד ה-QR שבהתקן';

  @override
  String get search => 'חיפוש';

  @override
  String get tenant => 'דייר';

  @override
  String get tenantProfile => 'פרופיל דייר';

  @override
  String get user => 'משתמש';

  @override
  String get asset => 'נכס';

  @override
  String get deviceProfile => 'פרופיל התקן';

  @override
  String get assetProfile => 'פרופיל נכס';

  @override
  String alarms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'אזעקות',
      one: 'אזעקה',
    );
    return '$_temp0';
  }

  @override
  String get ruleChain => 'שרשרת כללים';

  @override
  String get ruleNode => 'צומת כללים';

  @override
  String get edge => 'Edge';

  @override
  String get entityView => 'תצוגת ישות';

  @override
  String get widgetsBundle => 'חבילת וידג׳טים';

  @override
  String get widgetType => 'סוג וידג׳ט';

  @override
  String get apiUsageState => 'מצב השימוש ב-API';

  @override
  String get tbResource => 'משאב';

  @override
  String get otaPackage => 'חבילת OTA';

  @override
  String get rpc => 'RPC';

  @override
  String get queue => 'תור';

  @override
  String get notificationTarget => 'נמען התראות';

  @override
  String get notificationTemplate => 'תבנית התראה';

  @override
  String get notificationRequest => 'בקשת התראה';

  @override
  String notifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התראות',
      one: 'התראה',
    );
    return '$_temp0';
  }

  @override
  String get notificationRule => 'כלל התראה';

  @override
  String get entityGroup => 'קבוצת ישויות';

  @override
  String get converter => 'ממיר';

  @override
  String get integration => 'אינטגרציה';

  @override
  String get schedulerEvent => 'אירוע מתזמן';

  @override
  String get blobEntity => 'ישות Blob';

  @override
  String get role => 'תפקיד';

  @override
  String get groupPermission => 'הרשאת קבוצה';

  @override
  String get actionStatusSuccess => 'הצלחה';

  @override
  String get actionStatusFailure => 'כישלון';

  @override
  String get actionTypeAdded => 'נוסף';

  @override
  String get actionTypeDeleted => 'נמחק';

  @override
  String get actionTypeUpdated => 'עודכן';

  @override
  String get actionTypeAttributesUpdated => 'מאפיינים עודכנו';

  @override
  String get actionTypeAttributesDeleted => 'מאפיינים נמחקו';

  @override
  String get actionTypeRpcCall => 'קריאת RPC';

  @override
  String get actionTypeCredentialsUpdated => 'פרטי גישה עודכנו';

  @override
  String get actionTypeAssignedToCustomer => 'שויך ללקוח';

  @override
  String get actionTypeUnassignedFromCustomer => 'השיוך ללקוח בוטל';

  @override
  String get actionTypeActivated => 'הופעל';

  @override
  String get actionTypeSuspended => 'הושעה';

  @override
  String get actionTypeCredentialsRead => 'פרטי גישה נקראו';

  @override
  String get actionTypeAttributesRead => 'מאפיינים נקראו';

  @override
  String get actionTypeRelationAddOrUpdate => 'קשר עודכן';

  @override
  String get actionTypeRelationDeleted => 'קשר נמחק';

  @override
  String get actionTypeRelationsDeleted => 'כל הקשרים נמחקו';

  @override
  String get actionTypeAlarmAck => 'אזעקה הוכרה';

  @override
  String get actionTypeAlarmClear => 'אזעקה הסתיימה';

  @override
  String get actionTypeAlarmDelete => 'אזעקה נמחקה';

  @override
  String get actionTypeAlarmAssigned => 'אזעקה שויכה';

  @override
  String get actionTypeAlarmUnassigned => 'שיוך האזעקה בוטל';

  @override
  String get actionTypeLogin => 'כניסה';

  @override
  String get actionTypeLogout => 'יציאה';

  @override
  String get actionTypeLockout => 'נעילה';

  @override
  String get actionTypeAssignedFromTenant => 'שויך מדייר';

  @override
  String get actionTypeAssignedToTenant => 'שויך לדייר';

  @override
  String get actionTypeProvisionSuccess => 'ההתקן הוקצה';

  @override
  String get actionTypeProvisionFailure => 'הקצאת ההתקן נכשלה';

  @override
  String get actionTypeTimeseriesUpdated => 'טלמטריה עודכנה';

  @override
  String get actionTypeTimeseriesDeleted => 'טלמטריה נמחקה';

  @override
  String get actionTypeAssignedToEdge => 'שויך למופע Edge';

  @override
  String get actionTypeUnassignedFromEdge => 'השיוך למופע Edge בוטל';

  @override
  String get actionTypeAddedComment => 'הערה נוספה';

  @override
  String get actionTypeUpdatedComment => 'הערה עודכנה';

  @override
  String get actionTypeDeletedComment => 'הערה נמחקה';

  @override
  String get actionTypeSmsSent => 'הודעת SMS נשלחה';

  @override
  String get actionTypeAddedToEntityGroup => 'נוסף לקבוצת ישויות';

  @override
  String get actionTypeRemovedFromEntityGroup => 'הוסר מקבוצת ישויות';

  @override
  String get actionTypeRestApiRuleEngineCall => 'קריאת REST API למנוע הכללים';

  @override
  String get actionTypeMadePublic => 'הפך לציבורי';

  @override
  String get actionTypeMadePrivate => 'הפך לפרטי';

  @override
  String get actionTypeChangeOwner => 'הבעלים שונו';

  @override
  String get youDontHavePermissionsToPerformThisOperation =>
      'אין לך הרשאות לבצע פעולה זו!';

  @override
  String get itLooksLikeYourPermissionsArentSufficientToCompleteThis =>
      'נראה שההרשאות שלך אינן מספיקות להשלמת פעולה זו';

  @override
  String fieldIsRequired(String field) {
    return 'יש להזין $field.';
  }

  @override
  String get no2faProvidersFound => 'לא נמצאו ספקי אימות דו-שלבי';

  @override
  String get pleaseContactYourSystemAdministrator => 'יש לפנות למנהל המערכת';

  @override
  String errorOccured(Object e) {
    return 'אירעה שגיאה: $e';
  }

  @override
  String get unsavedChanges => 'שינויים שלא נשמרו';

  @override
  String get youHaveUnsavedChangesAreYouSureYouWantTo =>
      'יש שינויים שלא נשמרו. האם לעזוב את הדף?';

  @override
  String get deleteAccount => 'מחיקת חשבון';

  @override
  String accountDeletionDialogBody(Object authority) {
    return 'האם להמשיך? החשבון שלך ($authority) יימחק.';
  }

  @override
  String get language => 'שפה';

  @override
  String get metricUnitSystem => 'מטרית';

  @override
  String get imperialUnitSystem => 'אימפריאלית';

  @override
  String get hybridUnitSystem => 'היברידית';

  @override
  String get autoUnitSystem => 'אוטומטית';

  @override
  String get languageAuto => 'אוטומטית';

  @override
  String get unitSystem => 'מערכת יחידות';

  @override
  String get selectCountry => 'בחירת מדינה';

  @override
  String get hideHomeDashboardToolbar =>
      'הסתרת סרגל הכלים של לוח המחוונים של דף הבית';

  @override
  String get phoneNumberHelperText =>
      'מספר טלפון בפורמט E.164, לדוגמה ⁦+1201550123⁩';

  @override
  String get homeDashboard => 'לוח מחוונים של דף הבית';

  @override
  String get security => 'אבטחה';

  @override
  String get twofactorAuthentication => 'אימות דו-שלבי';

  @override
  String get verificationRequired => 'נדרש אימות';

  @override
  String get twofactorAuthenticationIsRequired => 'חובה להשתמש באימות דו-שלבי';

  @override
  String get setUpAVerificationMethodToContinueWithYourLogin =>
      'יש להגדיר שיטת אימות כדי להמשיך בהתחברות';

  @override
  String get setUpAVerificationMethod => 'הגדרת שיטת אימות';

  @override
  String get totpSetupSuccessDescription =>
      'בכניסה הבאה יהיה צורך להזין קוד אימות דו-שלבי';

  @override
  String get smsSetupSuccessDescription =>
      'בכניסה הבאה יהיה צורך להזין את קוד האבטחה שיישלח למספר הטלפון';

  @override
  String get emailSetupSuccessDescription =>
      'בכניסה הבאה יהיה צורך להזין את קוד האבטחה שיישלח לכתובת הדוא״ל שלך';

  @override
  String get backupCodeSetupSuccessDescription =>
      'בכניסה הבאה ניתן יהיה להשתמש בקודי גיבוי כדי לעבור אימות דו-שלבי';

  @override
  String get loginToApp => 'כניסה ליישום';

  @override
  String get goBack => 'חזרה';

  @override
  String get done => 'סיום';

  @override
  String get thisWillMakeYourAccountLessSecure =>
      'פעולה זו תפחית את אבטחת החשבון שלך';

  @override
  String areYouSureYouWantToDeactivate(Object providerName) {
    return 'האם להשבית את $providerName?';
  }

  @override
  String get yesDeactivate => 'כן, השבתה';

  @override
  String get enterAnEmailToUseAsYourAuthenticator =>
      'יש להזין כתובת דוא״ל לשימוש כאמצעי האימות שלך.';

  @override
  String get enterAPhoneNumberToUseAsYourAuthenticator =>
      'יש להזין מספר טלפון לשימוש כאמצעי האימות שלך';

  @override
  String get sendCode => 'שליחת קוד';

  @override
  String get copy => 'העתקה';

  @override
  String get copiedToClipboard => 'הועתק ללוח העריכה';

  @override
  String get enter6digitsKeyFromYourAppHere =>
      'יש להזין כאן את הקוד בן 6 הספרות';

  @override
  String digitsCode(int count) {
    return 'קוד בן $count ספרות';
  }

  @override
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode =>
      'יש להעתיק את המפתח בן 32 התווים ליישום האימות שלך, או לסרוק את קוד ה-QR שלהלן';

  @override
  String get applyChanges => 'החלת שינויים';

  @override
  String get discardChanges => 'התעלמות מהשינויים';

  @override
  String get yesDiscard => 'כן, התעלמות';

  @override
  String get thisActionCannotBeUndone => 'לא ניתן לבטל פעולה זו';

  @override
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou =>
      'אימות דו-שלבי מגן על החשבון שלך מפני גישה לא מורשית. כל מה שצריך לעשות הוא להזין קוד אבטחה בעת הכניסה.';

  @override
  String get calculatedField => 'שדה מחושב';

  @override
  String get apiKey => 'מפתח API';

  @override
  String get aiModel => 'מודל AI';

  @override
  String get adminSettings => 'הגדרות מנהל';

  @override
  String get job => 'משימה';

  @override
  String get mobileAppBundle => 'חבילת מובייל';

  @override
  String get mobileApp => 'יישום לנייד';

  @override
  String get domain => 'דומיין';

  @override
  String get oauth2Client => 'לקוח OAuth 2.0';

  @override
  String get queueStats => 'סטטיסטיקת תור';

  @override
  String get phoneIsRequired => 'יש להזין מספר טלפון';

  @override
  String get phoneIsInvalid => 'מספר טלפון שגוי';

  @override
  String get postalCodeIsInvalid => 'מיקוד שגוי';

  @override
  String get addVerificationMethod => 'הוספת שיטת אימות';

  @override
  String get imageSavedToGallery => 'נשמרה ב\'גלריית תמונות\' של הפלטפורמה';

  @override
  String get failedToSaveImage => 'שמירת התמונה נכשלה';

  @override
  String nSelected(int count) {
    return '$count נבחרו';
  }

  @override
  String get selectAll => 'בחירת כל הפריטים שנטענו';

  @override
  String failedToPerformOperation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פעולות נכשלו',
      two: '$count פעולות נכשלו',
      one: 'פעולה אחת נכשלה',
    );
    return '$_temp0';
  }

  @override
  String deleteSelectedNotifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'האם למחוק $count התראות?',
      two: 'האם למחוק $count התראות?',
      one: 'האם למחוק התראה אחת?',
    );
    return '$_temp0';
  }

  @override
  String markSelectedNotificationsAsRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'האם לסמן $count התראות כנקראו?',
      two: 'האם לסמן $count התראות כנקראו?',
      one: 'האם לסמן התראה אחת כנקראה?',
    );
    return '$_temp0';
  }

  @override
  String gettingDataFromHost(Object host) {
    return 'מתבצעת קבלת נתונים מהמארח שלך $host';
  }

  @override
  String loggingYouIntoHost(Object host) {
    return 'מתבצעת כניסה למארח $host';
  }

  @override
  String switchingToNewHost(Object host) {
    return 'מתבצע מעבר למארח החדש $host';
  }

  @override
  String failedToObtainLoginTokenFromHost(Object host) {
    return 'קבלת אסימון כניסה מ-$host נכשלה. נא לסרוק קוד QR חדש.';
  }

  @override
  String failedToConnectToHost(Object host) {
    return 'ההתחברות ל-$host נכשלה';
  }

  @override
  String hostIsNotThingsBoard(Object host) {
    return '$host אינו שרת ThingsBoard';
  }

  @override
  String get qrCodeSessionIsNoLongerValid =>
      'הסשן של קוד ה-QR כבר אינו תקף. יש לרענן את קוד ה-QR ולסרוק שוב.';

  @override
  String get openThisLinkTitle => 'האם לפתוח את הקישור הזה?';

  @override
  String get linkOpensSignInPage =>
      'קישור זה פותח את דף הכניסה של שרת זה. תתבצע יציאה מהשרת הנוכחי שלך.';

  @override
  String get linkOpensSignInPageOnly => 'קישור זה פותח את דף הכניסה של שרת זה.';

  @override
  String linkSignsInAs(Object email) {
    return 'קישור זה מבצע כניסה לשרת זה בתור $email.';
  }

  @override
  String get linkSignsIn => 'קישור זה מבצע כניסה לשרת זה.';

  @override
  String get serverConnectionNotSecure => 'שרת זה אינו משתמש בחיבור מאובטח.';

  @override
  String get linkToOtherServerNotAllowed =>
      'יישום זה פועל רק עם השרת שלו ואינו יכול לפתוח קישור זה.';

  @override
  String get liveTrackingActive => 'מעקב מיקום בזמן אמת';

  @override
  String get liveTrackingPaused => 'המעקב בזמן אמת מושהה';

  @override
  String get liveTrackingFixes => 'נקודות מיקום';

  @override
  String get liveTrackingSaved => 'נשמרו';

  @override
  String get liveTrackingErrors => 'שגיאות';

  @override
  String liveTrackingCount(String label, int value) {
    return '$label: $value';
  }

  @override
  String get liveTrackingStop => 'עצירה';

  @override
  String get liveTrackingPause => 'השהיה';

  @override
  String get liveTrackingResume => 'חידוש';

  @override
  String get liveTrackingHide => 'הסתרה';

  @override
  String get liveTrackingSessionTitle => 'מעקב מיקום בזמן אמת';

  @override
  String get liveTrackingTarget => 'שמירת המיקום בישות';

  @override
  String get liveTrackingDashboard => 'לוח מחוונים';

  @override
  String get liveTrackingStatus => 'מצב';

  @override
  String get liveTrackingStarted => 'שעת התחלה';

  @override
  String get liveTrackingLastFix => 'נקודת מיקום אחרונה';

  @override
  String get liveTrackingLastError => 'שגיאה אחרונה';

  @override
  String get liveTrackingErrorTargetNotFound =>
      'לא ניתן לשמור בישות זו — היא כבר אינה קיימת. המעקב נמשך; יש לעדכן את היעד בפעולת לוח המחוונים.';

  @override
  String get liveTrackingErrorNoConnection =>
      'אין חיבור לשרת. נקודות מיקום אלה לא נשמרו — השמירה תתחדש כשהחיבור יחזור.';

  @override
  String get liveTrackingErrorUnauthorized =>
      'תוקף ההתחברות פג. יש להיכנס שוב כדי להמשיך לשמור את המיקום.';

  @override
  String get liveTrackingErrorSavePermissionDenied =>
      'לא ניתן לשמור בישות זו — אין לך הרשאה. המעקב נמשך; יש לפנות למנהל המערכת כדי לקבל גישה.';

  @override
  String get liveTrackingErrorSaveFailed =>
      'לא ניתן היה לשמור את נקודת המיקום הזו בשרת. השמירה תנוסה שוב עם נקודת המיקום הבאה.';

  @override
  String get liveTrackingErrorServicesDisabled =>
      'שירותי המיקום כבויים במכשיר זה.';

  @override
  String get liveTrackingErrorPermissionDenied => 'הרשאת המיקום נדחתה.';

  @override
  String get liveTrackingErrorPermissionDeniedForever =>
      'הרשאת המיקום נדחתה לצמיתות. יש להפעיל אותה בהגדרות היישום.';

  @override
  String get liveTrackingErrorLocation => 'לא ניתן לקבוע את המיקום.';

  @override
  String get liveTrackingMenuTitle => 'מעקב מיקום בזמן אמת';

  @override
  String get liveTrackingNoRecord => 'אין מעקב פעיל ואין סשן אחרון.';

  @override
  String get liveTrackingLastSession => 'סשן אחרון';

  @override
  String get liveTrackingStartAgain => 'התחלה מחדש';

  @override
  String get liveTrackingEnded => 'שעת סיום';

  @override
  String get liveTrackingEndReason => 'סיבת סיום';

  @override
  String get liveTrackingEndReasonManual => 'נעצר ידנית';

  @override
  String get liveTrackingEndReasonMaxDuration => 'הגיע למשך המרבי';

  @override
  String get liveTrackingEndReasonInterrupted => 'נקטע';

  @override
  String get serverUpdateRequired => 'יש לעדכן את השרת';

  @override
  String get backToLogin => 'חזרה להתחברות';

  @override
  String serverRequiresVersion(String minVersion) {
    return 'יישום זה פועל עם ThingsBoard $minVersion ואילך.';
  }

  @override
  String get serverLabel => 'שרת';

  @override
  String get versionLabel => 'גרסה';

  @override
  String get askAdminToUpdateServer => 'יש לבקש ממנהל השרת לעדכן את השרת.';

  @override
  String get deviceClaimFailed =>
      'לא ניתן היה לתבוע בעלות על ההתקן. נא לנסות שוב.';

  @override
  String get deviceToClaimNotFound => 'ההתקן לא נמצא. נא לפנות לספק ההתקן.';

  @override
  String get enableAuthenticatorApp => 'הפעלת יישום אימות';

  @override
  String get enableSmsAuthenticator => 'הפעלת אימות באמצעות SMS';

  @override
  String get enableEmailAuthenticator => 'הפעלת אימות באמצעות דוא״ל';

  @override
  String get getBackupCode => 'קבלת קוד גיבוי';

  @override
  String get twoFaTotpDescription =>
      'שימוש ביישומים כמו Google Authenticator, Authy או Duo בטלפון שלך לצורך אימות. היישום ייצור קוד אבטחה לכניסה.';

  @override
  String get twoFaSmsDescription =>
      'שימוש בטלפון שלך לצורך אימות. בעת הכניסה יישלח קוד אבטחה בהודעת SMS.';

  @override
  String get twoFaEmailDescription =>
      'שימוש בקוד אבטחה שיישלח לכתובת הדוא״ל שלך לצורך אימות.';

  @override
  String get twoFaBackupCodeDescription =>
      'קודי גישה חד-פעמיים אלה, שניתן להדפיס, מאפשרים להיכנס למערכת כשהטלפון אינו בהישג יד, למשל בזמן נסיעה.';

  @override
  String get openInAuthenticatorApp => 'פתיחה ביישום אימות';

  @override
  String get noAuthenticatorAppFound =>
      'לא נמצא יישום אימות. במקום זאת, יש להעתיק את המפתח ליישום שלך.';

  @override
  String twoFaProviderEnabled(String provider) {
    return '$provider מופעל';
  }

  @override
  String twoFaRequiredByAdmin(String email) {
    return 'מנהל המערכת שלך דורש אימות דו-שלבי עבור $email.';
  }

  @override
  String get recommended => 'מומלץ';

  @override
  String get addBackupCodesHint =>
      'יש להוסיף גם קודי גיבוי, כדי שניתן יהיה להתחבר גם במקרה של אובדן הטלפון.';

  @override
  String get totpSecretKey => 'מפתח סודי';

  @override
  String get backupCodesDescription =>
      'יש להדפיס את הקודים כדי שיהיו זמינים כאשר יהיה צורך להשתמש בהם לכניסה לחשבון שלך. ניתן להשתמש בכל קוד גיבוי פעם אחת.';

  @override
  String get backupCodesWarning =>
      'לאחר עזיבת דף זה לא ניתן יהיה להציג את הקודים שוב. יש לשמור אותם במקום בטוח באמצעות האפשרויות שלהלן.';

  @override
  String get downloadTxt => 'הורדה (txt)';

  @override
  String get navigateToDashboardUnavailable =>
      'לוח המחוונים אינו קיים או שאין לך גישה אליו';
}
