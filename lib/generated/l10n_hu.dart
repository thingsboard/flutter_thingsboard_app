// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class SHu extends S {
  SHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'ThingsBoard';

  @override
  String get home => 'Kezdőlap';

  @override
  String devices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eszközök',
      one: 'Eszköz',
    );
    return '$_temp0';
  }

  @override
  String get more => 'Több';

  @override
  String get customers => 'Ügyfelek';

  @override
  String get assets => 'Objektumok';

  @override
  String get tenants => 'Bérlők';

  @override
  String get auditLogs => 'Ellenőrzési naplók';

  @override
  String get noCustomersFound => 'Nem található ügyfél';

  @override
  String get noAssetsFound => 'Nem található objektum';

  @override
  String get noTenantsFound => 'Nem található bérlő';

  @override
  String get noDevicesFound => 'Nem található eszköz';

  @override
  String get noAuditLogsFound => 'Nem található ellenőrzési napló';

  @override
  String get logout => 'Kijelentkezés';

  @override
  String get login => 'Bejelentkezés';

  @override
  String get loginToYourAccount => 'Jelentkezzen be a fiókjába';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalidText => 'Érvénytelen e-mail-formátum.';

  @override
  String get username => 'felhasználónév';

  @override
  String get password => 'Jelszó';

  @override
  String get passwordForgotText => 'Elfelejtette a jelszavát?';

  @override
  String get passwordReset => 'Jelszó visszaállítása';

  @override
  String get passwordResetText =>
      'Adja meg a fiókjához tartozó e-mail-címet, és küldünk egy e-mailt a jelszó-visszaállítási hivatkozással';

  @override
  String get requestPasswordReset => 'Jelszó-visszaállítás kérése';

  @override
  String get emailVersificationSuccessfullySentNotification =>
      'Az e-mail-cím ellenőrzésére szolgáló hivatkozás sikeresen elküldve!';

  @override
  String get or => 'VAGY';

  @override
  String get no => 'Nem';

  @override
  String get yes => 'Igen';

  @override
  String get title => 'Megnevezés';

  @override
  String get country => 'Ország';

  @override
  String get city => 'Város';

  @override
  String get stateOrProvince => 'Állam / megye';

  @override
  String get postalCode => 'Irányítószám';

  @override
  String get address => 'Cím';

  @override
  String get address2 => 'Cím 2';

  @override
  String get phone => 'Telefon';

  @override
  String get alarmClearTitle => 'Riasztás lezárása';

  @override
  String get alarmClearText => 'Biztosan lezárja a riasztást?';

  @override
  String get alarmAcknowledgeTitle => 'Riasztás nyugtázása';

  @override
  String get alarmAcknowledgeText => 'Biztosan nyugtázza a riasztást?';

  @override
  String get assetName => 'Objektumnév';

  @override
  String get type => 'Típus';

  @override
  String get label => 'Címke';

  @override
  String get auditLogDetails => 'Ellenőrzési napló részletei';

  @override
  String get customerDetails => 'Ügyfél részletei';

  @override
  String get assetDetails => 'Objektum részletei';

  @override
  String get tenantDetails => 'Bérlő részletei';

  @override
  String get entityType => 'Entitástípus';

  @override
  String get actionData => 'Művelet adatai';

  @override
  String get failureDetails => 'Hiba részletei';

  @override
  String get allDevices => 'Összes eszköz';

  @override
  String get active => 'Aktív';

  @override
  String get inactive => 'Inaktív';

  @override
  String get deviceActive => 'Aktív';

  @override
  String get deviceInactive => 'Inaktív';

  @override
  String get activeDevices => 'Aktív';

  @override
  String get inactiveDevices => 'Inaktív';

  @override
  String get alarmStatusActiveAcknowledged => 'Aktív, nyugtázott';

  @override
  String get alarmStatusActiveUnacknowledged => 'Aktív, nem nyugtázott';

  @override
  String get alarmStatusClearedAcknowledged => 'Lezárt, nyugtázott';

  @override
  String get alarmStatusClearedUnacknowledged => 'Lezárt, nem nyugtázott';

  @override
  String get alarmStatusFilterActive => 'Aktív';

  @override
  String get systemAdministrator => 'Rendszergazda';

  @override
  String get tenantAdministrator => 'Bérlői rendszergazda';

  @override
  String get customer => 'Ügyfél';

  @override
  String get changePassword => 'Jelszó módosítása';

  @override
  String get currentPasswordRequireText =>
      'A jelenlegi jelszó megadása kötelező.';

  @override
  String get currentPassword => 'Jelenlegi jelszó';

  @override
  String get newPasswordRequireText => 'Az új jelszó megadása kötelező.';

  @override
  String get newPassword => 'Új jelszó';

  @override
  String get newPassword2RequireText =>
      'Az új jelszó ismételt megadása kötelező.';

  @override
  String get newPassword2 => 'Új jelszó megerősítése';

  @override
  String get passwordErrorNotification =>
      'A megadott jelszavaknak egyezniük kell!';

  @override
  String get profileSuccessNotification => 'A profil sikeresen módosítva';

  @override
  String get passwordSuccessNotification => 'A jelszó sikeresen módosítva';

  @override
  String get notImplemented => 'Nincs megvalósítva!';

  @override
  String get listIsEmptyText => 'A lista jelenleg üres.';

  @override
  String get tryAgain => 'Újrapróbálkozás';

  @override
  String get verifyYourIdentity => 'Személyazonosság ellenőrzése';

  @override
  String get continueText => 'Folytatás';

  @override
  String get resendCode => 'Kód újraküldése';

  @override
  String resendCodeWait(num time) {
    String _temp0 = intl.Intl.pluralLogic(
      time,
      locale: localeName,
      other: '$time másodperc',
      one: '$time másodperc',
    );
    return 'Kód újraküldése $_temp0 múlva';
  }

  @override
  String get totpAuthDescription =>
      'Kérjük, adja meg a hitelesítő alkalmazásában látható biztonsági kódot.';

  @override
  String smsAuthDescription(Object contact) {
    return 'Biztonsági kódot küldtünk a(z) $contact telefonszámra.';
  }

  @override
  String emailAuthDescription(Object contact) {
    return 'Biztonsági kódot küldtünk a(z) $contact e-mail-címre.';
  }

  @override
  String get backupCodeAuthDescription =>
      'Kérjük, adja meg az egyik tartalékkódját.';

  @override
  String get toptAuthPlaceholder => 'Kód';

  @override
  String get smsAuthPlaceholder => 'SMS-kód';

  @override
  String get emailAuthPlaceholder => 'E-mail-kód';

  @override
  String get backupCodeAuthPlaceholder => 'Tartalékkód';

  @override
  String get verificationCodeIncorrect => 'Az ellenőrző kód helytelen';

  @override
  String get verificationCodeManyRequest =>
      'Túl sok kérés az ellenőrző kód ellenőrzésekor';

  @override
  String get tryAnotherWay => 'Másik mód kipróbálása';

  @override
  String get selectWayToVerify => 'Ellenőrzési mód kiválasztása';

  @override
  String get mfaProviderTopt => 'Hitelesítő alkalmazás';

  @override
  String get mfaProviderSms => 'SMS';

  @override
  String get mfaProviderEmail => 'E-mail';

  @override
  String get mfaProviderBackupCode => 'Tartalékkód';

  @override
  String get newUserText => 'Új felhasználó?';

  @override
  String get createAccount => 'Fiók létrehozása';

  @override
  String get emailVerification => 'E-mail-cím ellenőrzése';

  @override
  String get emailVerificationSentText =>
      'Az ellenőrzési adatokat tartalmazó e-mailt elküldtük a megadott e-mail-címre ';

  @override
  String get emailVerificationInstructionsText =>
      'Kérjük, kövesse az e-mailben található utasításokat a regisztráció befejezéséhez. Megjegyzés: ha egy ideje nem kapta meg az e-mailt, ellenőrizze a „spam” mappát, vagy küldje el újra az e-mailt az „Újraküldés” gombra kattintva.';

  @override
  String get resend => 'Újraküldés';

  @override
  String get activatingAccount => 'Fiók aktiválása...';

  @override
  String get accountActivated => 'A fiók aktiválása sikeres!';

  @override
  String get emailVerified => 'E-mail-cím ellenőrizve';

  @override
  String get activatingAccountText =>
      'Fiókja aktiválása folyamatban van.\nKérjük, várjon...';

  @override
  String accountActivatedText(Object appTitle) {
    return 'Gratulálunk!\nFiókja aktiválva lett a(z) $appTitle rendszerben.\nMost már bejelentkezhet a(z) $appTitle munkaterületére.';
  }

  @override
  String get privacyPolicy => 'Adatvédelmi szabályzat';

  @override
  String get cancel => 'Mégse';

  @override
  String get accept => 'Elfogadás';

  @override
  String get termsOfUse => 'Felhasználási feltételek';

  @override
  String get firstName => 'Utónév';

  @override
  String get lastName => 'Vezetéknév';

  @override
  String get imNotARobot => 'Nem vagyok robot';

  @override
  String get signUp => 'Regisztráció';

  @override
  String get alreadyHaveAnAccount => 'Már van fiókja?';

  @override
  String get signIn => 'Bejelentkezés';

  @override
  String get inactiveUserAlreadyExists => 'Már létezik inaktív felhasználó';

  @override
  String get inactiveUserAlreadyExistsMessage =>
      'Már létezik regisztrált felhasználó nem ellenőrzött e-mail-címmel.\nKattintson az „Újraküldés” gombra, ha újra el szeretné küldeni az ellenőrző e-mailt.';

  @override
  String get assignee => 'Felelős';

  @override
  String get alarmTypes => 'Riasztástípusok';

  @override
  String get details => 'Részletek';

  @override
  String get status => 'Állapot';

  @override
  String get severity => 'Súlyosság';

  @override
  String get originator => 'Kezdeményező';

  @override
  String get startTime => 'Kezdés ideje';

  @override
  String get duration => 'Időtartam';

  @override
  String durationDays(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value nap',
      one: '$value nap',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value óra',
      one: '$value óra',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value perc',
      one: '$value perc',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value másodperc',
      one: '$value másodperc',
    );
    return '$_temp0';
  }

  @override
  String get viewDashboard => 'Irányítópult megtekintése';

  @override
  String get activity => 'Tevékenység';

  @override
  String get addCommentMessage => 'Megjegyzés hozzáadása...';

  @override
  String get clear => 'Lezárás';

  @override
  String get acknowledge => 'Nyugtázás';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get editProfile => 'Profil szerkesztése';

  @override
  String get delete => 'Törlés';

  @override
  String get edited => 'Szerkesztve';

  @override
  String get deleteComment => 'Megjegyzés törlése';

  @override
  String get areYouSure => 'Biztos benne?';

  @override
  String get noResultsFound => 'Nincs találat';

  @override
  String get tryRefiningYourQuery => 'Próbálja meg pontosítani a keresést';

  @override
  String get failedToLoadTheList => 'Nem sikerült betölteni a listát';

  @override
  String get tryRefreshing => 'Kérjük, próbálja meg frissíteni';

  @override
  String get refresh => 'Frissítés';

  @override
  String get users => 'Felhasználók';

  @override
  String get unassigned => 'Nincs hozzárendelve';

  @override
  String get failedToLoadAlarmDetails =>
      'Nem sikerült betölteni a riasztás részleteit';

  @override
  String get somethingWentWrong => 'Hiba történt';

  @override
  String get chooseRegion => 'Régió kiválasztása';

  @override
  String get regions => 'Régiók';

  @override
  String get selectRegion => 'Régió kiválasztása';

  @override
  String get northAmerica => 'Észak-Amerika';

  @override
  String get europe => 'Európa';

  @override
  String get northAmericaRegionShort => 'Észak-Virginia';

  @override
  String get europeRegionShort => 'Frankfurt';

  @override
  String get deviceList => 'Eszközlista';

  @override
  String dashboards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Irányítópultok',
      one: 'Irányítópult',
    );
    return '$_temp0';
  }

  @override
  String get updateRequired => 'Frissítés szükséges';

  @override
  String updateTo(Object version) {
    return 'Frissítés erre a verzióra: $version';
  }

  @override
  String get next => 'Tovább';

  @override
  String get confirmation => 'Megerősítés';

  @override
  String get wifiPassword => 'Wi-Fi-jelszó';

  @override
  String wifiHelpMessage(Object deviceName) {
    return 'A(z) $deviceName eszköz beállításának folytatásához adja meg a hálózat hitelesítő adatait.';
  }

  @override
  String wifiPasswordMessage(Object network) {
    return 'Adja meg a(z) $network hálózat jelszavát';
  }

  @override
  String permissionsNotEnoughMessage(Object permissions) {
    return 'Nincs elegendő engedélye a folytatáshoz: „$permissions”. Adja meg a szükséges engedélyeket, majd koppintson az „Újrapróbálkozás” gombra.';
  }

  @override
  String get sendingWifiCredentials => 'Wi-Fi hitelesítő adatok küldése';

  @override
  String get confirmingWifiConnection => 'Wi-Fi-kapcsolat megerősítése';

  @override
  String get provisionedSuccessfully =>
      'Az eszköz kiépítése sikeresen megtörtént';

  @override
  String get returnToDashboard => 'Vissza az irányítópultra';

  @override
  String cannotEstablishSession(Object deviceName) {
    return 'Nem sikerült munkamenetet létesíteni a(z) $deviceName eszközzel. Kérjük, próbálja újra';
  }

  @override
  String get claimingDevice => 'Eszköz átvétele';

  @override
  String get claimingMessageSuccess =>
      'Az eszköz átvétele\nsikeresen megtörtént';

  @override
  String openAppSettingsToGrantPermissionMessage(Object permissions) {
    return 'Nem rendelkezik elegendő engedéllyel („$permissions”) a folytatáshoz. Nyissa meg az alkalmazás beállításait, adja meg az engedélyeket, majd koppintson az „Újrapróbálkozás” gombra.';
  }

  @override
  String get scanACode => 'Kód beolvasása';

  @override
  String get allowAccess => 'Hozzáférés engedélyezése';

  @override
  String get toggleCamera => 'Kamera váltása';

  @override
  String get toggleFlash => 'Vaku be-/kikapcsolása';

  @override
  String get unableToUseCamera => 'A kamera nem használható';

  @override
  String get openSettingsAndGrantAccessToCameraToContinue =>
      'A folytatáshoz nyissa meg a beállításokat, és adjon hozzáférést a kamerához';

  @override
  String get notFound => 'Nem található';

  @override
  String routeNotDefined(Object name) {
    return 'Nem definiált útvonal: $name';
  }

  @override
  String get loginWith => 'BEJELENTKEZÉS A KÖVETKEZŐVEL';

  @override
  String get scanQrCode => 'QR-kód beolvasása';

  @override
  String get searchResults => 'Keresési találatok';

  @override
  String get viewAll => 'Összes megjelenítése';

  @override
  String get requestedEntityDoesNotExists => 'A kért entitás nem létezik.';

  @override
  String get noAlarmsFound => 'Nem található riasztás';

  @override
  String get filters => 'Szűrők';

  @override
  String get alarmStatusList => 'Riasztási állapotok listája';

  @override
  String get alarmSeverityList => 'Riasztási súlyosságok listája';

  @override
  String get cleared => 'Lezárt';

  @override
  String get acknowledged => 'Nyugtázott';

  @override
  String get unacknowledged => 'Nem nyugtázott';

  @override
  String get critical => 'Kritikus';

  @override
  String get major => 'Súlyos';

  @override
  String get minor => 'Kisebb';

  @override
  String get warning => 'Figyelmeztetés';

  @override
  String get indeterminate => 'Meghatározatlan';

  @override
  String searchUsers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Felhasználók keresése',
      one: 'Felhasználó keresése',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'Visszaállítás';

  @override
  String get update => 'Alkalmaz';

  @override
  String get alarmTypeList => 'Riasztástípusok listája';

  @override
  String get anyType => 'Bármely típus';

  @override
  String get plusAlarmType => '+ Riasztástípus';

  @override
  String get all => 'Összes';

  @override
  String get allNotifications => 'Összes';

  @override
  String get unread => 'Olvasatlan';

  @override
  String get close => 'Bezárás';

  @override
  String get fatalError => 'Végzetes hiba';

  @override
  String get unknownError => 'Ismeretlen hiba.';

  @override
  String get sessionExpired => 'A munkamenet lejárt';

  @override
  String get fatalApplicationErrorOccurred =>
      'Végzetes alkalmazáshiba történt:';

  @override
  String get connectionError => 'Kapcsolódási hiba';

  @override
  String get failedToConnectToServer => 'Nem sikerült csatlakozni a szerverhez';

  @override
  String get retry => 'Újrapróbálkozás';

  @override
  String get mobileDashboardShouldBeConfiguredInDeviceProfile =>
      'A mobil irányítópultot az eszközprofilban kell konfigurálni!';

  @override
  String get openWifiSettings => 'Wi-Fi-beállítások megnyitása';

  @override
  String get connectToTheWifiYouUsuallyUse =>
      'Csatlakozzon a szokásosan használt Wi-Fi-hálózathoz';

  @override
  String get returnToTheAppAndTapReadyButton =>
      'Térjen vissza az alkalmazásba, és koppintson a Kész gombra';

  @override
  String get pleaseFollowTheNextStepsToReconnectnyourPhoneToYour =>
      'Kövesse az alábbi lépéseket, hogy a telefonját\nújra csatlakoztassa a szokásos Wi-Fi-hálózatához';

  @override
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator =>
      'A leküldéses értesítések nincsenek beállítva.\nKérjük, forduljon a rendszergazdához.';

  @override
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase =>
      'A Firebase nincs beállítva.\n A beállítás módjáról a Firebase hivatalos dokumentációjában\n tájékozódhat.';

  @override
  String get markAllAsRead => 'Összes megjelölése olvasottként';

  @override
  String get profile => 'Profil';

  @override
  String cantLaunchUrlLink(String link) {
    return 'Az URL nem nyitható meg: $link';
  }

  @override
  String get noDashboardsFound => 'Nem található irányítópult';

  @override
  String get openAppSettings => 'Alkalmazásbeállítások megnyitása';

  @override
  String get connectingToDevice => 'Csatlakozás az eszközhöz folyamatban';

  @override
  String get connectToDevice => 'Csatlakozás az eszközhöz';

  @override
  String get selectWifiNetwork => 'Wi-Fi-hálózat kiválasztása';

  @override
  String get deviceProvisioning => 'Eszközkiépítés';

  @override
  String get permissions => 'Engedélyek';

  @override
  String get unableConnectToDevice => 'Nem sikerült csatlakozni az eszközhöz';

  @override
  String get deviceNotAbleToFindWifiNearby =>
      'Az eszköz nem talál Wi-Fi-hálózatot a közelben';

  @override
  String connectionToTheWifiNetworkFailednpleaseEnsureThatYour(Object name) {
    return 'Nem sikerült csatlakozni a(z) $name Wi-Fi-hálózathoz.\nGyőződjön meg arról, hogy a telefonja csatlakozik az eszköz Wi-Fi-hálózatához, és hogy a telefon beállításaiban engedélyezve van a helyi hálózati hozzáférés ehhez az alkalmazáshoz.';
  }

  @override
  String unableConnectToWifiBecauseNetworksWasntFoundByDevice(Object name) {
    return 'Nem sikerült csatlakozni a Wi-Fi-hálózathoz, mert a(z) $name eszköz nem talált hálózatot';
  }

  @override
  String get pleaseFollowTheNextStepsToConnectYourPhoneTo =>
      'Kövesse az alábbi lépéseket, hogy a telefonját csatlakoztassa az eszközhöz';

  @override
  String connectToWifiSimilarToWifiname(Object wifiName) {
    return 'Csatlakozzon egy ehhez hasonló Wi-Fi-hálózathoz: $wifiName';
  }

  @override
  String get ready => 'Kész';

  @override
  String get exitDeviceProvisioning => 'Kilépés az eszközkiépítésből';

  @override
  String get noNotificationsFound => 'Nem található értesítés';

  @override
  String get markAsRead => 'Megjelölés olvasottként';

  @override
  String get url => 'URL';

  @override
  String get pleaseScanQrCodeOnYourDevice =>
      'Olvassa be az eszközön található QR-kódot';

  @override
  String get search => 'Keresés';

  @override
  String get tenant => 'Bérlő';

  @override
  String get tenantProfile => 'Bérlőprofil';

  @override
  String get user => 'Felhasználó';

  @override
  String get asset => 'Objektum';

  @override
  String get deviceProfile => 'Eszközprofil';

  @override
  String get assetProfile => 'Objektumprofil';

  @override
  String alarms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Riasztások',
      one: 'Riasztás',
    );
    return '$_temp0';
  }

  @override
  String get ruleChain => 'Szabálylánc';

  @override
  String get ruleNode => 'Szabálycsomópont';

  @override
  String get edge => 'Edge';

  @override
  String get entityView => 'Entitásnézet';

  @override
  String get widgetsBundle => 'Widgetcsomag';

  @override
  String get widgetType => 'Widgettípus';

  @override
  String get apiUsageState => 'API-használati állapot';

  @override
  String get tbResource => 'Erőforrás';

  @override
  String get otaPackage => 'OTA-csomag';

  @override
  String get rpc => 'RPC';

  @override
  String get queue => 'Üzenetsor';

  @override
  String get notificationTarget => 'Értesítés címzettje';

  @override
  String get notificationTemplate => 'Értesítési sablon';

  @override
  String get notificationRequest => 'Értesítési kérés';

  @override
  String notifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Értesítések',
      one: 'Értesítés',
    );
    return '$_temp0';
  }

  @override
  String get notificationRule => 'Értesítési szabály';

  @override
  String get entityGroup => 'Entitáscsoport';

  @override
  String get converter => 'Konverter';

  @override
  String get integration => 'Integráció';

  @override
  String get schedulerEvent => 'Ütemezett esemény';

  @override
  String get blobEntity => 'Blob-entitás';

  @override
  String get role => 'Szerepkör';

  @override
  String get groupPermission => 'Csoportengedély';

  @override
  String get actionStatusSuccess => 'Sikeres';

  @override
  String get actionStatusFailure => 'Sikertelen';

  @override
  String get actionTypeAdded => 'Hozzáadva';

  @override
  String get actionTypeDeleted => 'Törölve';

  @override
  String get actionTypeUpdated => 'Módosítva';

  @override
  String get actionTypeAttributesUpdated => 'Attribútumok módosítva';

  @override
  String get actionTypeAttributesDeleted => 'Attribútumok törölve';

  @override
  String get actionTypeRpcCall => 'RPC-hívás';

  @override
  String get actionTypeCredentialsUpdated => 'Hitelesítő adatok módosítva';

  @override
  String get actionTypeAssignedToCustomer => 'Ügyfélhez rendelve';

  @override
  String get actionTypeUnassignedFromCustomer =>
      'Ügyfélhez rendelés megszüntetve';

  @override
  String get actionTypeActivated => 'Aktiválva';

  @override
  String get actionTypeSuspended => 'Felfüggesztve';

  @override
  String get actionTypeCredentialsRead => 'Hitelesítő adatok olvasva';

  @override
  String get actionTypeAttributesRead => 'Attribútumok olvasva';

  @override
  String get actionTypeRelationAddOrUpdate => 'Reláció módosítva';

  @override
  String get actionTypeRelationDeleted => 'Reláció törölve';

  @override
  String get actionTypeRelationsDeleted => 'Összes reláció törölve';

  @override
  String get actionTypeAlarmAck => 'Riasztás nyugtázva';

  @override
  String get actionTypeAlarmClear => 'Riasztás lezárva';

  @override
  String get actionTypeAlarmDelete => 'Riasztás törölve';

  @override
  String get actionTypeAlarmAssigned => 'Riasztás hozzárendelve';

  @override
  String get actionTypeAlarmUnassigned =>
      'Riasztás hozzárendelése megszüntetve';

  @override
  String get actionTypeLogin => 'Bejelentkezés';

  @override
  String get actionTypeLogout => 'Kijelentkezés';

  @override
  String get actionTypeLockout => 'Kizárás';

  @override
  String get actionTypeAssignedFromTenant => 'Hozzárendelve bérlőtől';

  @override
  String get actionTypeAssignedToTenant => 'Hozzárendelve bérlőhöz';

  @override
  String get actionTypeProvisionSuccess => 'Eszköz kiépítve';

  @override
  String get actionTypeProvisionFailure => 'Az eszköz kiépítése sikertelen';

  @override
  String get actionTypeTimeseriesUpdated => 'Telemetria módosítva';

  @override
  String get actionTypeTimeseriesDeleted => 'Telemetria törölve';

  @override
  String get actionTypeAssignedToEdge => 'Edge-példányhoz rendelve';

  @override
  String get actionTypeUnassignedFromEdge =>
      'Edge-példányhoz rendelés megszüntetve';

  @override
  String get actionTypeAddedComment => 'Megjegyzés hozzáadva';

  @override
  String get actionTypeUpdatedComment => 'Megjegyzés módosítva';

  @override
  String get actionTypeDeletedComment => 'Megjegyzés törölve';

  @override
  String get actionTypeSmsSent => 'SMS elküldve';

  @override
  String get actionTypeAddedToEntityGroup => 'Hozzáadva entitáscsoporthoz';

  @override
  String get actionTypeRemovedFromEntityGroup =>
      'Eltávolítva entitáscsoportból';

  @override
  String get actionTypeRestApiRuleEngineCall => 'Szabálymotor REST API-hívás';

  @override
  String get actionTypeMadePublic => 'Nyilvánossá téve';

  @override
  String get actionTypeMadePrivate => 'Priváttá téve';

  @override
  String get actionTypeChangeOwner => 'Tulajdonos módosítva';

  @override
  String get youDontHavePermissionsToPerformThisOperation =>
      'Nincs engedélye a művelet végrehajtásához!';

  @override
  String get itLooksLikeYourPermissionsArentSufficientToCompleteThis =>
      'Úgy tűnik, nincs elegendő engedélye a művelet végrehajtásához';

  @override
  String fieldIsRequired(String field) {
    return 'A(z) $field megadása kötelező.';
  }

  @override
  String get no2faProvidersFound => 'Nem található 2FA-szolgáltató';

  @override
  String get pleaseContactYourSystemAdministrator =>
      'Kérjük, forduljon a rendszergazdához';

  @override
  String errorOccured(Object e) {
    return 'Hiba történt: $e';
  }

  @override
  String get unsavedChanges => 'Nem mentett módosítások';

  @override
  String get youHaveUnsavedChangesAreYouSureYouWantTo =>
      'Nem mentett módosításai vannak. Biztosan elhagyja ezt az oldalt?';

  @override
  String get deleteAccount => 'Fiók törlése';

  @override
  String accountDeletionDialogBody(Object authority) {
    return 'Biztos benne? Törölni készül a(z) $authority fiókját.';
  }

  @override
  String get language => 'Nyelv';

  @override
  String get metricUnitSystem => 'Metrikus';

  @override
  String get imperialUnitSystem => 'Angolszász';

  @override
  String get hybridUnitSystem => 'Hibrid';

  @override
  String get autoUnitSystem => 'Automatikus';

  @override
  String get languageAuto => 'Automatikus';

  @override
  String get unitSystem => 'Mértékegységrendszer';

  @override
  String get selectCountry => 'Ország kiválasztása';

  @override
  String get hideHomeDashboardToolbar =>
      'Kezdőlap-irányítópult eszköztárának elrejtése';

  @override
  String get phoneNumberHelperText =>
      'Telefonszám E.164 formátumban, pl. +1201550123';

  @override
  String get homeDashboard => 'Kezdőlap-irányítópult';

  @override
  String get security => 'Biztonság';

  @override
  String get twofactorAuthentication => 'Kétfaktoros hitelesítés';

  @override
  String get verificationRequired => 'Ellenőrzés szükséges';

  @override
  String get twofactorAuthenticationIsRequired =>
      'A kétfaktoros hitelesítés használata kötelező';

  @override
  String get setUpAVerificationMethodToContinueWithYourLogin =>
      'A bejelentkezés folytatásához állítson be egy ellenőrzési módszert';

  @override
  String get setUpAVerificationMethod => 'Ellenőrzési módszer beállítása';

  @override
  String get totpSetupSuccessDescription =>
      'A következő bejelentkezéskor meg kell adnia egy kétfaktoros hitelesítési kódot';

  @override
  String get smsSetupSuccessDescription =>
      'A következő bejelentkezéskor a rendszer kérni fogja a telefonszámra küldött biztonsági kód megadását';

  @override
  String get emailSetupSuccessDescription =>
      'A következő bejelentkezéskor a rendszer kérni fogja az e-mail-címére küldött biztonsági kód megadását';

  @override
  String get backupCodeSetupSuccessDescription =>
      'A következő bejelentkezéskor már tartalékkódokkal is teljesítheti a kétfaktoros hitelesítést';

  @override
  String get loginToApp => 'Bejelentkezés az alkalmazásba';

  @override
  String get goBack => 'Vissza';

  @override
  String get done => 'Kész';

  @override
  String get thisWillMakeYourAccountLessSecure =>
      'Ezzel csökken a fiókja biztonsága';

  @override
  String areYouSureYouWantToDeactivate(Object providerName) {
    return 'Biztosan kikapcsolja a következőt: $providerName?';
  }

  @override
  String get yesDeactivate => 'Igen, kikapcsolás';

  @override
  String get enterAnEmailToUseAsYourAuthenticator =>
      'Adja meg a hitelesítéshez használandó e-mail-címet.';

  @override
  String get enterAPhoneNumberToUseAsYourAuthenticator =>
      'Adja meg a hitelesítéshez használandó telefonszámot';

  @override
  String get sendCode => 'Kód küldése';

  @override
  String get copy => 'Másolás';

  @override
  String get copiedToClipboard => 'Vágólapra másolva';

  @override
  String get enter6digitsKeyFromYourAppHere =>
      'Adja meg itt a 6 számjegyű kódot';

  @override
  String digitsCode(int count) {
    return '$count számjegyű kód';
  }

  @override
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode =>
      'Másolja a 32 karakteres kulcsot a hitelesítő alkalmazásába, vagy olvassa be az alábbi QR-kódot';

  @override
  String get applyChanges => 'Módosítások alkalmazása';

  @override
  String get discardChanges => 'Módosítások elvetése';

  @override
  String get yesDiscard => 'Igen, elvetés';

  @override
  String get thisActionCannotBeUndone => 'Ez a művelet nem vonható vissza';

  @override
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou =>
      'A kétfaktoros hitelesítés megvédi a fiókját a jogosulatlan hozzáféréstől. Mindössze egy biztonsági kódot kell megadnia bejelentkezéskor.';

  @override
  String get calculatedField => 'Számított mező';

  @override
  String get apiKey => 'API-kulcs';

  @override
  String get aiModel => 'AI-modell';

  @override
  String get adminSettings => 'Rendszergazdai beállítások';

  @override
  String get job => 'Feladat';

  @override
  String get mobileAppBundle => 'Mobilcsomag';

  @override
  String get mobileApp => 'Mobilalkalmazás';

  @override
  String get domain => 'Domain';

  @override
  String get oauth2Client => 'OAuth 2.0-kliens';

  @override
  String get queueStats => 'Üzenetsor-statisztika';

  @override
  String get phoneIsRequired => 'A telefonszám megadása kötelező';

  @override
  String get phoneIsInvalid => 'A telefonszám érvénytelen';

  @override
  String get postalCodeIsInvalid => 'Az irányítószám érvénytelen';

  @override
  String get addVerificationMethod => 'Ellenőrzési módszer hozzáadása';

  @override
  String get imageSavedToGallery => 'Mentve a platform „Képgaléria” moduljába';

  @override
  String get failedToSaveImage => 'A kép mentése sikertelen';

  @override
  String nSelected(int count) {
    return '$count kiválasztva';
  }

  @override
  String get selectAll => 'Összes kiválasztása';

  @override
  String failedToPerformOperation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count művelet sikertelen',
      one: '$count művelet sikertelen',
    );
    return '$_temp0';
  }

  @override
  String deleteSelectedNotifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Törli a(z) $count értesítést?',
      one: 'Törli a(z) $count értesítést?',
    );
    return '$_temp0';
  }

  @override
  String markSelectedNotificationsAsRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Megjelöli olvasottként a(z) $count értesítést?',
      one: 'Megjelöli olvasottként a(z) $count értesítést?',
    );
    return '$_temp0';
  }

  @override
  String gettingDataFromHost(Object host) {
    return 'Adatok lekérése a gazdagépről: $host';
  }

  @override
  String loggingYouIntoHost(Object host) {
    return 'Bejelentkezés a gazdagépre: $host';
  }

  @override
  String switchingToNewHost(Object host) {
    return 'Átváltás az új gazdagépre: $host';
  }

  @override
  String failedToObtainLoginTokenFromHost(Object host) {
    return 'Nem sikerült bejelentkezési tokent kérni a(z) $host gazdagéptől. Kérjük, olvasson be egy új QR-kódot.';
  }

  @override
  String failedToConnectToHost(Object host) {
    return 'Nem sikerült csatlakozni a(z) $host gazdagéphez';
  }

  @override
  String hostIsNotThingsBoard(Object host) {
    return 'A(z) $host gazdagép nem ThingsBoard-szerver';
  }

  @override
  String get qrCodeSessionIsNoLongerValid =>
      'A QR-kód munkamenete már nem érvényes. Kérjük, frissítse a QR-kódot, és olvassa be újra.';

  @override
  String get openThisLinkTitle => 'Megnyitja ezt a hivatkozást?';

  @override
  String get linkOpensSignInPage =>
      'Ez a hivatkozás ennek a szervernek a bejelentkezési oldalát nyitja meg. Ön kijelentkezik az aktuális szerveréről.';

  @override
  String get linkOpensSignInPageOnly =>
      'Ez a hivatkozás ennek a szervernek a bejelentkezési oldalát nyitja meg.';

  @override
  String linkSignsInAs(Object email) {
    return 'Ez a hivatkozás $email felhasználóként jelentkezteti be Önt erre a szerverre.';
  }

  @override
  String get linkSignsIn =>
      'Ez a hivatkozás bejelentkezteti Önt erre a szerverre.';

  @override
  String get serverConnectionNotSecure =>
      'Ez a szerver nem használ biztonságos kapcsolatot.';

  @override
  String get linkToOtherServerNotAllowed =>
      'Ez az alkalmazás csak a saját szerverével működik, és nem tudja megnyitni ezt a hivatkozást.';

  @override
  String get liveTrackingActive => 'Élő helykövetés';

  @override
  String get liveTrackingPaused => 'Élő követés szüneteltetve';

  @override
  String get liveTrackingFixes => 'Helymeghatározások';

  @override
  String get liveTrackingSaved => 'Mentve';

  @override
  String get liveTrackingErrors => 'Hibák';

  @override
  String liveTrackingCount(String label, int value) {
    return '$label: $value';
  }

  @override
  String get liveTrackingStop => 'Leállítás';

  @override
  String get liveTrackingPause => 'Szüneteltetés';

  @override
  String get liveTrackingResume => 'Folytatás';

  @override
  String get liveTrackingHide => 'Elrejtés';

  @override
  String get liveTrackingSessionTitle => 'Élő helykövetés';

  @override
  String get liveTrackingTarget => 'Hely mentése entitásba';

  @override
  String get liveTrackingDashboard => 'Irányítópult';

  @override
  String get liveTrackingStatus => 'Állapot';

  @override
  String get liveTrackingStarted => 'Kezdés ideje';

  @override
  String get liveTrackingLastFix => 'Legutóbbi helymeghatározás';

  @override
  String get liveTrackingLastError => 'Legutóbbi hiba';

  @override
  String get liveTrackingErrorTargetNotFound =>
      'Nem lehet menteni ebbe az entitásba – már nem létezik. A követés folytatódik; módosítsa a célt az irányítópult-műveletben.';

  @override
  String get liveTrackingErrorNoConnection =>
      'Nincs kapcsolat a szerverrel. Ezeket a helymeghatározásokat nem sikerült menteni – a mentés folytatódik, amint újra online lesz.';

  @override
  String get liveTrackingErrorUnauthorized =>
      'A munkamenete véget ért. Jelentkezzen be újra a hely mentésének folytatásához.';

  @override
  String get liveTrackingErrorSavePermissionDenied =>
      'Nem lehet menteni ebbe az entitásba – nincs hozzá engedélye. A követés folytatódik; kérje meg a rendszergazdáját, hogy adjon hozzáférést.';

  @override
  String get liveTrackingErrorSaveFailed =>
      'Nem sikerült menteni ezt a helymeghatározást a szerverre. A rendszer a következő helymeghatározásnál újrapróbálja a mentést.';

  @override
  String get liveTrackingErrorServicesDisabled =>
      'A helymeghatározási szolgáltatások ki vannak kapcsolva ezen az eszközön.';

  @override
  String get liveTrackingErrorPermissionDenied =>
      'A helyhozzáférési engedélyt elutasították.';

  @override
  String get liveTrackingErrorPermissionDeniedForever =>
      'A helyhozzáférési engedély véglegesen el van utasítva. Engedélyezze az alkalmazás beállításaiban.';

  @override
  String get liveTrackingErrorLocation => 'Nem sikerült meghatározni a helyet.';

  @override
  String get liveTrackingMenuTitle => 'Élő helykövetés';

  @override
  String get liveTrackingNoRecord =>
      'Nincs aktív követés és legutóbbi munkamenet sem.';

  @override
  String get liveTrackingLastSession => 'Legutóbbi munkamenet';

  @override
  String get liveTrackingStartAgain => 'Újraindítás';

  @override
  String get liveTrackingEnded => 'Befejezés ideje';

  @override
  String get liveTrackingEndReason => 'Befejezés oka';

  @override
  String get liveTrackingEndReasonManual => 'Kézzel leállítva';

  @override
  String get liveTrackingEndReasonMaxDuration =>
      'Elérte a maximális időtartamot';

  @override
  String get liveTrackingEndReasonInterrupted => 'Megszakítva';

  @override
  String get serverUpdateRequired => 'A szerver frissítése szükséges';

  @override
  String get backToLogin => 'Vissza a bejelentkezéshez';

  @override
  String serverRequiresVersion(String minVersion) {
    return 'Ez az alkalmazás a ThingsBoard $minVersion vagy újabb verziójával működik.';
  }

  @override
  String get serverLabel => 'Szerver';

  @override
  String get versionLabel => 'Verzió';

  @override
  String get askAdminToUpdateServer =>
      'Kérje meg a szerver rendszergazdáját, hogy frissítse a szervert.';

  @override
  String get deviceClaimFailed =>
      'Az eszköz átvétele nem sikerült. Kérjük, próbálja újra.';

  @override
  String get deviceToClaimNotFound =>
      'Az eszköz nem található. Kérjük, forduljon az eszköz szolgáltatójához.';

  @override
  String get enableAuthenticatorApp => 'Hitelesítő alkalmazás engedélyezése';

  @override
  String get enableSmsAuthenticator => 'SMS-hitelesítő engedélyezése';

  @override
  String get enableEmailAuthenticator => 'E-mail-hitelesítő engedélyezése';

  @override
  String get getBackupCode => 'Tartalékkód lekérése';

  @override
  String get twoFaTotpDescription =>
      'A hitelesítéshez használjon a telefonján olyan alkalmazást, mint a Google Authenticator, az Authy vagy a Duo. Az alkalmazás biztonsági kódot állít elő a bejelentkezéshez.';

  @override
  String get twoFaSmsDescription =>
      'A hitelesítéshez használja a telefonját. Bejelentkezéskor SMS-üzenetben küldünk Önnek egy biztonsági kódot.';

  @override
  String get twoFaEmailDescription =>
      'A hitelesítéshez használja az e-mail-címére küldött biztonsági kódot.';

  @override
  String get twoFaBackupCodeDescription =>
      'Ezekkel a kinyomtatható, egyszer használatos kódokkal akkor is bejelentkezhet, ha nincs Önnél a telefonja, például utazás közben.';

  @override
  String get openInAuthenticatorApp => 'Megnyitás hitelesítő alkalmazásban';

  @override
  String get noAuthenticatorAppFound =>
      'Nem található hitelesítő alkalmazás. Ehelyett másolja be a kulcsot az alkalmazásába.';

  @override
  String twoFaProviderEnabled(String provider) {
    return '$provider engedélyezve';
  }

  @override
  String twoFaRequiredByAdmin(String email) {
    return 'A rendszergazdája kétfaktoros hitelesítést ír elő a(z) $email fiókhoz.';
  }

  @override
  String get recommended => 'Ajánlott';

  @override
  String get addBackupCodesHint =>
      'Adjon hozzá tartalékkódokat is, hogy akkor is be tudjon jelentkezni, ha elveszíti a telefonját.';

  @override
  String get totpSecretKey => 'Titkos kulcs';

  @override
  String get backupCodesDescription =>
      'Nyomtassa ki a kódokat, hogy kéznél legyenek, amikor a fiókjába való bejelentkezéshez szüksége van rájuk. Minden tartalékkódot egyszer használhat fel.';

  @override
  String get backupCodesWarning =>
      'Ha elhagyja ezt az oldalt, ezek a kódok többé nem jeleníthetők meg. Tárolja őket biztonságosan az alábbi lehetőségek egyikével.';

  @override
  String get downloadTxt => 'Letöltés (txt)';

  @override
  String get navigateToDashboardUnavailable =>
      'Ez az irányítópult nem létezik, vagy nincs hozzáférése';
}
