// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class SSk extends S {
  SSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'ThingsBoard';

  @override
  String get home => 'Domov';

  @override
  String devices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zariadenia',
      one: 'Zariadenie',
    );
    return '$_temp0';
  }

  @override
  String get more => 'Viac';

  @override
  String get customers => 'Zákazníci';

  @override
  String get assets => 'Aktíva';

  @override
  String get tenants => 'Tenanti';

  @override
  String get auditLogs => 'Protokoly auditu';

  @override
  String get noCustomersFound => 'Nenašli sa žiadni zákazníci';

  @override
  String get noAssetsFound => 'Nenašli sa žiadne aktíva';

  @override
  String get noTenantsFound => 'Nenašli sa žiadni tenanti';

  @override
  String get noDevicesFound => 'Nenašli sa žiadne zariadenia';

  @override
  String get noAuditLogsFound => 'Nenašli sa žiadne protokoly auditu';

  @override
  String get logout => 'Odhlásiť sa';

  @override
  String get login => 'Prihlásiť sa';

  @override
  String get loginToYourAccount => 'Prihláste sa do svojho účtu';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalidText => 'Neplatný formát e-mailu.';

  @override
  String get username => 'používateľské meno';

  @override
  String get password => 'Heslo';

  @override
  String get passwordForgotText => 'Zabudli ste heslo?';

  @override
  String get passwordReset => 'Resetovať heslo';

  @override
  String get passwordResetText =>
      'Zadajte e-mail priradený k vášmu účtu a pošleme vám e-mail s odkazom na resetovanie hesla';

  @override
  String get requestPasswordReset => 'Požiadať o resetovanie hesla';

  @override
  String get emailVersificationSuccessfullySentNotification =>
      'Odkaz na overenie e-mailu bol úspešne odoslaný!';

  @override
  String get or => 'ALEBO';

  @override
  String get no => 'Nie';

  @override
  String get yes => 'Áno';

  @override
  String get title => 'Názov';

  @override
  String get country => 'Krajina';

  @override
  String get city => 'Mesto';

  @override
  String get stateOrProvince => 'Štát / provincia';

  @override
  String get postalCode => 'PSČ';

  @override
  String get address => 'Adresa';

  @override
  String get address2 => 'Adresa 2';

  @override
  String get phone => 'Telefón';

  @override
  String get alarmClearTitle => 'Vyriešiť alarm';

  @override
  String get alarmClearText => 'Naozaj chcete vyriešiť alarm?';

  @override
  String get alarmAcknowledgeTitle => 'Potvrdiť alarm';

  @override
  String get alarmAcknowledgeText => 'Naozaj chcete potvrdiť alarm?';

  @override
  String get assetName => 'Názov aktíva';

  @override
  String get type => 'Typ';

  @override
  String get label => 'Popisok';

  @override
  String get auditLogDetails => 'Podrobnosti protokolu auditu';

  @override
  String get customerDetails => 'Podrobnosti o zákazníkovi';

  @override
  String get assetDetails => 'Podrobnosti aktíva';

  @override
  String get tenantDetails => 'Podrobnosti tenanta';

  @override
  String get entityType => 'Typ entity';

  @override
  String get actionData => 'Údaje akcie';

  @override
  String get failureDetails => 'Podrobnosti zlyhania';

  @override
  String get allDevices => 'Všetky zariadenia';

  @override
  String get active => 'Aktívne';

  @override
  String get inactive => 'Neaktívne';

  @override
  String get deviceActive => 'Aktívne';

  @override
  String get deviceInactive => 'Neaktívne';

  @override
  String get activeDevices => 'Aktívne';

  @override
  String get inactiveDevices => 'Neaktívne';

  @override
  String get alarmStatusActiveAcknowledged => 'Aktívny potvrdený';

  @override
  String get alarmStatusActiveUnacknowledged => 'Aktívny nepotvrdený';

  @override
  String get alarmStatusClearedAcknowledged => 'Vyriešený potvrdený';

  @override
  String get alarmStatusClearedUnacknowledged => 'Vyriešený nepotvrdený';

  @override
  String get alarmStatusFilterActive => 'Aktívny';

  @override
  String get systemAdministrator => 'Systémový administrátor';

  @override
  String get tenantAdministrator => 'Administrátor tenanta';

  @override
  String get customer => 'Zákazník';

  @override
  String get changePassword => 'Zmeniť heslo';

  @override
  String get currentPasswordRequireText => 'Aktuálne heslo je povinné.';

  @override
  String get currentPassword => 'Aktuálne heslo';

  @override
  String get newPasswordRequireText => 'Nové heslo je povinné.';

  @override
  String get newPassword => 'Nové heslo';

  @override
  String get newPassword2RequireText => 'Potvrdenie nového hesla je povinné.';

  @override
  String get newPassword2 => 'Potvrdenie nového hesla';

  @override
  String get passwordErrorNotification => 'Zadané heslá sa musia zhodovať!';

  @override
  String get profileSuccessNotification => 'Profil bol úspešne aktualizovaný';

  @override
  String get passwordSuccessNotification => 'Heslo bolo úspešne zmenené';

  @override
  String get notImplemented => 'Neimplementované!';

  @override
  String get listIsEmptyText => 'Zoznam je momentálne prázdny.';

  @override
  String get tryAgain => 'Skúsiť znova';

  @override
  String get verifyYourIdentity => 'Overte svoju totožnosť';

  @override
  String get continueText => 'Pokračovať';

  @override
  String get resendCode => 'Znova odoslať kód';

  @override
  String resendCodeWait(num time) {
    String _temp0 = intl.Intl.pluralLogic(
      time,
      locale: localeName,
      other: '$time sekúnd',
      many: '$time sekundy',
      few: '$time sekundy',
      one: '$time sekundu',
    );
    return 'Znova odoslať kód o $_temp0';
  }

  @override
  String get totpAuthDescription =>
      'Zadajte bezpečnostný kód z vašej overovacej aplikácie.';

  @override
  String smsAuthDescription(Object contact) {
    return 'Bezpečnostný kód bol odoslaný na váš telefón s číslom $contact.';
  }

  @override
  String emailAuthDescription(Object contact) {
    return 'Bezpečnostný kód bol odoslaný na vašu e-mailovú adresu $contact.';
  }

  @override
  String get backupCodeAuthDescription =>
      'Zadajte jeden z vašich záložných kódov.';

  @override
  String get toptAuthPlaceholder => 'Kód';

  @override
  String get smsAuthPlaceholder => 'Kód zo SMS';

  @override
  String get emailAuthPlaceholder => 'Kód z e-mailu';

  @override
  String get backupCodeAuthPlaceholder => 'Záložný kód';

  @override
  String get verificationCodeIncorrect => 'Overovací kód je nesprávny';

  @override
  String get verificationCodeManyRequest =>
      'Príliš veľa pokusov o overenie kódu';

  @override
  String get tryAnotherWay => 'Skúsiť iný spôsob';

  @override
  String get selectWayToVerify => 'Vyberte spôsob overenia';

  @override
  String get mfaProviderTopt => 'Overovacia aplikácia';

  @override
  String get mfaProviderSms => 'SMS';

  @override
  String get mfaProviderEmail => 'E-mail';

  @override
  String get mfaProviderBackupCode => 'Záložný kód';

  @override
  String get newUserText => 'Nový používateľ?';

  @override
  String get createAccount => 'Vytvoriť účet';

  @override
  String get emailVerification => 'Overenie e-mailu';

  @override
  String get emailVerificationSentText =>
      'E-mail s podrobnosťami overenia bol odoslaný na zadanú e-mailovú adresu ';

  @override
  String get emailVerificationInstructionsText =>
      'Postupujte podľa pokynov uvedených v e-maile, aby ste dokončili registráciu. Poznámka: ak e-mail dlhšie nevidíte, skontrolujte priečinok „spam“ alebo skúste e-mail odoslať znova kliknutím na tlačidlo „Odoslať znova“.';

  @override
  String get resend => 'Odoslať znova';

  @override
  String get activatingAccount => 'Prebieha aktivácia účtu...';

  @override
  String get accountActivated => 'Účet bol úspešne aktivovaný!';

  @override
  String get emailVerified => 'E-mail overený';

  @override
  String get activatingAccountText =>
      'Váš účet sa práve aktivuje.\nPočkajte, prosím...';

  @override
  String accountActivatedText(Object appTitle) {
    return 'Gratulujeme!\nVáš účet $appTitle bol aktivovaný.\nTeraz sa môžete prihlásiť do svojho priestoru $appTitle.';
  }

  @override
  String get privacyPolicy => 'Zásady ochrany osobných údajov';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get accept => 'Prijať';

  @override
  String get termsOfUse => 'Podmienky používania';

  @override
  String get firstName => 'Meno';

  @override
  String get lastName => 'Priezvisko';

  @override
  String get imNotARobot => 'Nie som robot';

  @override
  String get signUp => 'Zaregistrovať sa';

  @override
  String get alreadyHaveAnAccount => 'Už máte účet?';

  @override
  String get signIn => 'Prihlásiť sa';

  @override
  String get inactiveUserAlreadyExists => 'Neaktívny používateľ už existuje';

  @override
  String get inactiveUserAlreadyExistsMessage =>
      'Už existuje registrovaný používateľ s neoverenou e-mailovou adresou.\nAk chcete overovací e-mail odoslať znova, kliknite na tlačidlo „Odoslať znova“.';

  @override
  String get assignee => 'Priradený používateľ';

  @override
  String get alarmTypes => 'Typy alarmov';

  @override
  String get details => 'Podrobnosti';

  @override
  String get status => 'Stav';

  @override
  String get severity => 'Závažnosť';

  @override
  String get originator => 'Pôvodca';

  @override
  String get startTime => 'Čas začiatku';

  @override
  String get duration => 'Trvanie';

  @override
  String durationDays(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value dní',
      many: '$value dňa',
      few: '$value dni',
      one: '$value deň',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value hodín',
      many: '$value hodiny',
      few: '$value hodiny',
      one: '$value hodina',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value minút',
      many: '$value minúty',
      few: '$value minúty',
      one: '$value minúta',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value sekúnd',
      many: '$value sekundy',
      few: '$value sekundy',
      one: '$value sekunda',
    );
    return '$_temp0';
  }

  @override
  String get viewDashboard => 'Zobraziť dashboard';

  @override
  String get activity => 'Aktivita';

  @override
  String get addCommentMessage => 'Pridajte komentár...';

  @override
  String get clear => 'Vyriešiť';

  @override
  String get acknowledge => 'Potvrdiť';

  @override
  String get edit => 'Upraviť';

  @override
  String get editProfile => 'Upraviť profil';

  @override
  String get delete => 'Odstrániť';

  @override
  String get edited => 'Upravené';

  @override
  String get deleteComment => 'Odstrániť komentár';

  @override
  String get areYouSure => 'Naozaj?';

  @override
  String get noResultsFound => 'Nenašli sa žiadne výsledky';

  @override
  String get tryRefiningYourQuery => 'Skúste upresniť dopyt';

  @override
  String get failedToLoadTheList => 'Zoznam sa nepodarilo načítať';

  @override
  String get tryRefreshing => 'Skúste obnoviť';

  @override
  String get refresh => 'Obnoviť';

  @override
  String get users => 'Používatelia';

  @override
  String get unassigned => 'Nepriradené';

  @override
  String get failedToLoadAlarmDetails =>
      'Podrobnosti alarmu sa nepodarilo načítať';

  @override
  String get somethingWentWrong => 'Niečo sa pokazilo';

  @override
  String get chooseRegion => 'Vyberte región';

  @override
  String get regions => 'Regióny';

  @override
  String get selectRegion => 'Vybrať región';

  @override
  String get northAmerica => 'Severná Amerika';

  @override
  String get europe => 'Európa';

  @override
  String get northAmericaRegionShort => 'S. Virgínia';

  @override
  String get europeRegionShort => 'Frankfurt';

  @override
  String get deviceList => 'Zoznam zariadení';

  @override
  String dashboards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dashboardy',
      one: 'Dashboard',
    );
    return '$_temp0';
  }

  @override
  String get updateRequired => 'Vyžaduje sa aktualizácia';

  @override
  String updateTo(Object version) {
    return 'Aktualizovať na $version';
  }

  @override
  String get next => 'Ďalej';

  @override
  String get confirmation => 'Potvrdenie';

  @override
  String get wifiPassword => 'Heslo Wi-Fi';

  @override
  String wifiHelpMessage(Object deviceName) {
    return 'Ak chcete pokračovať v nastavení zariadenia $deviceName, zadajte prihlasovacie údaje k vašej sieti.';
  }

  @override
  String wifiPasswordMessage(Object network) {
    return 'Zadajte heslo pre $network';
  }

  @override
  String permissionsNotEnoughMessage(Object permissions) {
    return 'Na pokračovanie nemáte dostatočné oprávnenia pre „$permissions“. Udeľte požadované oprávnenia a ťuknite na „Skúsiť znova“.';
  }

  @override
  String get sendingWifiCredentials =>
      'Odosielajú sa prihlasovacie údaje Wi-Fi';

  @override
  String get confirmingWifiConnection => 'Potvrdzuje sa pripojenie Wi-Fi';

  @override
  String get provisionedSuccessfully => 'Zariadenie bolo úspešne zriadené';

  @override
  String get returnToDashboard => 'Vrátiť sa na dashboard';

  @override
  String cannotEstablishSession(Object deviceName) {
    return 'Nie je možné nadviazať reláciu so zariadením $deviceName. Skúste to znova';
  }

  @override
  String get claimingDevice => 'Preberanie zariadenia';

  @override
  String get claimingMessageSuccess => 'Zariadenie bolo\núspešne prevzaté';

  @override
  String openAppSettingsToGrantPermissionMessage(Object permissions) {
    return 'Na pokračovanie nemáte dostatočné oprávnenia pre „$permissions“. Otvorte nastavenia aplikácie, udeľte oprávnenia a ťuknite na „Skúsiť znova“.';
  }

  @override
  String get scanACode => 'Naskenovať kód';

  @override
  String get allowAccess => 'Povoliť prístup';

  @override
  String get toggleCamera => 'Prepnúť kameru';

  @override
  String get toggleFlash => 'Prepnúť blesk';

  @override
  String get unableToUseCamera => 'Kameru nie je možné použiť';

  @override
  String get openSettingsAndGrantAccessToCameraToContinue =>
      'Ak chcete pokračovať, otvorte nastavenia a povoľte prístup ku kamere';

  @override
  String get notFound => 'Nenájdené';

  @override
  String routeNotDefined(Object name) {
    return 'Trasa nie je definovaná: $name';
  }

  @override
  String get loginWith => 'PRIHLÁSIŤ SA POMOCOU';

  @override
  String get scanQrCode => 'Naskenovať QR kód';

  @override
  String get searchResults => 'Výsledky hľadania';

  @override
  String get viewAll => 'Zobraziť všetko';

  @override
  String get requestedEntityDoesNotExists => 'Požadovaná entita neexistuje.';

  @override
  String get noAlarmsFound => 'Nenašli sa žiadne alarmy';

  @override
  String get filters => 'Filtre';

  @override
  String get alarmStatusList => 'Zoznam stavov alarmu';

  @override
  String get alarmSeverityList => 'Zoznam závažností alarmov';

  @override
  String get cleared => 'Vyriešený';

  @override
  String get acknowledged => 'Potvrdený';

  @override
  String get unacknowledged => 'Nepotvrdený';

  @override
  String get critical => 'Kritická';

  @override
  String get major => 'Vysoká';

  @override
  String get minor => 'Nízka';

  @override
  String get warning => 'Varovná';

  @override
  String get indeterminate => 'Neurčená';

  @override
  String searchUsers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hľadať používateľov',
      one: 'Hľadať používateľa',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'Resetovať';

  @override
  String get update => 'Aktualizovať';

  @override
  String get alarmTypeList => 'Zoznam typov alarmov';

  @override
  String get anyType => 'Ľubovoľný typ';

  @override
  String get plusAlarmType => '+ Typ alarmu';

  @override
  String get all => 'Všetci';

  @override
  String get allNotifications => 'Všetky';

  @override
  String get unread => 'Neprečítané';

  @override
  String get close => 'Zatvoriť';

  @override
  String get fatalError => 'Kritická chyba';

  @override
  String get unknownError => 'Neznáma chyba.';

  @override
  String get sessionExpired => 'Platnosť relácie vypršala';

  @override
  String get fatalApplicationErrorOccurred =>
      'Vyskytla sa kritická chyba aplikácie:';

  @override
  String get connectionError => 'Chyba pripojenia';

  @override
  String get failedToConnectToServer => 'Nepodarilo sa pripojiť k serveru';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String get mobileDashboardShouldBeConfiguredInDeviceProfile =>
      'Mobilný dashboard by mal byť nakonfigurovaný v profile zariadenia!';

  @override
  String get openWifiSettings => 'Otvoriť nastavenia Wi-Fi';

  @override
  String get connectToTheWifiYouUsuallyUse =>
      'Pripojte sa k sieti Wi-Fi, ktorú zvyčajne používate';

  @override
  String get returnToTheAppAndTapReadyButton =>
      'Vráťte sa do aplikácie a ťuknite na tlačidlo Pripravené';

  @override
  String get pleaseFollowTheNextStepsToReconnectnyourPhoneToYour =>
      'Postupujte podľa nasledujúcich krokov a znova pripojte\nsvoj telefón k bežnej sieti Wi-Fi';

  @override
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator =>
      'Push notifikácie nie sú nakonfigurované.\nObráťte sa na správcu systému.';

  @override
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase =>
      'Firebase nie je nakonfigurovaný.\n Pokyny, ako to urobiť, nájdete v oficiálnej\n dokumentácii Firebase.';

  @override
  String get markAllAsRead => 'Označiť všetko ako prečítané';

  @override
  String get profile => 'Profil';

  @override
  String cantLaunchUrlLink(String link) {
    return 'Nie je možné otvoriť adresu URL: $link';
  }

  @override
  String get noDashboardsFound => 'Nenašli sa žiadne dashboardy';

  @override
  String get openAppSettings => 'Otvoriť nastavenia aplikácie';

  @override
  String get connectingToDevice => 'Pripájanie k zariadeniu';

  @override
  String get connectToDevice => 'Pripojiť k zariadeniu';

  @override
  String get selectWifiNetwork => 'Vybrať sieť Wi-Fi';

  @override
  String get deviceProvisioning => 'Zriaďovanie zariadenia';

  @override
  String get permissions => 'Oprávnenia';

  @override
  String get unableConnectToDevice => 'Nie je možné pripojiť sa k zariadeniu';

  @override
  String get deviceNotAbleToFindWifiNearby =>
      'Zariadenie nenašlo v okolí žiadnu sieť Wi-Fi';

  @override
  String connectionToTheWifiNetworkFailednpleaseEnsureThatYour(Object name) {
    return 'Pripojenie k sieti Wi-Fi $name zlyhalo.\nUistite sa, že je váš telefón pripojený k sieti Wi-Fi zariadenia a že v nastaveniach telefónu je pre túto aplikáciu povolený prístup k lokálnej sieti.';
  }

  @override
  String unableConnectToWifiBecauseNetworksWasntFoundByDevice(Object name) {
    return 'Nie je možné pripojiť sa k sieti Wi-Fi, pretože zariadenie $name nenašlo žiadne siete';
  }

  @override
  String get pleaseFollowTheNextStepsToConnectYourPhoneTo =>
      'Postupujte podľa nasledujúcich krokov a pripojte svoj telefón k zariadeniu';

  @override
  String connectToWifiSimilarToWifiname(Object wifiName) {
    return 'Pripojte sa k sieti Wi-Fi podobnej ako $wifiName';
  }

  @override
  String get ready => 'Pripravené';

  @override
  String get exitDeviceProvisioning => 'Ukončiť zriaďovanie zariadenia';

  @override
  String get noNotificationsFound => 'Nenašli sa žiadne notifikácie';

  @override
  String get markAsRead => 'Označiť ako prečítané';

  @override
  String get url => 'URL';

  @override
  String get pleaseScanQrCodeOnYourDevice =>
      'Naskenujte QR kód na svojom zariadení';

  @override
  String get search => 'Hľadať';

  @override
  String get tenant => 'Tenant';

  @override
  String get tenantProfile => 'Profil tenanta';

  @override
  String get user => 'Používateľ';

  @override
  String get asset => 'Aktívum';

  @override
  String get deviceProfile => 'Profil zariadenia';

  @override
  String get assetProfile => 'Profil aktíva';

  @override
  String alarms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alarmy',
      one: 'Alarm',
    );
    return '$_temp0';
  }

  @override
  String get ruleChain => 'Reťazec pravidiel';

  @override
  String get ruleNode => 'Uzol pravidla';

  @override
  String get edge => 'Edge';

  @override
  String get entityView => 'Pohľad na entitu';

  @override
  String get widgetsBundle => 'Sada widgetov';

  @override
  String get widgetType => 'Typ widgetu';

  @override
  String get apiUsageState => 'Stav využitia API';

  @override
  String get tbResource => 'Zdroj';

  @override
  String get otaPackage => 'Balík OTA';

  @override
  String get rpc => 'RPC';

  @override
  String get queue => 'Front';

  @override
  String get notificationTarget => 'Príjemca notifikácie';

  @override
  String get notificationTemplate => 'Šablóna notifikácie';

  @override
  String get notificationRequest => 'Požiadavka na notifikáciu';

  @override
  String notifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifikácie',
      one: 'Notifikácia',
    );
    return '$_temp0';
  }

  @override
  String get notificationRule => 'Pravidlo notifikácie';

  @override
  String get entityGroup => 'Skupina entít';

  @override
  String get converter => 'Dátový prevodník';

  @override
  String get integration => 'Integrácia';

  @override
  String get schedulerEvent => 'Udalosť plánovača';

  @override
  String get blobEntity => 'Entita blob';

  @override
  String get role => 'Rola';

  @override
  String get groupPermission => 'Oprávnenie skupiny';

  @override
  String get actionStatusSuccess => 'Úspech';

  @override
  String get actionStatusFailure => 'Zlyhanie';

  @override
  String get actionTypeAdded => 'Pridané';

  @override
  String get actionTypeDeleted => 'Odstránené';

  @override
  String get actionTypeUpdated => 'Aktualizované';

  @override
  String get actionTypeAttributesUpdated => 'Atribúty aktualizované';

  @override
  String get actionTypeAttributesDeleted => 'Atribúty odstránené';

  @override
  String get actionTypeRpcCall => 'Volanie RPC';

  @override
  String get actionTypeCredentialsUpdated =>
      'Prihlasovacie údaje aktualizované';

  @override
  String get actionTypeAssignedToCustomer => 'Priradené zákazníkovi';

  @override
  String get actionTypeUnassignedFromCustomer =>
      'Priradenie zákazníkovi zrušené';

  @override
  String get actionTypeActivated => 'Aktivované';

  @override
  String get actionTypeSuspended => 'Pozastavené';

  @override
  String get actionTypeCredentialsRead => 'Prihlasovacie údaje prečítané';

  @override
  String get actionTypeAttributesRead => 'Atribúty prečítané';

  @override
  String get actionTypeRelationAddOrUpdate => 'Vzťah aktualizovaný';

  @override
  String get actionTypeRelationDeleted => 'Vzťah odstránený';

  @override
  String get actionTypeRelationsDeleted => 'Všetky vzťahy odstránené';

  @override
  String get actionTypeAlarmAck => 'Alarm potvrdený';

  @override
  String get actionTypeAlarmClear => 'Alarm vyriešený';

  @override
  String get actionTypeAlarmDelete => 'Alarm odstránený';

  @override
  String get actionTypeAlarmAssigned => 'Alarm priradený';

  @override
  String get actionTypeAlarmUnassigned => 'Priradenie alarmu zrušené';

  @override
  String get actionTypeLogin => 'Prihlásenie';

  @override
  String get actionTypeLogout => 'Odhlásenie';

  @override
  String get actionTypeLockout => 'Zablokovanie';

  @override
  String get actionTypeAssignedFromTenant => 'Priradené od tenanta';

  @override
  String get actionTypeAssignedToTenant => 'Priradené tenantovi';

  @override
  String get actionTypeProvisionSuccess => 'Zariadenie zriadené';

  @override
  String get actionTypeProvisionFailure => 'Zriaďovanie zariadenia zlyhalo';

  @override
  String get actionTypeTimeseriesUpdated => 'Telemetria aktualizovaná';

  @override
  String get actionTypeTimeseriesDeleted => 'Telemetria odstránená';

  @override
  String get actionTypeAssignedToEdge => 'Priradené k inštancii Edge';

  @override
  String get actionTypeUnassignedFromEdge =>
      'Priradenie k inštancii Edge zrušené';

  @override
  String get actionTypeAddedComment => 'Komentár pridaný';

  @override
  String get actionTypeUpdatedComment => 'Komentár aktualizovaný';

  @override
  String get actionTypeDeletedComment => 'Komentár odstránený';

  @override
  String get actionTypeSmsSent => 'SMS odoslaná';

  @override
  String get actionTypeAddedToEntityGroup => 'Pridané do skupiny entít';

  @override
  String get actionTypeRemovedFromEntityGroup => 'Odobraté zo skupiny entít';

  @override
  String get actionTypeRestApiRuleEngineCall =>
      'Volanie REST API modulu pravidiel';

  @override
  String get actionTypeMadePublic => 'Nastavené ako verejné';

  @override
  String get actionTypeMadePrivate => 'Nastavené ako súkromné';

  @override
  String get actionTypeChangeOwner => 'Vlastník zmenený';

  @override
  String get youDontHavePermissionsToPerformThisOperation =>
      'Na vykonanie tejto operácie nemáte oprávnenia!';

  @override
  String get itLooksLikeYourPermissionsArentSufficientToCompleteThis =>
      'Zdá sa, že vaše oprávnenia nestačia na dokončenie tejto operácie';

  @override
  String fieldIsRequired(String field) {
    return 'Pole $field je povinné.';
  }

  @override
  String get no2faProvidersFound => 'Nenašli sa žiadni poskytovatelia 2FA';

  @override
  String get pleaseContactYourSystemAdministrator =>
      'Kontaktujte svojho správcu systému';

  @override
  String errorOccured(Object e) {
    return 'Vyskytla sa chyba: $e';
  }

  @override
  String get unsavedChanges => 'Neuložené zmeny';

  @override
  String get youHaveUnsavedChangesAreYouSureYouWantTo =>
      'Máte neuložené zmeny. Naozaj chcete opustiť túto stránku?';

  @override
  String get deleteAccount => 'Odstrániť účet';

  @override
  String accountDeletionDialogBody(Object authority) {
    return 'Naozaj? Chystáte sa odstrániť svoj účet $authority.';
  }

  @override
  String get language => 'Jazyk';

  @override
  String get metricUnitSystem => 'Metrický';

  @override
  String get imperialUnitSystem => 'Imperiálny';

  @override
  String get hybridUnitSystem => 'Hybridný';

  @override
  String get autoUnitSystem => 'Automaticky';

  @override
  String get languageAuto => 'Automaticky';

  @override
  String get unitSystem => 'Systém jednotiek';

  @override
  String get selectCountry => 'Vybrať krajinu';

  @override
  String get hideHomeDashboardToolbar =>
      'Skryť panel nástrojov domovského dashboardu';

  @override
  String get phoneNumberHelperText =>
      'Telefónne číslo vo formáte E.164, napr. +1201550123';

  @override
  String get homeDashboard => 'Domovský dashboard';

  @override
  String get security => 'Zabezpečenie';

  @override
  String get twofactorAuthentication => 'Dvojfaktorové overenie';

  @override
  String get verificationRequired => 'Vyžaduje sa overenie';

  @override
  String get twofactorAuthenticationIsRequired =>
      'Dvojfaktorové overenie je povinné';

  @override
  String get setUpAVerificationMethodToContinueWithYourLogin =>
      'Nastavte metódu overenia, aby ste mohli pokračovať v prihlásení';

  @override
  String get setUpAVerificationMethod => 'Nastaviť metódu overenia';

  @override
  String get totpSetupSuccessDescription =>
      'Pri ďalšom prihlásení bude potrebné zadať kód dvojfaktorového overenia';

  @override
  String get smsSetupSuccessDescription =>
      'Pri ďalšom prihlásení bude potrebné zadať bezpečnostný kód, ktorý bude odoslaný na telefónne číslo';

  @override
  String get emailSetupSuccessDescription =>
      'Pri ďalšom prihlásení bude potrebné zadať bezpečnostný kód, ktorý bude odoslaný na vašu e-mailovú adresu';

  @override
  String get backupCodeSetupSuccessDescription =>
      'Pri ďalšom prihlásení budete môcť použiť záložné kódy na dvojfaktorové overenie';

  @override
  String get loginToApp => 'Prihlásiť sa do aplikácie';

  @override
  String get goBack => 'Vrátiť sa';

  @override
  String get done => 'Hotovo';

  @override
  String get thisWillMakeYourAccountLessSecure =>
      'Tým sa zníži zabezpečenie vášho účtu';

  @override
  String areYouSureYouWantToDeactivate(Object providerName) {
    return 'Naozaj chcete deaktivovať metódu „$providerName“?';
  }

  @override
  String get yesDeactivate => 'Áno, deaktivovať';

  @override
  String get enterAnEmailToUseAsYourAuthenticator =>
      'Zadajte e-mail, ktorý sa použije ako váš overovací prostriedok.';

  @override
  String get enterAPhoneNumberToUseAsYourAuthenticator =>
      'Zadajte telefónne číslo, ktoré sa použije ako váš overovací prostriedok';

  @override
  String get sendCode => 'Odoslať kód';

  @override
  String get copy => 'Kopírovať';

  @override
  String get copiedToClipboard => 'Skopírované do schránky';

  @override
  String get enter6digitsKeyFromYourAppHere => 'Sem zadajte 6-miestny kód';

  @override
  String digitsCode(int count) {
    return '$count-miestny kód';
  }

  @override
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode =>
      'Skopírujte 32-znakový kľúč do overovacej aplikácie alebo naskenujte QR kód nižšie';

  @override
  String get applyChanges => 'Použiť zmeny';

  @override
  String get discardChanges => 'Zahodiť zmeny';

  @override
  String get yesDiscard => 'Áno, zahodiť';

  @override
  String get thisActionCannotBeUndone => 'Túto akciu nie je možné vrátiť späť';

  @override
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou =>
      'Dvojfaktorové overenie chráni váš účet pred neoprávneným prístupom. Pri prihlásení stačí zadať bezpečnostný kód.';

  @override
  String get calculatedField => 'Vypočítané pole';

  @override
  String get apiKey => 'Kľúč API';

  @override
  String get aiModel => 'Model AI';

  @override
  String get adminSettings => 'Nastavenia správcu';

  @override
  String get job => 'Úloha';

  @override
  String get mobileAppBundle => 'Mobilný balík';

  @override
  String get mobileApp => 'Mobilná aplikácia';

  @override
  String get domain => 'Doména';

  @override
  String get oauth2Client => 'Klient OAuth 2.0';

  @override
  String get queueStats => 'Štatistika frontu';

  @override
  String get phoneIsRequired => 'Telefón je povinný';

  @override
  String get phoneIsInvalid => 'Telefón je neplatný';

  @override
  String get postalCodeIsInvalid => 'PSČ je neplatné';

  @override
  String get addVerificationMethod => 'Pridať metódu overenia';

  @override
  String get imageSavedToGallery => 'Uložené do „Galérie obrázkov“ platformy';

  @override
  String get failedToSaveImage => 'Obrázok sa nepodarilo uložiť';

  @override
  String nSelected(int count) {
    return 'Vybraté: $count';
  }

  @override
  String get selectAll => 'Vybrať všetky načítané';

  @override
  String failedToPerformOperation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operácií zlyhalo',
      many: '$count operácie zlyhalo',
      few: '$count operácie zlyhali',
      one: '$count operácia zlyhala',
    );
    return '$_temp0';
  }

  @override
  String deleteSelectedNotifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odstrániť $count notifikácií?',
      many: 'Odstrániť $count notifikácie?',
      few: 'Odstrániť $count notifikácie?',
      one: 'Odstrániť $count notifikáciu?',
    );
    return '$_temp0';
  }

  @override
  String markSelectedNotificationsAsRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Označiť $count notifikácií ako prečítané?',
      many: 'Označiť $count notifikácie ako prečítané?',
      few: 'Označiť $count notifikácie ako prečítané?',
      one: 'Označiť $count notifikáciu ako prečítanú?',
    );
    return '$_temp0';
  }

  @override
  String gettingDataFromHost(Object host) {
    return 'Načítavajú sa údaje z vášho hostiteľa $host';
  }

  @override
  String loggingYouIntoHost(Object host) {
    return 'Prebieha prihlasovanie k hostiteľovi $host';
  }

  @override
  String switchingToNewHost(Object host) {
    return 'Prebieha prepnutie na nového hostiteľa $host';
  }

  @override
  String failedToObtainLoginTokenFromHost(Object host) {
    return 'Nepodarilo sa získať prihlasovací token z $host. Naskenujte nový QR kód.';
  }

  @override
  String failedToConnectToHost(Object host) {
    return 'Nepodarilo sa pripojiť k $host';
  }

  @override
  String hostIsNotThingsBoard(Object host) {
    return '$host nie je server platformy ThingsBoard';
  }

  @override
  String get qrCodeSessionIsNoLongerValid =>
      'Relácia QR kódu už nie je platná. Obnovte QR kód a naskenujte ho znova.';

  @override
  String get openThisLinkTitle => 'Otvoriť tento odkaz?';

  @override
  String get linkOpensSignInPage =>
      'Tento odkaz otvorí prihlasovaciu stránku tohto servera. Z aktuálneho servera vás to odhlási.';

  @override
  String get linkOpensSignInPageOnly =>
      'Tento odkaz otvorí prihlasovaciu stránku tohto servera.';

  @override
  String linkSignsInAs(Object email) {
    return 'Tento odkaz vás prihlási na tento server ako $email.';
  }

  @override
  String get linkSignsIn => 'Tento odkaz vás prihlási na tento server.';

  @override
  String get serverConnectionNotSecure =>
      'Tento server nepoužíva zabezpečené pripojenie.';

  @override
  String get linkToOtherServerNotAllowed =>
      'Táto aplikácia funguje iba s vlastným serverom a tento odkaz nemôže otvoriť.';

  @override
  String get liveTrackingActive => 'Sledovanie polohy v reálnom čase';

  @override
  String get liveTrackingPaused => 'Sledovanie v reálnom čase je pozastavené';

  @override
  String get liveTrackingFixes => 'Zaznamenané polohy';

  @override
  String get liveTrackingSaved => 'Uložené';

  @override
  String get liveTrackingErrors => 'Chyby';

  @override
  String liveTrackingCount(String label, int value) {
    return '$label: $value';
  }

  @override
  String get liveTrackingStop => 'Zastaviť';

  @override
  String get liveTrackingPause => 'Pozastaviť';

  @override
  String get liveTrackingResume => 'Pokračovať';

  @override
  String get liveTrackingHide => 'Skryť';

  @override
  String get liveTrackingSessionTitle => 'Sledovanie polohy v reálnom čase';

  @override
  String get liveTrackingTarget => 'Uložiť polohu do entity';

  @override
  String get liveTrackingDashboard => 'Dashboard';

  @override
  String get liveTrackingStatus => 'Stav';

  @override
  String get liveTrackingStarted => 'Čas začiatku';

  @override
  String get liveTrackingLastFix => 'Posledná poloha';

  @override
  String get liveTrackingLastError => 'Posledná chyba';

  @override
  String get liveTrackingErrorTargetNotFound =>
      'Do tejto entity nie je možné ukladať – už neexistuje. Sledovanie pokračuje; aktualizujte cieľ v akcii dashboardu.';

  @override
  String get liveTrackingErrorNoConnection =>
      'Žiadne pripojenie k serveru. Tieto polohy neboli uložené – ukladanie sa obnoví, keď budete opäť online.';

  @override
  String get liveTrackingErrorUnauthorized =>
      'Vaša relácia skončila. Ak chcete pokračovať v ukladaní polohy, znova sa prihláste.';

  @override
  String get liveTrackingErrorSavePermissionDenied =>
      'Do tejto entity nie je možné ukladať – nemáte oprávnenie. Sledovanie pokračuje; požiadajte svojho správcu o udelenie prístupu.';

  @override
  String get liveTrackingErrorSaveFailed =>
      'Túto polohu sa nepodarilo uložiť na server. Ukladanie sa zopakuje pri ďalšej polohe.';

  @override
  String get liveTrackingErrorServicesDisabled =>
      'Služby určovania polohy sú v tomto zariadení vypnuté.';

  @override
  String get liveTrackingErrorPermissionDenied =>
      'Povolenie na prístup k polohe bolo zamietnuté.';

  @override
  String get liveTrackingErrorPermissionDeniedForever =>
      'Povolenie na prístup k polohe je trvalo zamietnuté. Povoľte ho v nastaveniach aplikácie.';

  @override
  String get liveTrackingErrorLocation => 'Nepodarilo sa určiť polohu.';

  @override
  String get liveTrackingMenuTitle => 'Sledovanie polohy v reálnom čase';

  @override
  String get liveTrackingNoRecord =>
      'Žiadne aktívne sledovanie ani nedávna relácia.';

  @override
  String get liveTrackingLastSession => 'Posledná relácia';

  @override
  String get liveTrackingStartAgain => 'Začať znova';

  @override
  String get liveTrackingEnded => 'Čas ukončenia';

  @override
  String get liveTrackingEndReason => 'Dôvod ukončenia';

  @override
  String get liveTrackingEndReasonManual => 'Zastavené ručne';

  @override
  String get liveTrackingEndReasonMaxDuration => 'Dosiahnuté maximálne trvanie';

  @override
  String get liveTrackingEndReasonInterrupted => 'Prerušené';

  @override
  String get serverUpdateRequired => 'Vyžaduje sa aktualizácia servera';

  @override
  String get backToLogin => 'Späť na prihlásenie';

  @override
  String serverRequiresVersion(String minVersion) {
    return 'Táto aplikácia funguje s platformou ThingsBoard $minVersion alebo novšou.';
  }

  @override
  String get serverLabel => 'Server';

  @override
  String get versionLabel => 'Verzia';

  @override
  String get askAdminToUpdateServer =>
      'Požiadajte správcu servera o aktualizáciu servera.';

  @override
  String get deviceClaimFailed =>
      'Zariadenie sa nepodarilo prevziať. Skúste to znova.';

  @override
  String get deviceToClaimNotFound =>
      'Zariadenie sa nenašlo. Kontaktujte poskytovateľa zariadenia.';

  @override
  String get enableAuthenticatorApp => 'Povoliť overovaciu aplikáciu';

  @override
  String get enableSmsAuthenticator => 'Povoliť overovanie cez SMS';

  @override
  String get enableEmailAuthenticator => 'Povoliť overovanie cez e-mail';

  @override
  String get getBackupCode => 'Získať záložný kód';

  @override
  String get twoFaTotpDescription =>
      'Na overenie použite v telefóne aplikácie ako Google Authenticator, Authy alebo Duo. Vygenerujú bezpečnostný kód na prihlásenie.';

  @override
  String get twoFaSmsDescription =>
      'Na overenie použite svoj telefón. Pri prihlásení vám pošleme bezpečnostný kód v SMS správe.';

  @override
  String get twoFaEmailDescription =>
      'Na overenie použite bezpečnostný kód odoslaný na vašu e-mailovú adresu.';

  @override
  String get twoFaBackupCodeDescription =>
      'Tieto jednorazové prístupové kódy na vytlačenie vám umožnia prihlásiť sa, keď nemáte pri sebe telefón, napríklad počas cestovania.';

  @override
  String get openInAuthenticatorApp => 'Otvoriť v overovacej aplikácii';

  @override
  String get noAuthenticatorAppFound =>
      'Nenašla sa žiadna overovacia aplikácia. Namiesto toho skopírujte kľúč do svojej aplikácie.';

  @override
  String twoFaProviderEnabled(String provider) {
    return 'Metóda $provider je povolená';
  }

  @override
  String twoFaRequiredByAdmin(String email) {
    return 'Váš správca vyžaduje pre $email dvojfaktorové overenie.';
  }

  @override
  String get recommended => 'Odporúčané';

  @override
  String get addBackupCodesHint =>
      'Pridajte aj záložné kódy, aby ste sa mohli prihlásiť aj v prípade straty telefónu.';

  @override
  String get totpSecretKey => 'Tajný kľúč';

  @override
  String get backupCodesDescription =>
      'Vytlačte si kódy, aby ste ich mali poruke, keď ich budete potrebovať na prihlásenie do svojho účtu. Každý záložný kód môžete použiť iba raz.';

  @override
  String get backupCodesWarning =>
      'Po opustení tejto stránky už tieto kódy nebude možné znova zobraziť. Bezpečne ich uložte pomocou možností nižšie.';

  @override
  String get downloadTxt => 'Stiahnuť (txt)';

  @override
  String get navigateToDashboardUnavailable =>
      'Tento dashboard neexistuje alebo k nemu nemáte prístup';
}
