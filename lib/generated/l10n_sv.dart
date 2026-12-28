// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class SSv extends S {
  SSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'ThingsBoard';

  @override
  String get home => 'Hem';

  @override
  String devices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enheter',
      one: 'Enhet',
    );
    return '$_temp0';
  }

  @override
  String get more => 'Mer';

  @override
  String get customers => 'Kunder';

  @override
  String get assets => 'Tillgångar';

  @override
  String get tenants => 'Hyresgäster';

  @override
  String get auditLogs => 'Revisionsloggar';

  @override
  String get noCustomersFound => 'Inga kunder hittades';

  @override
  String get noAssetsFound => 'Inga tillgångar hittades';

  @override
  String get noTenantsFound => 'Inga hyresgäster hittades';

  @override
  String get noDevicesFound => 'Inga enheter hittades';

  @override
  String get noAuditLogsFound => 'Inga revisionsloggar hittades';

  @override
  String get logout => 'Logga ut';

  @override
  String get login => 'Logga in';

  @override
  String get loginToYourAccount => 'Logga in på ditt konto';

  @override
  String get email => 'E-post';

  @override
  String get emailInvalidText => 'Ogiltigt e-postformat.';

  @override
  String get username => 'användarnamn';

  @override
  String get password => 'Lösenord';

  @override
  String get passwordForgotText => 'Glömt lösenordet?';

  @override
  String get passwordReset => 'Återställ lösenord';

  @override
  String get passwordResetText =>
      'Ange e-postadressen som är kopplad till ditt konto så skickar vi ett e-postmeddelande med en länk för att återställa lösenordet';

  @override
  String get requestPasswordReset => 'Begär återställning av lösenord';

  @override
  String get emailVersificationSuccessfullySentNotification =>
      'Länken för verifiering av e-postadressen har skickats!';

  @override
  String get or => 'ELLER';

  @override
  String get no => 'Nej';

  @override
  String get yes => 'Ja';

  @override
  String get title => 'Titel';

  @override
  String get country => 'Land';

  @override
  String get city => 'Ort';

  @override
  String get stateOrProvince => 'Delstat / provins';

  @override
  String get postalCode => 'Postnummer';

  @override
  String get address => 'Adress';

  @override
  String get address2 => 'Adress 2';

  @override
  String get phone => 'Telefon';

  @override
  String get alarmClearTitle => 'Återställ larm';

  @override
  String get alarmClearText => 'Är du säker på att du vill återställa larmet?';

  @override
  String get alarmAcknowledgeTitle => 'Kvittera larm';

  @override
  String get alarmAcknowledgeText =>
      'Är du säker på att du vill kvittera larmet?';

  @override
  String get assetName => 'Tillgångsnamn';

  @override
  String get type => 'Typ';

  @override
  String get label => 'Etikett';

  @override
  String get auditLogDetails => 'Detaljer för revisionslogg';

  @override
  String get customerDetails => 'Kunddetaljer';

  @override
  String get assetDetails => 'Tillgångsdetaljer';

  @override
  String get tenantDetails => 'Hyresgästdetaljer';

  @override
  String get entityType => 'Entitetstyp';

  @override
  String get actionData => 'Åtgärdsdata';

  @override
  String get failureDetails => 'Feldetaljer';

  @override
  String get allDevices => 'Alla enheter';

  @override
  String get active => 'Aktiv';

  @override
  String get inactive => 'Inaktiv';

  @override
  String get deviceActive => 'Aktiv';

  @override
  String get deviceInactive => 'Inaktiv';

  @override
  String get activeDevices => 'Aktiva';

  @override
  String get inactiveDevices => 'Inaktiva';

  @override
  String get alarmStatusActiveAcknowledged => 'Aktivt, kvitterat';

  @override
  String get alarmStatusActiveUnacknowledged => 'Aktivt, okvitterat';

  @override
  String get alarmStatusClearedAcknowledged => 'Återställt, kvitterat';

  @override
  String get alarmStatusClearedUnacknowledged => 'Återställt, okvitterat';

  @override
  String get alarmStatusFilterActive => 'Aktivt';

  @override
  String get systemAdministrator => 'Systemadministratör';

  @override
  String get tenantAdministrator => 'Hyresgästadministratör';

  @override
  String get customer => 'Kund';

  @override
  String get changePassword => 'Ändra lösenord';

  @override
  String get currentPasswordRequireText => 'Nuvarande lösenord krävs.';

  @override
  String get currentPassword => 'Nuvarande lösenord';

  @override
  String get newPasswordRequireText => 'Nytt lösenord krävs.';

  @override
  String get newPassword => 'Nytt lösenord';

  @override
  String get newPassword2RequireText => 'Upprepat nytt lösenord krävs.';

  @override
  String get newPassword2 => 'Bekräfta nytt lösenord';

  @override
  String get passwordErrorNotification =>
      'De angivna lösenorden måste vara identiska!';

  @override
  String get profileSuccessNotification => 'Profilen har uppdaterats';

  @override
  String get passwordSuccessNotification => 'Lösenordet har ändrats';

  @override
  String get notImplemented => 'Inte implementerat!';

  @override
  String get listIsEmptyText => 'Listan är för närvarande tom.';

  @override
  String get tryAgain => 'Försök igen';

  @override
  String get verifyYourIdentity => 'Verifiera din identitet';

  @override
  String get continueText => 'Fortsätt';

  @override
  String get resendCode => 'Skicka koden igen';

  @override
  String resendCodeWait(num time) {
    String _temp0 = intl.Intl.pluralLogic(
      time,
      locale: localeName,
      other: '$time sekunder',
      one: '$time sekund',
    );
    return 'Skicka koden igen om $_temp0';
  }

  @override
  String get totpAuthDescription =>
      'Ange säkerhetskoden från din autentiseringsapp.';

  @override
  String smsAuthDescription(Object contact) {
    return 'En säkerhetskod har skickats till din telefon på $contact.';
  }

  @override
  String emailAuthDescription(Object contact) {
    return 'En säkerhetskod har skickats till din e-postadress $contact.';
  }

  @override
  String get backupCodeAuthDescription => 'Ange en av dina reservkoder.';

  @override
  String get toptAuthPlaceholder => 'Kod';

  @override
  String get smsAuthPlaceholder => 'SMS-kod';

  @override
  String get emailAuthPlaceholder => 'E-postkod';

  @override
  String get backupCodeAuthPlaceholder => 'Reservkod';

  @override
  String get verificationCodeIncorrect => 'Verifieringskoden är felaktig';

  @override
  String get verificationCodeManyRequest =>
      'För många förfrågningar om att kontrollera verifieringskoden';

  @override
  String get tryAnotherWay => 'Prova ett annat sätt';

  @override
  String get selectWayToVerify => 'Välj ett verifieringssätt';

  @override
  String get mfaProviderTopt => 'Autentiseringsapp';

  @override
  String get mfaProviderSms => 'SMS';

  @override
  String get mfaProviderEmail => 'E-post';

  @override
  String get mfaProviderBackupCode => 'Reservkod';

  @override
  String get newUserText => 'Ny användare?';

  @override
  String get createAccount => 'Skapa konto';

  @override
  String get emailVerification => 'E-postverifiering';

  @override
  String get emailVerificationSentText =>
      'Ett e-postmeddelande med verifieringsuppgifter har skickats till den angivna e-postadressen ';

  @override
  String get emailVerificationInstructionsText =>
      'Följ instruktionerna i e-postmeddelandet för att slutföra registreringen. Obs! Om du inte har sett e-postmeddelandet på ett tag, kontrollera mappen \'skräppost\' eller försök skicka e-postmeddelandet igen genom att klicka på knappen \'Skicka igen\'.';

  @override
  String get resend => 'Skicka igen';

  @override
  String get activatingAccount => 'Aktiverar kontot...';

  @override
  String get accountActivated => 'Kontot har aktiverats!';

  @override
  String get emailVerified => 'E-postadressen har verifierats';

  @override
  String get activatingAccountText =>
      'Ditt konto håller på att aktiveras.\nVänta...';

  @override
  String accountActivatedText(Object appTitle) {
    return 'Grattis!\nDitt $appTitle-konto har aktiverats.\nNu kan du logga in i ditt $appTitle-utrymme.';
  }

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get cancel => 'Avbryt';

  @override
  String get accept => 'Godkänn';

  @override
  String get termsOfUse => 'Användarvillkor';

  @override
  String get firstName => 'Förnamn';

  @override
  String get lastName => 'Efternamn';

  @override
  String get imNotARobot => 'Jag är inte en robot';

  @override
  String get signUp => 'Registrera dig';

  @override
  String get alreadyHaveAnAccount => 'Har du redan ett konto?';

  @override
  String get signIn => 'Logga in';

  @override
  String get inactiveUserAlreadyExists => 'En inaktiv användare finns redan';

  @override
  String get inactiveUserAlreadyExistsMessage =>
      'Det finns redan en registrerad användare med en overifierad e-postadress.\nKlicka på knappen \'Skicka igen\' om du vill skicka verifieringsmeddelandet via e-post igen.';

  @override
  String get assignee => 'Tilldelad användare';

  @override
  String get alarmTypes => 'Larmtyper';

  @override
  String get details => 'Detaljer';

  @override
  String get status => 'Status';

  @override
  String get severity => 'Allvarlighetsgrad';

  @override
  String get originator => 'Avsändare';

  @override
  String get startTime => 'Starttid';

  @override
  String get duration => 'Varaktighet';

  @override
  String durationDays(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value dagar',
      one: '$value dag',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value timmar',
      one: '$value timme',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value minuter',
      one: '$value minut',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value sekunder',
      one: '$value sekund',
    );
    return '$_temp0';
  }

  @override
  String get viewDashboard => 'Visa instrumentpanel';

  @override
  String get activity => 'Aktivitet';

  @override
  String get addCommentMessage => 'Lägg till en kommentar...';

  @override
  String get clear => 'Återställ';

  @override
  String get acknowledge => 'Kvittera';

  @override
  String get edit => 'Redigera';

  @override
  String get editProfile => 'Redigera profil';

  @override
  String get delete => 'Radera';

  @override
  String get edited => 'Redigerad';

  @override
  String get deleteComment => 'Radera kommentar';

  @override
  String get areYouSure => 'Är du säker?';

  @override
  String get noResultsFound => 'Inga resultat hittades';

  @override
  String get tryRefiningYourQuery => 'Försök att förfina din sökning';

  @override
  String get failedToLoadTheList => 'Det gick inte att läsa in listan';

  @override
  String get tryRefreshing => 'Försök att uppdatera';

  @override
  String get refresh => 'Uppdatera';

  @override
  String get users => 'Användare';

  @override
  String get unassigned => 'Ej tilldelat';

  @override
  String get failedToLoadAlarmDetails =>
      'Det gick inte att läsa in larmdetaljerna';

  @override
  String get somethingWentWrong => 'Något gick fel';

  @override
  String get chooseRegion => 'Välj region';

  @override
  String get regions => 'Regioner';

  @override
  String get selectRegion => 'Välj region';

  @override
  String get northAmerica => 'Nordamerika';

  @override
  String get europe => 'Europa';

  @override
  String get northAmericaRegionShort => 'N. Virginia';

  @override
  String get europeRegionShort => 'Frankfurt';

  @override
  String get deviceList => 'Enhetslista';

  @override
  String dashboards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Instrumentpaneler',
      one: 'Instrumentpanel',
    );
    return '$_temp0';
  }

  @override
  String get updateRequired => 'Uppdatering krävs';

  @override
  String updateTo(Object version) {
    return 'Uppdatera till $version';
  }

  @override
  String get next => 'Nästa';

  @override
  String get confirmation => 'Bekräftelse';

  @override
  String get wifiPassword => 'Wi-Fi-lösenord';

  @override
  String wifiHelpMessage(Object deviceName) {
    return 'Ange autentiseringsuppgifterna för ditt nätverk för att fortsätta konfigurera din enhet $deviceName.';
  }

  @override
  String wifiPasswordMessage(Object network) {
    return 'Ange lösenord för $network';
  }

  @override
  String permissionsNotEnoughMessage(Object permissions) {
    return 'Du har inte tillräckliga behörigheter för \"$permissions\" för att fortsätta. Bevilja de behörigheter som krävs och tryck på \"Försök igen\".';
  }

  @override
  String get sendingWifiCredentials => 'Skickar Wi-Fi-autentiseringsuppgifter';

  @override
  String get confirmingWifiConnection => 'Bekräftar Wi-Fi-anslutning';

  @override
  String get provisionedSuccessfully => 'Enheten har provisionerats';

  @override
  String get returnToDashboard => 'Tillbaka till instrumentpanelen';

  @override
  String cannotEstablishSession(Object deviceName) {
    return 'Det går inte att upprätta en session med enheten $deviceName. Försök igen';
  }

  @override
  String get claimingDevice => 'Gör anspråk på enheten';

  @override
  String get claimingMessageSuccess => 'Anspråk på enheten\nhar gjorts';

  @override
  String openAppSettingsToGrantPermissionMessage(Object permissions) {
    return 'Du har inte tillräckliga behörigheter för \"$permissions\" för att fortsätta. Öppna appinställningarna, bevilja behörigheterna och tryck på \"Försök igen\".';
  }

  @override
  String get scanACode => 'Skanna en kod';

  @override
  String get allowAccess => 'Tillåt åtkomst';

  @override
  String get toggleCamera => 'Växla kamera';

  @override
  String get toggleFlash => 'Växla blixt';

  @override
  String get unableToUseCamera => 'Det går inte att använda kameran';

  @override
  String get openSettingsAndGrantAccessToCameraToContinue =>
      'Öppna inställningarna och ge åtkomst till kameran för att fortsätta';

  @override
  String get notFound => 'Hittades inte';

  @override
  String routeNotDefined(Object name) {
    return 'Rutten är inte definierad: $name';
  }

  @override
  String get loginWith => 'LOGGA IN MED';

  @override
  String get scanQrCode => 'Skanna QR-kod';

  @override
  String get searchResults => 'Sökresultat';

  @override
  String get viewAll => 'Visa alla';

  @override
  String get requestedEntityDoesNotExists =>
      'Den begärda entiteten finns inte.';

  @override
  String get noAlarmsFound => 'Inga larm hittades';

  @override
  String get filters => 'Filter';

  @override
  String get alarmStatusList => 'Larmstatuslista';

  @override
  String get alarmSeverityList => 'Lista över allvarlighetsgrader för larm';

  @override
  String get cleared => 'Återställt';

  @override
  String get acknowledged => 'Kvitterat';

  @override
  String get unacknowledged => 'Okvitterat';

  @override
  String get critical => 'Kritisk';

  @override
  String get major => 'Allvarlig';

  @override
  String get minor => 'Lindrig';

  @override
  String get warning => 'Varning';

  @override
  String get indeterminate => 'Obestämd';

  @override
  String searchUsers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sök användare',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'Återställ';

  @override
  String get update => 'Uppdatera';

  @override
  String get alarmTypeList => 'Lista över larmtyper';

  @override
  String get anyType => 'Valfri typ';

  @override
  String get plusAlarmType => '+ Larmtyp';

  @override
  String get all => 'Alla';

  @override
  String get allNotifications => 'Alla';

  @override
  String get unread => 'Olästa';

  @override
  String get close => 'Stäng';

  @override
  String get fatalError => 'Allvarligt fel';

  @override
  String get unknownError => 'Okänt fel.';

  @override
  String get sessionExpired => 'Sessionen har gått ut';

  @override
  String get fatalApplicationErrorOccurred => 'Ett allvarligt appfel uppstod:';

  @override
  String get connectionError => 'Anslutningsfel';

  @override
  String get failedToConnectToServer =>
      'Det gick inte att ansluta till servern';

  @override
  String get retry => 'Försök igen';

  @override
  String get mobileDashboardShouldBeConfiguredInDeviceProfile =>
      'En mobil instrumentpanel måste konfigureras i enhetsprofilen!';

  @override
  String get openWifiSettings => 'Öppna Wi-Fi-inställningar';

  @override
  String get connectToTheWifiYouUsuallyUse =>
      'Anslut till det Wi-Fi-nätverk du brukar använda';

  @override
  String get returnToTheAppAndTapReadyButton =>
      'Gå tillbaka till appen och tryck på knappen Klar';

  @override
  String get pleaseFollowTheNextStepsToReconnectnyourPhoneToYour =>
      'Följ stegen nedan för att återansluta\ndin telefon till ditt vanliga Wi-Fi-nätverk';

  @override
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator =>
      'Push-aviseringar är inte konfigurerade.\nKontakta din systemadministratör.';

  @override
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase =>
      'Firebase är inte konfigurerat.\n Se den officiella Firebase-dokumentationen för\n vägledning om hur du gör det.';

  @override
  String get markAllAsRead => 'Markera alla som lästa';

  @override
  String get profile => 'Profil';

  @override
  String cantLaunchUrlLink(String link) {
    return 'Det går inte att öppna URL: $link';
  }

  @override
  String get noDashboardsFound => 'Inga instrumentpaneler hittades';

  @override
  String get openAppSettings => 'Öppna appinställningar';

  @override
  String get connectingToDevice => 'Ansluter till enheten';

  @override
  String get connectToDevice => 'Anslut till enheten';

  @override
  String get selectWifiNetwork => 'Välj Wi-Fi-nätverk';

  @override
  String get deviceProvisioning => 'Enhetsprovisionering';

  @override
  String get permissions => 'Behörigheter';

  @override
  String get unableConnectToDevice => 'Det går inte att ansluta till enheten';

  @override
  String get deviceNotAbleToFindWifiNearby =>
      'Enheten kan inte hitta något Wi-Fi-nätverk i närheten';

  @override
  String connectionToTheWifiNetworkFailednpleaseEnsureThatYour(Object name) {
    return 'Anslutningen till Wi-Fi-nätverket $name misslyckades.\nKontrollera att din telefon är ansluten till enhetens Wi-Fi-nätverk och att åtkomst till lokalt nätverk är aktiverad för den här appen i inställningarna på din telefon.';
  }

  @override
  String unableConnectToWifiBecauseNetworksWasntFoundByDevice(Object name) {
    return 'Det går inte att ansluta till Wi-Fi eftersom enheten $name inte hittade några nätverk';
  }

  @override
  String get pleaseFollowTheNextStepsToConnectYourPhoneTo =>
      'Följ stegen nedan för att ansluta din telefon till enheten';

  @override
  String connectToWifiSimilarToWifiname(Object wifiName) {
    return 'Anslut till ett Wi-Fi-nätverk som liknar $wifiName';
  }

  @override
  String get ready => 'Klar';

  @override
  String get exitDeviceProvisioning => 'Avsluta enhetsprovisionering';

  @override
  String get noNotificationsFound => 'Inga aviseringar hittades';

  @override
  String get markAsRead => 'Markera som läst';

  @override
  String get url => 'URL';

  @override
  String get pleaseScanQrCodeOnYourDevice => 'Skanna QR-koden på din enhet';

  @override
  String get search => 'Sök';

  @override
  String get tenant => 'Hyresgäst';

  @override
  String get tenantProfile => 'Hyresgästprofil';

  @override
  String get user => 'Användare';

  @override
  String get asset => 'Tillgång';

  @override
  String get deviceProfile => 'Enhetsprofil';

  @override
  String get assetProfile => 'Tillgångsprofil';

  @override
  String alarms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Larm',
      one: 'Larm',
    );
    return '$_temp0';
  }

  @override
  String get ruleChain => 'Regelkedja';

  @override
  String get ruleNode => 'Regelnod';

  @override
  String get edge => 'Edge';

  @override
  String get entityView => 'Entitetsvy';

  @override
  String get widgetsBundle => 'Widgetpaket';

  @override
  String get widgetType => 'Widgettyp';

  @override
  String get apiUsageState => 'API-användningsstatus';

  @override
  String get tbResource => 'Resurs';

  @override
  String get otaPackage => 'OTA-paket';

  @override
  String get rpc => 'RPC';

  @override
  String get queue => 'Kö';

  @override
  String get notificationTarget => 'Aviseringsmottagare';

  @override
  String get notificationTemplate => 'Aviseringsmall';

  @override
  String get notificationRequest => 'Aviseringsbegäran';

  @override
  String notifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aviseringar',
      one: 'Avisering',
    );
    return '$_temp0';
  }

  @override
  String get notificationRule => 'Aviseringsregel';

  @override
  String get entityGroup => 'Entitetsgrupp';

  @override
  String get converter => 'Konverterare';

  @override
  String get integration => 'Integration';

  @override
  String get schedulerEvent => 'Schemaläggarhändelse';

  @override
  String get blobEntity => 'Blob-entitet';

  @override
  String get role => 'Roll';

  @override
  String get groupPermission => 'Gruppbehörighet';

  @override
  String get actionStatusSuccess => 'Lyckades';

  @override
  String get actionStatusFailure => 'Misslyckades';

  @override
  String get actionTypeAdded => 'Tillagd';

  @override
  String get actionTypeDeleted => 'Raderad';

  @override
  String get actionTypeUpdated => 'Uppdaterad';

  @override
  String get actionTypeAttributesUpdated => 'Attribut uppdaterade';

  @override
  String get actionTypeAttributesDeleted => 'Attribut raderade';

  @override
  String get actionTypeRpcCall => 'RPC-anrop';

  @override
  String get actionTypeCredentialsUpdated =>
      'Autentiseringsuppgifter uppdaterade';

  @override
  String get actionTypeAssignedToCustomer => 'Tilldelad till kund';

  @override
  String get actionTypeUnassignedFromCustomer =>
      'Tilldelning till kund borttagen';

  @override
  String get actionTypeActivated => 'Aktiverad';

  @override
  String get actionTypeSuspended => 'Avstängd';

  @override
  String get actionTypeCredentialsRead => 'Autentiseringsuppgifter lästa';

  @override
  String get actionTypeAttributesRead => 'Attribut lästa';

  @override
  String get actionTypeRelationAddOrUpdate => 'Relation uppdaterad';

  @override
  String get actionTypeRelationDeleted => 'Relation raderad';

  @override
  String get actionTypeRelationsDeleted => 'Alla relationer raderade';

  @override
  String get actionTypeAlarmAck => 'Larm kvitterat';

  @override
  String get actionTypeAlarmClear => 'Larm återställt';

  @override
  String get actionTypeAlarmDelete => 'Larm raderat';

  @override
  String get actionTypeAlarmAssigned => 'Larm tilldelat';

  @override
  String get actionTypeAlarmUnassigned => 'Larmtilldelning borttagen';

  @override
  String get actionTypeLogin => 'Inloggning';

  @override
  String get actionTypeLogout => 'Utloggning';

  @override
  String get actionTypeLockout => 'Utelåsning';

  @override
  String get actionTypeAssignedFromTenant => 'Tilldelad från hyresgäst';

  @override
  String get actionTypeAssignedToTenant => 'Tilldelad till hyresgäst';

  @override
  String get actionTypeProvisionSuccess => 'Enhet provisionerad';

  @override
  String get actionTypeProvisionFailure =>
      'Provisionering av enhet misslyckades';

  @override
  String get actionTypeTimeseriesUpdated => 'Telemetri uppdaterad';

  @override
  String get actionTypeTimeseriesDeleted => 'Telemetri raderad';

  @override
  String get actionTypeAssignedToEdge => 'Tilldelad till Edge';

  @override
  String get actionTypeUnassignedFromEdge => 'Tilldelning till Edge borttagen';

  @override
  String get actionTypeAddedComment => 'Kommentar tillagd';

  @override
  String get actionTypeUpdatedComment => 'Kommentar uppdaterad';

  @override
  String get actionTypeDeletedComment => 'Kommentar raderad';

  @override
  String get actionTypeSmsSent => 'SMS skickat';

  @override
  String get actionTypeAddedToEntityGroup => 'Tillagd i entitetsgrupp';

  @override
  String get actionTypeRemovedFromEntityGroup => 'Borttagen från entitetsgrupp';

  @override
  String get actionTypeRestApiRuleEngineCall =>
      'REST API-anrop till regelmotorn';

  @override
  String get actionTypeMadePublic => 'Offentliggjord';

  @override
  String get actionTypeMadePrivate => 'Ändrad till privat';

  @override
  String get actionTypeChangeOwner => 'Ägare ändrad';

  @override
  String get youDontHavePermissionsToPerformThisOperation =>
      'Du har inte behörighet att utföra den här åtgärden!';

  @override
  String get itLooksLikeYourPermissionsArentSufficientToCompleteThis =>
      'Det verkar som att din behörighet inte räcker för att slutföra den här åtgärden';

  @override
  String fieldIsRequired(String field) {
    return '$field krävs.';
  }

  @override
  String get no2faProvidersFound => 'Inga 2FA-leverantörer hittades';

  @override
  String get pleaseContactYourSystemAdministrator =>
      'Kontakta din systemadministratör';

  @override
  String errorOccured(Object e) {
    return 'Ett fel uppstod: $e';
  }

  @override
  String get unsavedChanges => 'Osparade ändringar';

  @override
  String get youHaveUnsavedChangesAreYouSureYouWantTo =>
      'Du har osparade ändringar. Är du säker på att du vill lämna den här sidan?';

  @override
  String get deleteAccount => 'Radera konto';

  @override
  String accountDeletionDialogBody(Object authority) {
    return 'Är du säker? Du håller på att radera ditt konto som $authority.';
  }

  @override
  String get language => 'Språk';

  @override
  String get metricUnitSystem => 'Metriskt';

  @override
  String get imperialUnitSystem => 'Imperiskt';

  @override
  String get hybridUnitSystem => 'Hybrid';

  @override
  String get autoUnitSystem => 'Auto';

  @override
  String get languageAuto => 'Auto';

  @override
  String get unitSystem => 'Måttsystem';

  @override
  String get selectCountry => 'Välj land';

  @override
  String get hideHomeDashboardToolbar =>
      'Dölj verktygsfältet för startinstrumentpanelen';

  @override
  String get phoneNumberHelperText =>
      'Telefonnummer i E.164-format, t.ex. +1201550123';

  @override
  String get homeDashboard => 'Startinstrumentpanel';

  @override
  String get security => 'Säkerhet';

  @override
  String get twofactorAuthentication => 'Tvåfaktorsautentisering';

  @override
  String get verificationRequired => 'Verifiering krävs';

  @override
  String get twofactorAuthenticationIsRequired =>
      'Tvåfaktorsautentisering krävs';

  @override
  String get setUpAVerificationMethodToContinueWithYourLogin =>
      'Konfigurera en verifieringsmetod för att fortsätta logga in';

  @override
  String get setUpAVerificationMethod => 'Konfigurera en verifieringsmetod';

  @override
  String get totpSetupSuccessDescription =>
      'Nästa gång du loggar in behöver du ange en kod för tvåfaktorsautentisering';

  @override
  String get smsSetupSuccessDescription =>
      'Nästa gång du loggar in uppmanas du att ange säkerhetskoden som skickas till telefonnumret';

  @override
  String get emailSetupSuccessDescription =>
      'Nästa gång du loggar in uppmanas du att ange säkerhetskoden som skickas till din e-postadress';

  @override
  String get backupCodeSetupSuccessDescription =>
      'Nästa gång du loggar in kan du använda reservkoder för att klara tvåfaktorsautentiseringen';

  @override
  String get loginToApp => 'Logga in i appen';

  @override
  String get goBack => 'Gå tillbaka';

  @override
  String get done => 'Klar';

  @override
  String get thisWillMakeYourAccountLessSecure =>
      'Detta gör ditt konto mindre säkert';

  @override
  String areYouSureYouWantToDeactivate(Object providerName) {
    return 'Är du säker på att du vill inaktivera $providerName?';
  }

  @override
  String get yesDeactivate => 'Ja, inaktivera';

  @override
  String get enterAnEmailToUseAsYourAuthenticator =>
      'Ange en e-postadress att använda som din autentiseringsmetod.';

  @override
  String get enterAPhoneNumberToUseAsYourAuthenticator =>
      'Ange ett telefonnummer att använda som din autentiseringsmetod';

  @override
  String get sendCode => 'Skicka kod';

  @override
  String get copy => 'Kopiera';

  @override
  String get copiedToClipboard => 'Kopierat till urklipp';

  @override
  String get enter6digitsKeyFromYourAppHere => 'Ange den 6-siffriga koden här';

  @override
  String digitsCode(int count) {
    return '$count-siffrig kod';
  }

  @override
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode =>
      'Kopiera den 32 tecken långa nyckeln till din autentiseringsapp eller skanna QR-koden nedan';

  @override
  String get applyChanges => 'Tillämpa ändringar';

  @override
  String get discardChanges => 'Ignorera ändringar';

  @override
  String get yesDiscard => 'Ja, ignorera';

  @override
  String get thisActionCannotBeUndone => 'Den här åtgärden kan inte ångras';

  @override
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou =>
      'Tvåfaktorsautentisering skyddar ditt konto mot obehörig åtkomst. Allt du behöver göra är att ange en säkerhetskod när du loggar in.';

  @override
  String get calculatedField => 'Beräknat fält';

  @override
  String get apiKey => 'API-nyckel';

  @override
  String get aiModel => 'AI-modell';

  @override
  String get adminSettings => 'Administratörsinställningar';

  @override
  String get job => 'Jobb';

  @override
  String get mobileAppBundle => 'Mobilpaket';

  @override
  String get mobileApp => 'Mobilapp';

  @override
  String get domain => 'Domän';

  @override
  String get oauth2Client => 'OAuth 2.0-klient';

  @override
  String get queueStats => 'Köstatistik';

  @override
  String get phoneIsRequired => 'Telefonnummer krävs';

  @override
  String get phoneIsInvalid => 'Telefonnumret är ogiltigt';

  @override
  String get postalCodeIsInvalid => 'Postnumret är ogiltigt';

  @override
  String get addVerificationMethod => 'Lägg till verifieringsmetod';

  @override
  String get imageSavedToGallery => 'Sparad i plattformens \'Bildgalleri\'';

  @override
  String get failedToSaveImage => 'Det gick inte att spara bilden';

  @override
  String nSelected(int count) {
    return '$count valda';
  }

  @override
  String get selectAll => 'Välj alla inlästa';

  @override
  String failedToPerformOperation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count åtgärder misslyckades',
      one: '$count åtgärd misslyckades',
    );
    return '$_temp0';
  }

  @override
  String deleteSelectedNotifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Radera $count aviseringar?',
      one: 'Radera $count avisering?',
    );
    return '$_temp0';
  }

  @override
  String markSelectedNotificationsAsRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Markera $count aviseringar som lästa?',
      one: 'Markera $count avisering som läst?',
    );
    return '$_temp0';
  }

  @override
  String gettingDataFromHost(Object host) {
    return 'Hämtar data från din värd $host';
  }

  @override
  String loggingYouIntoHost(Object host) {
    return 'Loggar in dig på värden $host';
  }

  @override
  String switchingToNewHost(Object host) {
    return 'Byter till den nya värden $host';
  }

  @override
  String failedToObtainLoginTokenFromHost(Object host) {
    return 'Det gick inte att hämta en inloggningstoken från $host. Skanna en ny QR-kod.';
  }

  @override
  String failedToConnectToHost(Object host) {
    return 'Det gick inte att ansluta till $host';
  }

  @override
  String hostIsNotThingsBoard(Object host) {
    return '$host är inte en ThingsBoard-server';
  }

  @override
  String get qrCodeSessionIsNoLongerValid =>
      'QR-kodens session är inte längre giltig. Uppdatera QR-koden och skanna igen.';

  @override
  String get openThisLinkTitle => 'Öppna den här länken?';

  @override
  String get linkOpensSignInPage =>
      'Den här länken öppnar inloggningssidan för den här servern. Du loggas ut från din nuvarande server.';

  @override
  String get linkOpensSignInPageOnly =>
      'Den här länken öppnar inloggningssidan för den här servern.';

  @override
  String linkSignsInAs(Object email) {
    return 'Den här länken loggar in dig på den här servern som $email.';
  }

  @override
  String get linkSignsIn => 'Den här länken loggar in dig på den här servern.';

  @override
  String get serverConnectionNotSecure =>
      'Den här servern använder inte en säker anslutning.';

  @override
  String get linkToOtherServerNotAllowed =>
      'Den här appen fungerar bara med sin egen server och kan inte öppna den här länken.';

  @override
  String get liveTrackingActive => 'Platsspårning i realtid';

  @override
  String get liveTrackingPaused => 'Platsspårning pausad';

  @override
  String get liveTrackingFixes => 'Positioner';

  @override
  String get liveTrackingSaved => 'Sparade';

  @override
  String get liveTrackingErrors => 'Fel';

  @override
  String liveTrackingCount(String label, int value) {
    return '$label: $value';
  }

  @override
  String get liveTrackingStop => 'Stoppa';

  @override
  String get liveTrackingPause => 'Pausa';

  @override
  String get liveTrackingResume => 'Återuppta';

  @override
  String get liveTrackingHide => 'Dölj';

  @override
  String get liveTrackingSessionTitle => 'Platsspårning i realtid';

  @override
  String get liveTrackingTarget => 'Spara plats till entitet';

  @override
  String get liveTrackingDashboard => 'Instrumentpanel';

  @override
  String get liveTrackingStatus => 'Status';

  @override
  String get liveTrackingStarted => 'Starttid';

  @override
  String get liveTrackingLastFix => 'Senaste position';

  @override
  String get liveTrackingLastError => 'Senaste fel';

  @override
  String get liveTrackingErrorTargetNotFound =>
      'Det går inte att spara till den här entiteten — den finns inte längre. Spårningen fortsätter; uppdatera målet i instrumentpanelens åtgärd.';

  @override
  String get liveTrackingErrorNoConnection =>
      'Ingen anslutning till servern. De här positionerna sparades inte — sparandet återupptas när du är online igen.';

  @override
  String get liveTrackingErrorUnauthorized =>
      'Din session har avslutats. Logga in igen för att fortsätta spara positionen.';

  @override
  String get liveTrackingErrorSavePermissionDenied =>
      'Det går inte att spara till den här entiteten — du saknar behörighet. Spårningen fortsätter; be din administratör att ge dig åtkomst.';

  @override
  String get liveTrackingErrorSaveFailed =>
      'Det gick inte att spara den här positionen på servern. Ett nytt försök görs vid nästa position.';

  @override
  String get liveTrackingErrorServicesDisabled =>
      'Platstjänster är avstängda på den här enheten.';

  @override
  String get liveTrackingErrorPermissionDenied => 'Platsbehörigheten nekades.';

  @override
  String get liveTrackingErrorPermissionDeniedForever =>
      'Platsbehörigheten är permanent nekad. Aktivera den i appens inställningar.';

  @override
  String get liveTrackingErrorLocation =>
      'Det gick inte att fastställa positionen.';

  @override
  String get liveTrackingMenuTitle => 'Platsspårning i realtid';

  @override
  String get liveTrackingNoRecord =>
      'Ingen aktiv spårning och ingen nyligen avslutad session.';

  @override
  String get liveTrackingLastSession => 'Senaste session';

  @override
  String get liveTrackingStartAgain => 'Starta igen';

  @override
  String get liveTrackingEnded => 'Sluttid';

  @override
  String get liveTrackingEndReason => 'Orsak till avslut';

  @override
  String get liveTrackingEndReasonManual => 'Stoppad manuellt';

  @override
  String get liveTrackingEndReasonMaxDuration => 'Maximal varaktighet uppnådd';

  @override
  String get liveTrackingEndReasonInterrupted => 'Avbruten';

  @override
  String get serverUpdateRequired => 'Serveruppdatering krävs';

  @override
  String get backToLogin => 'Tillbaka till inloggningen';

  @override
  String serverRequiresVersion(String minVersion) {
    return 'Den här appen fungerar med ThingsBoard $minVersion eller senare.';
  }

  @override
  String get serverLabel => 'Server';

  @override
  String get versionLabel => 'Version';

  @override
  String get askAdminToUpdateServer =>
      'Be din serveradministratör att uppdatera servern.';

  @override
  String get deviceClaimFailed =>
      'Det gick inte att göra anspråk på enheten. Försök igen.';

  @override
  String get deviceToClaimNotFound =>
      'Enheten hittades inte. Kontakta enhetens leverantör.';

  @override
  String get enableAuthenticatorApp => 'Aktivera autentiseringsapp';

  @override
  String get enableSmsAuthenticator => 'Aktivera autentisering via SMS';

  @override
  String get enableEmailAuthenticator => 'Aktivera autentisering via e-post';

  @override
  String get getBackupCode => 'Hämta reservkod';

  @override
  String get twoFaTotpDescription =>
      'Använd appar som Google Authenticator, Authy eller Duo på din telefon för att autentisera dig. Appen genererar en säkerhetskod för inloggning.';

  @override
  String get twoFaSmsDescription =>
      'Använd din telefon för att autentisera dig. Vi skickar en säkerhetskod via SMS när du loggar in.';

  @override
  String get twoFaEmailDescription =>
      'Använd en säkerhetskod som skickas till din e-postadress för att autentisera dig.';

  @override
  String get twoFaBackupCodeDescription =>
      'Dessa utskrivbara engångskoder låter dig logga in när du inte har tillgång till telefonen, till exempel när du är ute och reser.';

  @override
  String get openInAuthenticatorApp => 'Öppna i autentiseringsapp';

  @override
  String get noAuthenticatorAppFound =>
      'Ingen autentiseringsapp hittades. Kopiera nyckeln till din app i stället.';

  @override
  String twoFaProviderEnabled(String provider) {
    return '$provider har aktiverats';
  }

  @override
  String twoFaRequiredByAdmin(String email) {
    return 'Din administratör kräver tvåfaktorsautentisering för $email.';
  }

  @override
  String get recommended => 'Rekommenderas';

  @override
  String get addBackupCodesHint =>
      'Lägg även till reservkoder så att du fortfarande kan logga in om du tappar bort telefonen.';

  @override
  String get totpSecretKey => 'Hemlig nyckel';

  @override
  String get backupCodesDescription =>
      'Skriv ut koderna så att du har dem till hands när du behöver använda dem för att logga in på ditt konto. Du kan använda varje reservkod en gång.';

  @override
  String get backupCodesWarning =>
      'När du lämnar den här sidan kan koderna inte visas igen. Förvara dem säkert med hjälp av alternativen nedan.';

  @override
  String get downloadTxt => 'Ladda ned (txt)';

  @override
  String get navigateToDashboardUnavailable =>
      'Den här instrumentpanelen finns inte eller så har du inte åtkomst till den';
}
