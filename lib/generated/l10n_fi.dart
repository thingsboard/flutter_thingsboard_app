// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class SFi extends S {
  SFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'ThingsBoard';

  @override
  String get home => 'Etusivu';

  @override
  String devices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laitteet',
      one: 'Laite',
    );
    return '$_temp0';
  }

  @override
  String get more => 'Lisää';

  @override
  String get customers => 'Asiakkaat';

  @override
  String get assets => 'Kohteet';

  @override
  String get tenants => 'Vuokraajat';

  @override
  String get auditLogs => 'Tarkastuslokit';

  @override
  String get noCustomersFound => 'Asiakkaita ei löytynyt';

  @override
  String get noAssetsFound => 'Kohteita ei löytynyt';

  @override
  String get noTenantsFound => 'Vuokraajia ei löytynyt';

  @override
  String get noDevicesFound => 'Laitteita ei löytynyt';

  @override
  String get noAuditLogsFound => 'Tarkastuslokeja ei löytynyt';

  @override
  String get logout => 'Kirjaudu ulos';

  @override
  String get login => 'Kirjaudu sisään';

  @override
  String get loginToYourAccount => 'Kirjaudu tilillesi';

  @override
  String get email => 'Sähköposti';

  @override
  String get emailInvalidText => 'Virheellinen sähköpostimuoto.';

  @override
  String get username => 'käyttäjätunnus';

  @override
  String get password => 'Salasana';

  @override
  String get passwordForgotText => 'Unohditko salasanan?';

  @override
  String get passwordReset => 'Palauta salasana';

  @override
  String get passwordResetText =>
      'Anna tiliisi liitetty sähköpostiosoite, niin lähetämme sähköpostiviestin, jossa on salasanan palautuslinkki';

  @override
  String get requestPasswordReset => 'Pyydä salasanan palautusta';

  @override
  String get emailVersificationSuccessfullySentNotification =>
      'Sähköpostin vahvistuslinkki lähetettiin onnistuneesti!';

  @override
  String get or => 'TAI';

  @override
  String get no => 'Ei';

  @override
  String get yes => 'Kyllä';

  @override
  String get title => 'Otsikko';

  @override
  String get country => 'Maa';

  @override
  String get city => 'Kaupunki';

  @override
  String get stateOrProvince => 'Osavaltio / provinssi';

  @override
  String get postalCode => 'Postinumero';

  @override
  String get address => 'Osoite';

  @override
  String get address2 => 'Osoite 2';

  @override
  String get phone => 'Puhelin';

  @override
  String get alarmClearTitle => 'Nollaa hälytys';

  @override
  String get alarmClearText => 'Haluatko varmasti nollata hälytyksen?';

  @override
  String get alarmAcknowledgeTitle => 'Kuittaa hälytys';

  @override
  String get alarmAcknowledgeText => 'Haluatko varmasti kuitata hälytyksen?';

  @override
  String get assetName => 'Kohteen nimi';

  @override
  String get type => 'Tyyppi';

  @override
  String get label => 'Nimiö';

  @override
  String get auditLogDetails => 'Tarkastuslokin tiedot';

  @override
  String get customerDetails => 'Asiakkaan tiedot';

  @override
  String get assetDetails => 'Kohteen tiedot';

  @override
  String get tenantDetails => 'Vuokraajan tiedot';

  @override
  String get entityType => 'Entiteettityyppi';

  @override
  String get actionData => 'Toiminnon tiedot';

  @override
  String get failureDetails => 'Virheen tiedot';

  @override
  String get allDevices => 'Kaikki laitteet';

  @override
  String get active => 'Aktiivinen';

  @override
  String get inactive => 'Epäaktiivinen';

  @override
  String get deviceActive => 'Aktiivinen';

  @override
  String get deviceInactive => 'Epäaktiivinen';

  @override
  String get activeDevices => 'Aktiiviset';

  @override
  String get inactiveDevices => 'Epäaktiiviset';

  @override
  String get alarmStatusActiveAcknowledged => 'Aktiivinen, kuitattu';

  @override
  String get alarmStatusActiveUnacknowledged => 'Aktiivinen, kuittaamaton';

  @override
  String get alarmStatusClearedAcknowledged => 'Nollattu, kuitattu';

  @override
  String get alarmStatusClearedUnacknowledged => 'Nollattu, kuittaamaton';

  @override
  String get alarmStatusFilterActive => 'Aktiivinen';

  @override
  String get systemAdministrator => 'Järjestelmänvalvoja';

  @override
  String get tenantAdministrator => 'Vuokraajan järjestelmänvalvoja';

  @override
  String get customer => 'Asiakas';

  @override
  String get changePassword => 'Vaihda salasana';

  @override
  String get currentPasswordRequireText => 'Nykyinen salasana vaaditaan.';

  @override
  String get currentPassword => 'Nykyinen salasana';

  @override
  String get newPasswordRequireText => 'Uusi salasana vaaditaan.';

  @override
  String get newPassword => 'Uusi salasana';

  @override
  String get newPassword2RequireText => 'Uuden salasanan vahvistus vaaditaan.';

  @override
  String get newPassword2 => 'Vahvista uusi salasana';

  @override
  String get passwordErrorNotification =>
      'Annettujen salasanojen on oltava samat!';

  @override
  String get profileSuccessNotification => 'Profiili päivitetty';

  @override
  String get passwordSuccessNotification => 'Salasana vaihdettu';

  @override
  String get notImplemented => 'Ei toteutettu!';

  @override
  String get listIsEmptyText => 'Luettelo on tällä hetkellä tyhjä.';

  @override
  String get tryAgain => 'Yritä uudelleen';

  @override
  String get verifyYourIdentity => 'Vahvista henkilöllisyytesi';

  @override
  String get continueText => 'Jatka';

  @override
  String get resendCode => 'Lähetä koodi uudelleen';

  @override
  String resendCodeWait(num time) {
    String _temp0 = intl.Intl.pluralLogic(
      time,
      locale: localeName,
      other: '$time sekunnin',
    );
    return 'Lähetä koodi uudelleen $_temp0 kuluttua';
  }

  @override
  String get totpAuthDescription => 'Anna todennussovelluksesi suojauskoodi.';

  @override
  String smsAuthDescription(Object contact) {
    return 'Suojauskoodi on lähetetty puhelinnumeroosi $contact.';
  }

  @override
  String emailAuthDescription(Object contact) {
    return 'Suojauskoodi on lähetetty sähköpostiosoitteeseesi $contact.';
  }

  @override
  String get backupCodeAuthDescription => 'Anna yksi varakoodeistasi.';

  @override
  String get toptAuthPlaceholder => 'Koodi';

  @override
  String get smsAuthPlaceholder => 'SMS-koodi';

  @override
  String get emailAuthPlaceholder => 'Sähköpostikoodi';

  @override
  String get backupCodeAuthPlaceholder => 'Varakoodi';

  @override
  String get verificationCodeIncorrect => 'Vahvistuskoodi on väärä';

  @override
  String get verificationCodeManyRequest =>
      'Liian monta vahvistuskoodin tarkistuspyyntöä';

  @override
  String get tryAnotherWay => 'Kokeile toista tapaa';

  @override
  String get selectWayToVerify => 'Valitse vahvistustapa';

  @override
  String get mfaProviderTopt => 'Todennussovellus';

  @override
  String get mfaProviderSms => 'SMS';

  @override
  String get mfaProviderEmail => 'Sähköposti';

  @override
  String get mfaProviderBackupCode => 'Varakoodi';

  @override
  String get newUserText => 'Uusi käyttäjä?';

  @override
  String get createAccount => 'Luo tili';

  @override
  String get emailVerification => 'Sähköpostiosoitteen vahvistus';

  @override
  String get emailVerificationSentText =>
      'Vahvistustiedot sisältävä sähköposti lähetettiin annettuun sähköpostiosoitteeseen ';

  @override
  String get emailVerificationInstructionsText =>
      'Viimeistele rekisteröityminen noudattamalla sähköpostissa annettuja ohjeita. Huomautus: jos sähköpostia ei kuulu, tarkista roskapostikansio tai lähetä sähköposti uudelleen napauttamalla ”Lähetä uudelleen” -painiketta.';

  @override
  String get resend => 'Lähetä uudelleen';

  @override
  String get activatingAccount => 'Aktivoidaan tiliä...';

  @override
  String get accountActivated => 'Tili aktivoitu onnistuneesti!';

  @override
  String get emailVerified => 'Sähköposti vahvistettu';

  @override
  String get activatingAccountText =>
      'Tiliäsi aktivoidaan parhaillaan.\nOdota...';

  @override
  String accountActivatedText(Object appTitle) {
    return 'Onnittelut!\nTilisi palvelussa $appTitle on aktivoitu.\nVoit nyt kirjautua palveluun $appTitle.';
  }

  @override
  String get privacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get cancel => 'Peruuta';

  @override
  String get accept => 'Hyväksy';

  @override
  String get termsOfUse => 'Käyttöehdot';

  @override
  String get firstName => 'Etunimi';

  @override
  String get lastName => 'Sukunimi';

  @override
  String get imNotARobot => 'En ole robotti';

  @override
  String get signUp => 'Rekisteröidy';

  @override
  String get alreadyHaveAnAccount => 'Onko sinulla jo tili?';

  @override
  String get signIn => 'Kirjaudu sisään';

  @override
  String get inactiveUserAlreadyExists =>
      'Ei-aktiivinen käyttäjä on jo olemassa';

  @override
  String get inactiveUserAlreadyExistsMessage =>
      'Järjestelmässä on jo rekisteröity käyttäjä, jonka sähköpostiosoitetta ei ole vahvistettu.\nNapauta ”Lähetä uudelleen” -painiketta, jos haluat lähettää vahvistussähköpostin uudelleen.';

  @override
  String get assignee => 'Vastuuhenkilö';

  @override
  String get alarmTypes => 'Hälytystyypit';

  @override
  String get details => 'Tiedot';

  @override
  String get status => 'Tila';

  @override
  String get severity => 'Vakavuus';

  @override
  String get originator => 'Lähettäjä';

  @override
  String get startTime => 'Alkamisaika';

  @override
  String get duration => 'Kesto';

  @override
  String durationDays(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value päivää',
      one: '$value päivä',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value tuntia',
      one: '$value tunti',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value minuuttia',
      one: '$value minuutti',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value sekuntia',
      one: '$value sekunti',
    );
    return '$_temp0';
  }

  @override
  String get viewDashboard => 'Näytä kojelauta';

  @override
  String get activity => 'Toimintahistoria';

  @override
  String get addCommentMessage => 'Lisää kommentti...';

  @override
  String get clear => 'Nollaa';

  @override
  String get acknowledge => 'Kuittaa';

  @override
  String get edit => 'Muokkaa';

  @override
  String get editProfile => 'Muokkaa profiilia';

  @override
  String get delete => 'Poista';

  @override
  String get edited => 'Muokattu';

  @override
  String get deleteComment => 'Poista kommentti';

  @override
  String get areYouSure => 'Oletko varma?';

  @override
  String get noResultsFound => 'Tuloksia ei löytynyt';

  @override
  String get tryRefiningYourQuery => 'Yritä tarkentaa hakuasi';

  @override
  String get failedToLoadTheList => 'Luettelon lataaminen epäonnistui';

  @override
  String get tryRefreshing => 'Yritä päivittää';

  @override
  String get refresh => 'Päivitä';

  @override
  String get users => 'Käyttäjät';

  @override
  String get unassigned => 'Ei määritetty';

  @override
  String get failedToLoadAlarmDetails =>
      'Hälytyksen tietojen lataaminen epäonnistui';

  @override
  String get somethingWentWrong => 'Jokin meni vikaan';

  @override
  String get chooseRegion => 'Valitse alue';

  @override
  String get regions => 'Alueet';

  @override
  String get selectRegion => 'Valitse alue';

  @override
  String get northAmerica => 'Pohjois-Amerikka';

  @override
  String get europe => 'Eurooppa';

  @override
  String get northAmericaRegionShort => 'Pohjois-Virginia';

  @override
  String get europeRegionShort => 'Frankfurt';

  @override
  String get deviceList => 'Laiteluettelo';

  @override
  String dashboards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kojelaudat',
      one: 'Kojelauta',
    );
    return '$_temp0';
  }

  @override
  String get updateRequired => 'Päivitys vaaditaan';

  @override
  String updateTo(Object version) {
    return 'Päivitä versioon $version';
  }

  @override
  String get next => 'Seuraava';

  @override
  String get confirmation => 'Vahvistus';

  @override
  String get wifiPassword => 'Wi-Fi-salasana';

  @override
  String wifiHelpMessage(Object deviceName) {
    return 'Jatka laitteen $deviceName määrittämistä antamalla verkon tunnistetiedot.';
  }

  @override
  String wifiPasswordMessage(Object network) {
    return 'Anna verkon $network salasana';
  }

  @override
  String permissionsNotEnoughMessage(Object permissions) {
    return 'Sinulla ei ole jatkamiseen tarvittavia käyttöoikeuksia ”$permissions”. Myönnä tarvittavat käyttöoikeudet ja napauta ”Yritä uudelleen”.';
  }

  @override
  String get sendingWifiCredentials => 'Lähetetään Wi-Fi-tunnistetietoja';

  @override
  String get confirmingWifiConnection => 'Vahvistetaan Wi-Fi-yhteyttä';

  @override
  String get provisionedSuccessfully => 'Laitteen provisiointi onnistui';

  @override
  String get returnToDashboard => 'Palaa kojelautaan';

  @override
  String cannotEstablishSession(Object deviceName) {
    return 'Istuntoa laitteen $deviceName kanssa ei voi muodostaa. Yritä uudelleen';
  }

  @override
  String get claimingDevice => 'Lunastetaan laitetta';

  @override
  String get claimingMessageSuccess => 'Laite on\nlunastettu onnistuneesti';

  @override
  String openAppSettingsToGrantPermissionMessage(Object permissions) {
    return 'Sinulla ei ole jatkamiseen tarvittavia käyttöoikeuksia ”$permissions”. Avaa sovelluksen asetukset, myönnä käyttöoikeudet ja napauta ”Yritä uudelleen”.';
  }

  @override
  String get scanACode => 'Skannaa koodi';

  @override
  String get allowAccess => 'Salli käyttö';

  @override
  String get toggleCamera => 'Vaihda kameraa';

  @override
  String get toggleFlash => 'Salama päälle/pois';

  @override
  String get unableToUseCamera => 'Kameraa ei voi käyttää';

  @override
  String get openSettingsAndGrantAccessToCameraToContinue =>
      'Avaa asetukset ja salli kameran käyttö, jotta voit jatkaa';

  @override
  String get notFound => 'Ei löytynyt';

  @override
  String routeNotDefined(Object name) {
    return 'Reittiä ei ole määritetty: $name';
  }

  @override
  String get loginWith => 'KIRJAUDU PALVELULLA';

  @override
  String get scanQrCode => 'Skannaa QR-koodi';

  @override
  String get searchResults => 'Hakutulokset';

  @override
  String get viewAll => 'Näytä kaikki';

  @override
  String get requestedEntityDoesNotExists =>
      'Pyydettyä entiteettiä ei ole olemassa.';

  @override
  String get noAlarmsFound => 'Hälytyksiä ei löytynyt';

  @override
  String get filters => 'Suodattimet';

  @override
  String get alarmStatusList => 'Hälytystilojen luettelo';

  @override
  String get alarmSeverityList => 'Hälytyksen vakavuusluettelo';

  @override
  String get cleared => 'Nollattu';

  @override
  String get acknowledged => 'Kuitattu';

  @override
  String get unacknowledged => 'Kuittaamaton';

  @override
  String get critical => 'Kriittinen';

  @override
  String get major => 'Merkittävä';

  @override
  String get minor => 'Vähäinen';

  @override
  String get warning => 'Varoitus';

  @override
  String get indeterminate => 'Määrittämätön';

  @override
  String searchUsers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hae käyttäjiä',
      one: 'Hae käyttäjää',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'Palauta';

  @override
  String get update => 'Käytä';

  @override
  String get alarmTypeList => 'Hälytystyyppiluettelo';

  @override
  String get anyType => 'Mikä tahansa tyyppi';

  @override
  String get plusAlarmType => '+ Hälytystyyppi';

  @override
  String get all => 'Kaikki';

  @override
  String get allNotifications => 'Kaikki';

  @override
  String get unread => 'Lukematon';

  @override
  String get close => 'Sulje';

  @override
  String get fatalError => 'Vakava virhe';

  @override
  String get unknownError => 'Tuntematon virhe.';

  @override
  String get sessionExpired => 'Istunto on vanhentunut';

  @override
  String get fatalApplicationErrorOccurred =>
      'Sovelluksessa tapahtui vakava virhe:';

  @override
  String get connectionError => 'Yhteysvirhe';

  @override
  String get failedToConnectToServer =>
      'Yhteyden muodostaminen palvelimeen epäonnistui';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get mobileDashboardShouldBeConfiguredInDeviceProfile =>
      'Mobiilikojelauta on määritettävä laiteprofiilissa!';

  @override
  String get openWifiSettings => 'Avaa Wi-Fi-asetukset';

  @override
  String get connectToTheWifiYouUsuallyUse =>
      'Yhdistä Wi-Fi-verkkoon, jota käytät yleensä';

  @override
  String get returnToTheAppAndTapReadyButton =>
      'Palaa sovellukseen ja napauta Valmis-painiketta';

  @override
  String get pleaseFollowTheNextStepsToReconnectnyourPhoneToYour =>
      'Noudata seuraavia vaiheita yhdistääksesi puhelimesi\nuudelleen tavalliseen Wi-Fi-verkkoon';

  @override
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator =>
      'Push-ilmoituksia ei ole määritetty.\nOta yhteyttä järjestelmänvalvojaan.';

  @override
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase =>
      'Firebase-palvelua ei ole määritetty.\n Katso virallisesta Firebase-dokumentaatiosta\n ohjeet sen määrittämiseen.';

  @override
  String get markAllAsRead => 'Merkitse kaikki luetuiksi';

  @override
  String get profile => 'Profiili';

  @override
  String cantLaunchUrlLink(String link) {
    return 'URL-osoitetta ei voi avata: $link';
  }

  @override
  String get noDashboardsFound => 'Kojelautoja ei löytynyt';

  @override
  String get openAppSettings => 'Avaa sovelluksen asetukset';

  @override
  String get connectingToDevice => 'Yhdistetään laitteeseen';

  @override
  String get connectToDevice => 'Yhdistä laitteeseen';

  @override
  String get selectWifiNetwork => 'Valitse Wi-Fi-verkko';

  @override
  String get deviceProvisioning => 'Laitteiden provisiointi';

  @override
  String get permissions => 'Käyttöoikeudet';

  @override
  String get unableConnectToDevice => 'Laitteeseen ei voi yhdistää';

  @override
  String get deviceNotAbleToFindWifiNearby =>
      'Laite ei löydä Wi-Fi-verkkoa lähistöltä';

  @override
  String connectionToTheWifiNetworkFailednpleaseEnsureThatYour(Object name) {
    return 'Yhteys Wi-Fi-verkkoon $name epäonnistui.\nVarmista, että puhelimesi on yhdistetty laitteen Wi-Fi-verkkoon ja että paikallisen verkon käyttöoikeus on otettu käyttöön tälle sovellukselle puhelimen asetuksissa.';
  }

  @override
  String unableConnectToWifiBecauseNetworksWasntFoundByDevice(Object name) {
    return 'Wi-Fi-verkkoon ei voi yhdistää, koska laite $name ei löytänyt verkkoja';
  }

  @override
  String get pleaseFollowTheNextStepsToConnectYourPhoneTo =>
      'Noudata seuraavia vaiheita yhdistääksesi puhelimesi laitteeseen';

  @override
  String connectToWifiSimilarToWifiname(Object wifiName) {
    return 'Yhdistä Wi-Fi-verkkoon, jonka nimi muistuttaa nimeä $wifiName';
  }

  @override
  String get ready => 'Valmis';

  @override
  String get exitDeviceProvisioning => 'Poistu laitteen provisioinnista';

  @override
  String get noNotificationsFound => 'Ilmoituksia ei löytynyt';

  @override
  String get markAsRead => 'Merkitse luetuksi';

  @override
  String get url => 'URL';

  @override
  String get pleaseScanQrCodeOnYourDevice =>
      'Skannaa laitteessa oleva QR-koodi';

  @override
  String get search => 'Hae';

  @override
  String get tenant => 'Vuokraaja';

  @override
  String get tenantProfile => 'Vuokraajaprofiili';

  @override
  String get user => 'Käyttäjä';

  @override
  String get asset => 'Kohde';

  @override
  String get deviceProfile => 'Laiteprofiili';

  @override
  String get assetProfile => 'Kohdeprofiili';

  @override
  String alarms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hälytykset',
      one: 'Hälytys',
    );
    return '$_temp0';
  }

  @override
  String get ruleChain => 'Sääntöketju';

  @override
  String get ruleNode => 'Sääntösolmu';

  @override
  String get edge => 'Edge';

  @override
  String get entityView => 'Entiteettinäkymä';

  @override
  String get widgetsBundle => 'Widget-paketti';

  @override
  String get widgetType => 'Widget-tyyppi';

  @override
  String get apiUsageState => 'API-käytön tila';

  @override
  String get tbResource => 'Resurssi';

  @override
  String get otaPackage => 'OTA-paketti';

  @override
  String get rpc => 'RPC';

  @override
  String get queue => 'Jono';

  @override
  String get notificationTarget => 'Ilmoituksen vastaanottaja';

  @override
  String get notificationTemplate => 'Ilmoituspohja';

  @override
  String get notificationRequest => 'Ilmoituspyyntö';

  @override
  String notifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ilmoitukset',
      one: 'Ilmoitus',
    );
    return '$_temp0';
  }

  @override
  String get notificationRule => 'Ilmoitussääntö';

  @override
  String get entityGroup => 'Entiteettiryhmä';

  @override
  String get converter => 'Muunnin';

  @override
  String get integration => 'Integraatio';

  @override
  String get schedulerEvent => 'Ajastettu tapahtuma';

  @override
  String get blobEntity => 'Blob-entiteetti';

  @override
  String get role => 'Rooli';

  @override
  String get groupPermission => 'Ryhmän käyttöoikeus';

  @override
  String get actionStatusSuccess => 'Onnistui';

  @override
  String get actionStatusFailure => 'Epäonnistui';

  @override
  String get actionTypeAdded => 'Lisätty';

  @override
  String get actionTypeDeleted => 'Poistettu';

  @override
  String get actionTypeUpdated => 'Päivitetty';

  @override
  String get actionTypeAttributesUpdated => 'Attribuutit päivitetty';

  @override
  String get actionTypeAttributesDeleted => 'Attribuutit poistettu';

  @override
  String get actionTypeRpcCall => 'RPC-kutsu';

  @override
  String get actionTypeCredentialsUpdated => 'Tunnistetiedot päivitetty';

  @override
  String get actionTypeAssignedToCustomer => 'Määritetty asiakkaalle';

  @override
  String get actionTypeUnassignedFromCustomer =>
      'Määritys poistettu asiakkaalta';

  @override
  String get actionTypeActivated => 'Aktivoitu';

  @override
  String get actionTypeSuspended => 'Keskeytetty';

  @override
  String get actionTypeCredentialsRead => 'Tunnistetiedot luettu';

  @override
  String get actionTypeAttributesRead => 'Attribuutit luettu';

  @override
  String get actionTypeRelationAddOrUpdate => 'Relaatio päivitetty';

  @override
  String get actionTypeRelationDeleted => 'Relaatio poistettu';

  @override
  String get actionTypeRelationsDeleted => 'Kaikki relaatiot poistettu';

  @override
  String get actionTypeAlarmAck => 'Hälytys kuitattu';

  @override
  String get actionTypeAlarmClear => 'Hälytys nollattu';

  @override
  String get actionTypeAlarmDelete => 'Hälytys poistettu';

  @override
  String get actionTypeAlarmAssigned => 'Hälytys määritetty';

  @override
  String get actionTypeAlarmUnassigned => 'Hälytyksen määritys poistettu';

  @override
  String get actionTypeLogin => 'Kirjautuminen';

  @override
  String get actionTypeLogout => 'Uloskirjautuminen';

  @override
  String get actionTypeLockout => 'Lukitus';

  @override
  String get actionTypeAssignedFromTenant => 'Määritetty vuokraajalta';

  @override
  String get actionTypeAssignedToTenant => 'Määritetty vuokraajalle';

  @override
  String get actionTypeProvisionSuccess => 'Laite provisioitu';

  @override
  String get actionTypeProvisionFailure => 'Laitteen provisiointi epäonnistui';

  @override
  String get actionTypeTimeseriesUpdated => 'Telemetria päivitetty';

  @override
  String get actionTypeTimeseriesDeleted => 'Telemetria poistettu';

  @override
  String get actionTypeAssignedToEdge => 'Määritetty Edgelle';

  @override
  String get actionTypeUnassignedFromEdge => 'Määritys poistettu Edgeltä';

  @override
  String get actionTypeAddedComment => 'Kommentti lisätty';

  @override
  String get actionTypeUpdatedComment => 'Kommentti päivitetty';

  @override
  String get actionTypeDeletedComment => 'Kommentti poistettu';

  @override
  String get actionTypeSmsSent => 'SMS lähetetty';

  @override
  String get actionTypeAddedToEntityGroup => 'Lisätty entiteettiryhmään';

  @override
  String get actionTypeRemovedFromEntityGroup => 'Poistettu entiteettiryhmästä';

  @override
  String get actionTypeRestApiRuleEngineCall => 'REST API -sääntömoottorikutsu';

  @override
  String get actionTypeMadePublic => 'Tehty julkiseksi';

  @override
  String get actionTypeMadePrivate => 'Tehty yksityiseksi';

  @override
  String get actionTypeChangeOwner => 'Omistaja vaihdettu';

  @override
  String get youDontHavePermissionsToPerformThisOperation =>
      'Sinulla ei ole käyttöoikeuksia tämän toiminnon suorittamiseen!';

  @override
  String get itLooksLikeYourPermissionsArentSufficientToCompleteThis =>
      'Näyttää siltä, että käyttöoikeutesi eivät riitä tämän toiminnon suorittamiseen';

  @override
  String fieldIsRequired(String field) {
    return '$field vaaditaan.';
  }

  @override
  String get no2faProvidersFound => '2FA-vahvistustapoja ei löytynyt';

  @override
  String get pleaseContactYourSystemAdministrator =>
      'Ota yhteyttä järjestelmänvalvojaan';

  @override
  String errorOccured(Object e) {
    return 'Tapahtui virhe: $e';
  }

  @override
  String get unsavedChanges => 'Tallentamattomat muutokset';

  @override
  String get youHaveUnsavedChangesAreYouSureYouWantTo =>
      'Sinulla on tallentamattomia muutoksia. Haluatko varmasti poistua tältä sivulta?';

  @override
  String get deleteAccount => 'Poista tili';

  @override
  String accountDeletionDialogBody(Object authority) {
    return 'Oletko varma? Olet poistamassa tilisi ($authority).';
  }

  @override
  String get language => 'Kieli';

  @override
  String get metricUnitSystem => 'Metrinen';

  @override
  String get imperialUnitSystem => 'Brittiläinen';

  @override
  String get hybridUnitSystem => 'Hybridi';

  @override
  String get autoUnitSystem => 'Automaattinen';

  @override
  String get languageAuto => 'Automaattinen';

  @override
  String get unitSystem => 'Yksikköjärjestelmä';

  @override
  String get selectCountry => 'Valitse maa';

  @override
  String get hideHomeDashboardToolbar =>
      'Piilota etusivun kojelaudan työkalurivi';

  @override
  String get phoneNumberHelperText =>
      'Puhelinnumero E.164-muodossa, esim. +1201550123';

  @override
  String get homeDashboard => 'Etusivun kojelauta';

  @override
  String get security => 'Tietoturva';

  @override
  String get twofactorAuthentication => 'Kaksivaiheinen todennus';

  @override
  String get verificationRequired => 'Vahvistus vaaditaan';

  @override
  String get twofactorAuthenticationIsRequired =>
      'Kaksivaiheinen todennus vaaditaan';

  @override
  String get setUpAVerificationMethodToContinueWithYourLogin =>
      'Määritä vahvistustapa jatkaaksesi kirjautumista';

  @override
  String get setUpAVerificationMethod => 'Määritä vahvistustapa';

  @override
  String get totpSetupSuccessDescription =>
      'Kun kirjaudut seuraavan kerran sisään, sinun on annettava kaksivaiheisen todennuksen koodi';

  @override
  String get smsSetupSuccessDescription =>
      'Kun kirjaudut seuraavan kerran sisään, sinua pyydetään antamaan suojauskoodi, joka lähetetään puhelinnumeroon';

  @override
  String get emailSetupSuccessDescription =>
      'Kun kirjaudut seuraavan kerran sisään, sinua pyydetään antamaan suojauskoodi, joka lähetetään sähköpostiosoitteeseesi';

  @override
  String get backupCodeSetupSuccessDescription =>
      'Kun kirjaudut seuraavan kerran sisään, voit läpäistä kaksivaiheisen todennuksen varakoodeilla';

  @override
  String get loginToApp => 'Kirjaudu sovellukseen';

  @override
  String get goBack => 'Palaa takaisin';

  @override
  String get done => 'Valmis';

  @override
  String get thisWillMakeYourAccountLessSecure =>
      'Tämä heikentää tilisi suojausta';

  @override
  String areYouSureYouWantToDeactivate(Object providerName) {
    return 'Haluatko varmasti poistaa käytöstä todennustavan ”$providerName”?';
  }

  @override
  String get yesDeactivate => 'Kyllä, poista käytöstä';

  @override
  String get enterAnEmailToUseAsYourAuthenticator =>
      'Anna sähköpostiosoite, jota käytetään todentajana.';

  @override
  String get enterAPhoneNumberToUseAsYourAuthenticator =>
      'Anna puhelinnumero, jota käytetään todentajana';

  @override
  String get sendCode => 'Lähetä koodi';

  @override
  String get copy => 'Kopioi';

  @override
  String get copiedToClipboard => 'Kopioitu leikepöydälle';

  @override
  String get enter6digitsKeyFromYourAppHere => 'Anna 6-numeroinen koodi tähän';

  @override
  String digitsCode(int count) {
    return '$count-numeroinen koodi';
  }

  @override
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode =>
      'Kopioi 32-merkkinen avain todennussovellukseesi tai skannaa alla oleva QR-koodi';

  @override
  String get applyChanges => 'Ota muutokset käyttöön';

  @override
  String get discardChanges => 'Hylkää muutokset';

  @override
  String get yesDiscard => 'Kyllä, hylkää';

  @override
  String get thisActionCannotBeUndone => 'Tätä toimintoa ei voi kumota';

  @override
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou =>
      'Kaksivaiheinen todennus suojaa tiliäsi luvattomalta käytöltä. Sinun tarvitsee vain antaa suojauskoodi kirjautuessasi.';

  @override
  String get calculatedField => 'Laskettu kenttä';

  @override
  String get apiKey => 'API-avain';

  @override
  String get aiModel => 'Tekoälymalli';

  @override
  String get adminSettings => 'Järjestelmänvalvojan asetukset';

  @override
  String get job => 'Tehtävä';

  @override
  String get mobileAppBundle => 'Mobiilipaketti';

  @override
  String get mobileApp => 'Mobiilisovellus';

  @override
  String get domain => 'Toimialue';

  @override
  String get oauth2Client => 'OAuth 2.0 -asiakasohjelma';

  @override
  String get queueStats => 'Jonotilastot';

  @override
  String get phoneIsRequired => 'Puhelinnumero vaaditaan';

  @override
  String get phoneIsInvalid => 'Puhelinnumero on virheellinen';

  @override
  String get postalCodeIsInvalid => 'Postinumero on virheellinen';

  @override
  String get addVerificationMethod => 'Lisää vahvistustapa';

  @override
  String get imageSavedToGallery => 'Tallennettu alustan osioon ”Kuvagalleria”';

  @override
  String get failedToSaveImage => 'Kuvan tallennus epäonnistui';

  @override
  String nSelected(int count) {
    return 'Valittuna: $count';
  }

  @override
  String get selectAll => 'Valitse kaikki ladatut';

  @override
  String failedToPerformOperation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count toimintoa epäonnistui',
      one: '$count toiminto epäonnistui',
    );
    return '$_temp0';
  }

  @override
  String deleteSelectedNotifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Haluatko poistaa $count ilmoitusta?',
      one: 'Haluatko poistaa $count ilmoituksen?',
    );
    return '$_temp0';
  }

  @override
  String markSelectedNotificationsAsRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Haluatko merkitä $count ilmoitusta luetuiksi?',
      one: 'Haluatko merkitä $count ilmoituksen luetuksi?',
    );
    return '$_temp0';
  }

  @override
  String gettingDataFromHost(Object host) {
    return 'Haetaan tietoja isännästä $host';
  }

  @override
  String loggingYouIntoHost(Object host) {
    return 'Kirjaudutaan sisään isäntään $host';
  }

  @override
  String switchingToNewHost(Object host) {
    return 'Vaihdetaan uuteen isäntään $host';
  }

  @override
  String failedToObtainLoginTokenFromHost(Object host) {
    return 'Kirjautumistokenin hakeminen isännästä $host epäonnistui. Skannaa uusi QR-koodi.';
  }

  @override
  String failedToConnectToHost(Object host) {
    return 'Yhteyden muodostaminen isäntään $host epäonnistui';
  }

  @override
  String hostIsNotThingsBoard(Object host) {
    return '$host ei ole ThingsBoard-palvelin';
  }

  @override
  String get qrCodeSessionIsNoLongerValid =>
      'QR-koodin istunto ei ole enää voimassa. Päivitä QR-koodi ja skannaa uudelleen.';

  @override
  String get openThisLinkTitle => 'Haluatko avata tämän linkin?';

  @override
  String get linkOpensSignInPage =>
      'Tämä linkki avaa tämän palvelimen kirjautumissivun. Sinut kirjataan ulos nykyiseltä palvelimeltasi.';

  @override
  String get linkOpensSignInPageOnly =>
      'Tämä linkki avaa tämän palvelimen kirjautumissivun.';

  @override
  String linkSignsInAs(Object email) {
    return 'Tämä linkki kirjaa sinut sisään tälle palvelimelle käyttäjänä $email.';
  }

  @override
  String get linkSignsIn =>
      'Tämä linkki kirjaa sinut sisään tälle palvelimelle.';

  @override
  String get serverConnectionNotSecure =>
      'Tämä palvelin ei käytä suojattua yhteyttä.';

  @override
  String get linkToOtherServerNotAllowed =>
      'Tämä sovellus toimii vain oman palvelimensa kanssa eikä voi avata tätä linkkiä.';

  @override
  String get liveTrackingActive => 'Reaaliaikainen sijainnin seuranta';

  @override
  String get liveTrackingPaused => 'Reaaliaikainen seuranta tauolla';

  @override
  String get liveTrackingFixes => 'Paikannukset';

  @override
  String get liveTrackingSaved => 'Tallennettu';

  @override
  String get liveTrackingErrors => 'Virheet';

  @override
  String liveTrackingCount(String label, int value) {
    return '$label: $value';
  }

  @override
  String get liveTrackingStop => 'Pysäytä';

  @override
  String get liveTrackingPause => 'Tauko';

  @override
  String get liveTrackingResume => 'Jatka';

  @override
  String get liveTrackingHide => 'Piilota';

  @override
  String get liveTrackingSessionTitle => 'Reaaliaikainen sijainnin seuranta';

  @override
  String get liveTrackingTarget => 'Tallenna sijainti entiteettiin';

  @override
  String get liveTrackingDashboard => 'Kojelauta';

  @override
  String get liveTrackingStatus => 'Tila';

  @override
  String get liveTrackingStarted => 'Alkamisaika';

  @override
  String get liveTrackingLastFix => 'Viimeisin paikannus';

  @override
  String get liveTrackingLastError => 'Viimeisin virhe';

  @override
  String get liveTrackingErrorTargetNotFound =>
      'Tähän entiteettiin ei voi tallentaa — sitä ei ole enää olemassa. Seuranta jatkuu; päivitä määränpää kojelaudan toiminnossa.';

  @override
  String get liveTrackingErrorNoConnection =>
      'Ei yhteyttä palvelimeen. Näitä paikannuksia ei tallennettu — tallennus jatkuu, kun olet taas yhteydessä.';

  @override
  String get liveTrackingErrorUnauthorized =>
      'Istuntosi päättyi. Kirjaudu uudelleen sisään, jotta sijainnin tallennus jatkuu.';

  @override
  String get liveTrackingErrorSavePermissionDenied =>
      'Tähän entiteettiin ei voi tallentaa — sinulla ei ole käyttöoikeutta. Seuranta jatkuu; pyydä järjestelmänvalvojaa myöntämään käyttöoikeus.';

  @override
  String get liveTrackingErrorSaveFailed =>
      'Tämän paikannuksen tallentaminen palvelimelle epäonnistui. Tallennusta yritetään uudelleen seuraavan paikannuksen yhteydessä.';

  @override
  String get liveTrackingErrorServicesDisabled =>
      'Sijaintipalvelut on poistettu käytöstä tässä laitteessa.';

  @override
  String get liveTrackingErrorPermissionDenied =>
      'Sijainnin käyttöoikeus evättiin.';

  @override
  String get liveTrackingErrorPermissionDeniedForever =>
      'Sijainnin käyttöoikeus on evätty pysyvästi. Ota se käyttöön sovelluksen asetuksissa.';

  @override
  String get liveTrackingErrorLocation => 'Sijainnin paikannus epäonnistui.';

  @override
  String get liveTrackingMenuTitle => 'Reaaliaikainen sijainnin seuranta';

  @override
  String get liveTrackingNoRecord =>
      'Ei aktiivista seurantaa eikä viimeaikaista istuntoa.';

  @override
  String get liveTrackingLastSession => 'Viimeisin istunto';

  @override
  String get liveTrackingStartAgain => 'Aloita uudelleen';

  @override
  String get liveTrackingEnded => 'Päättymisaika';

  @override
  String get liveTrackingEndReason => 'Päättymisen syy';

  @override
  String get liveTrackingEndReasonManual => 'Pysäytetty manuaalisesti';

  @override
  String get liveTrackingEndReasonMaxDuration => 'Enimmäiskesto saavutettu';

  @override
  String get liveTrackingEndReasonInterrupted => 'Keskeytetty';

  @override
  String get serverUpdateRequired => 'Palvelimen versiopäivitys vaaditaan';

  @override
  String get backToLogin => 'Takaisin kirjautumiseen';

  @override
  String serverRequiresVersion(String minVersion) {
    return 'Tämä sovellus toimii ThingsBoardin version $minVersion tai uudemman kanssa.';
  }

  @override
  String get serverLabel => 'Palvelin';

  @override
  String get versionLabel => 'Versio';

  @override
  String get askAdminToUpdateServer =>
      'Pyydä palvelimen ylläpitäjää päivittämään palvelin.';

  @override
  String get deviceClaimFailed =>
      'Laitetta ei voitu lunastaa. Yritä uudelleen.';

  @override
  String get deviceToClaimNotFound =>
      'Laitetta ei löytynyt. Ota yhteyttä laitteen toimittajaan.';

  @override
  String get enableAuthenticatorApp => 'Ota todennussovellus käyttöön';

  @override
  String get enableSmsAuthenticator => 'Ota SMS-todennus käyttöön';

  @override
  String get enableEmailAuthenticator => 'Ota sähköpostitodennus käyttöön';

  @override
  String get getBackupCode => 'Hanki varakoodi';

  @override
  String get twoFaTotpDescription =>
      'Käytä todentamiseen puhelimesi sovellusta, kuten Google Authenticator, Authy tai Duo. Se luo suojauskoodin sisäänkirjautumista varten.';

  @override
  String get twoFaSmsDescription =>
      'Käytä puhelintasi todentamiseen. Lähetämme sinulle suojauskoodin SMS-viestinä, kun kirjaudut sisään.';

  @override
  String get twoFaEmailDescription =>
      'Käytä todentamiseen sähköpostiosoitteeseesi lähetettyä suojauskoodia.';

  @override
  String get twoFaBackupCodeDescription =>
      'Näillä tulostettavilla kertakäyttöisillä pääsykoodeilla voit kirjautua sisään, kun puhelin ei ole käsillä, esimerkiksi matkoilla.';

  @override
  String get openInAuthenticatorApp => 'Avaa todennussovelluksessa';

  @override
  String get noAuthenticatorAppFound =>
      'Todennussovellusta ei löytynyt. Kopioi avain sen sijaan sovellukseesi.';

  @override
  String twoFaProviderEnabled(String provider) {
    return '$provider on käytössä';
  }

  @override
  String twoFaRequiredByAdmin(String email) {
    return 'Järjestelmänvalvojasi edellyttää kaksivaiheista todennusta tilille $email.';
  }

  @override
  String get recommended => 'Suositeltu';

  @override
  String get addBackupCodesHint =>
      'Lisää myös varakoodit, jotta voit kirjautua sisään, vaikka kadottaisit puhelimesi.';

  @override
  String get totpSecretKey => 'Salainen avain';

  @override
  String get backupCodesDescription =>
      'Tulosta koodit, jotta ne ovat käsillä, kun tarvitset niitä tilillesi kirjautumiseen. Voit käyttää kutakin varakoodia kerran.';

  @override
  String get backupCodesWarning =>
      'Kun poistut tältä sivulta, näitä koodeja ei voi näyttää uudelleen. Tallenna ne turvallisesti alla olevien vaihtoehtojen avulla.';

  @override
  String get downloadTxt => 'Lataa (txt)';

  @override
  String get navigateToDashboardUnavailable =>
      'Tätä kojelautaa ei ole olemassa tai sinulla ei ole siihen käyttöoikeutta';
}
