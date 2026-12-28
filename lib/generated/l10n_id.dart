// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class SId extends S {
  SId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'ThingsBoard';

  @override
  String get home => 'Beranda';

  @override
  String devices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Perangkat',
      one: 'Perangkat',
    );
    return '$_temp0';
  }

  @override
  String get more => 'Lainnya';

  @override
  String get customers => 'Pelanggan';

  @override
  String get assets => 'Aset';

  @override
  String get tenants => 'Penyewa';

  @override
  String get auditLogs => 'Log audit';

  @override
  String get noCustomersFound => 'Pelanggan tidak ditemukan';

  @override
  String get noAssetsFound => 'Aset tidak ditemukan';

  @override
  String get noTenantsFound => 'Penyewa tidak ditemukan';

  @override
  String get noDevicesFound => 'Perangkat tidak ditemukan';

  @override
  String get noAuditLogsFound => 'Log audit tidak ditemukan';

  @override
  String get logout => 'Keluar';

  @override
  String get login => 'Masuk';

  @override
  String get loginToYourAccount => 'Masuk ke akun Anda';

  @override
  String get email => 'Email';

  @override
  String get emailInvalidText => 'Format email tidak valid.';

  @override
  String get username => 'nama pengguna';

  @override
  String get password => 'Kata sandi';

  @override
  String get passwordForgotText => 'Lupa kata sandi?';

  @override
  String get passwordReset => 'Atur ulang kata sandi';

  @override
  String get passwordResetText =>
      'Masukkan email yang terkait dengan akun Anda dan kami akan mengirimkan email berisi tautan untuk mengatur ulang kata sandi';

  @override
  String get requestPasswordReset => 'Minta pengaturan ulang kata sandi';

  @override
  String get emailVersificationSuccessfullySentNotification =>
      'Tautan verifikasi email berhasil dikirim!';

  @override
  String get or => 'ATAU';

  @override
  String get no => 'Tidak';

  @override
  String get yes => 'Ya';

  @override
  String get title => 'Judul';

  @override
  String get country => 'Negara';

  @override
  String get city => 'Kota';

  @override
  String get stateOrProvince => 'Negara bagian / Provinsi';

  @override
  String get postalCode => 'Kode pos';

  @override
  String get address => 'Alamat';

  @override
  String get address2 => 'Alamat 2';

  @override
  String get phone => 'Telepon';

  @override
  String get alarmClearTitle => 'Selesaikan alarm';

  @override
  String get alarmClearText => 'Apakah Anda yakin ingin menyelesaikan alarm?';

  @override
  String get alarmAcknowledgeTitle => 'Konfirmasi alarm';

  @override
  String get alarmAcknowledgeText =>
      'Apakah Anda yakin ingin mengonfirmasi alarm?';

  @override
  String get assetName => 'Nama aset';

  @override
  String get type => 'Jenis';

  @override
  String get label => 'Label';

  @override
  String get auditLogDetails => 'Detail log audit';

  @override
  String get customerDetails => 'Detail pelanggan';

  @override
  String get assetDetails => 'Detail aset';

  @override
  String get tenantDetails => 'Detail penyewa';

  @override
  String get entityType => 'Jenis entitas';

  @override
  String get actionData => 'Data tindakan';

  @override
  String get failureDetails => 'Detail kegagalan';

  @override
  String get allDevices => 'Semua perangkat';

  @override
  String get active => 'Aktif';

  @override
  String get inactive => 'Tidak aktif';

  @override
  String get deviceActive => 'Aktif';

  @override
  String get deviceInactive => 'Tidak aktif';

  @override
  String get activeDevices => 'Aktif';

  @override
  String get inactiveDevices => 'Tidak aktif';

  @override
  String get alarmStatusActiveAcknowledged => 'Aktif dikonfirmasi';

  @override
  String get alarmStatusActiveUnacknowledged => 'Aktif belum dikonfirmasi';

  @override
  String get alarmStatusClearedAcknowledged => 'Diselesaikan dikonfirmasi';

  @override
  String get alarmStatusClearedUnacknowledged =>
      'Diselesaikan belum dikonfirmasi';

  @override
  String get alarmStatusFilterActive => 'Aktif';

  @override
  String get systemAdministrator => 'Administrator sistem';

  @override
  String get tenantAdministrator => 'Administrator penyewa';

  @override
  String get customer => 'Pelanggan';

  @override
  String get changePassword => 'Ubah kata sandi';

  @override
  String get currentPasswordRequireText => 'Kata sandi saat ini wajib diisi.';

  @override
  String get currentPassword => 'Kata sandi saat ini';

  @override
  String get newPasswordRequireText => 'Kata sandi baru wajib diisi.';

  @override
  String get newPassword => 'Kata sandi baru';

  @override
  String get newPassword2RequireText =>
      'Konfirmasi kata sandi baru wajib diisi.';

  @override
  String get newPassword2 => 'Konfirmasi kata sandi baru';

  @override
  String get passwordErrorNotification =>
      'Kata sandi yang dimasukkan harus sama!';

  @override
  String get profileSuccessNotification => 'Profil berhasil diperbarui';

  @override
  String get passwordSuccessNotification => 'Kata sandi berhasil diubah';

  @override
  String get notImplemented => 'Belum diimplementasikan!';

  @override
  String get listIsEmptyText => 'Daftar saat ini kosong.';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get verifyYourIdentity => 'Verifikasi identitas Anda';

  @override
  String get continueText => 'Lanjutkan';

  @override
  String get resendCode => 'Kirim ulang kode';

  @override
  String resendCodeWait(num time) {
    String _temp0 = intl.Intl.pluralLogic(
      time,
      locale: localeName,
      other: '$time detik',
    );
    return 'Kirim ulang kode dalam $_temp0';
  }

  @override
  String get totpAuthDescription =>
      'Silakan masukkan kode keamanan dari aplikasi autentikator Anda.';

  @override
  String smsAuthDescription(Object contact) {
    return 'Kode keamanan telah dikirim ke ponsel Anda di $contact.';
  }

  @override
  String emailAuthDescription(Object contact) {
    return 'Kode keamanan telah dikirim ke alamat email Anda di $contact.';
  }

  @override
  String get backupCodeAuthDescription =>
      'Silakan masukkan salah satu kode cadangan Anda.';

  @override
  String get toptAuthPlaceholder => 'Kode';

  @override
  String get smsAuthPlaceholder => 'Kode SMS';

  @override
  String get emailAuthPlaceholder => 'Kode email';

  @override
  String get backupCodeAuthPlaceholder => 'Kode cadangan';

  @override
  String get verificationCodeIncorrect => 'Kode verifikasi salah';

  @override
  String get verificationCodeManyRequest =>
      'Terlalu banyak permintaan pemeriksaan kode verifikasi';

  @override
  String get tryAnotherWay => 'Coba cara lain';

  @override
  String get selectWayToVerify => 'Pilih cara verifikasi';

  @override
  String get mfaProviderTopt => 'Aplikasi autentikator';

  @override
  String get mfaProviderSms => 'SMS';

  @override
  String get mfaProviderEmail => 'Email';

  @override
  String get mfaProviderBackupCode => 'Kode cadangan';

  @override
  String get newUserText => 'Pengguna baru?';

  @override
  String get createAccount => 'Buat akun';

  @override
  String get emailVerification => 'Verifikasi email';

  @override
  String get emailVerificationSentText =>
      'Email berisi detail verifikasi telah dikirim ke alamat email yang ditentukan ';

  @override
  String get emailVerificationInstructionsText =>
      'Silakan ikuti petunjuk dalam email untuk menyelesaikan prosedur pendaftaran Anda. Catatan: jika Anda belum menerima email setelah beberapa saat, silakan periksa folder \'spam\' Anda atau coba kirim ulang email dengan mengeklik tombol \'Kirim ulang\'.';

  @override
  String get resend => 'Kirim ulang';

  @override
  String get activatingAccount => 'Mengaktifkan akun...';

  @override
  String get accountActivated => 'Akun berhasil diaktifkan!';

  @override
  String get emailVerified => 'Email diverifikasi';

  @override
  String get activatingAccountText =>
      'Akun Anda sedang diaktifkan.\nSilakan tunggu...';

  @override
  String accountActivatedText(Object appTitle) {
    return 'Selamat!\nAkun $appTitle Anda telah diaktifkan.\nSekarang Anda dapat masuk ke ruang $appTitle Anda.';
  }

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String get cancel => 'Batalkan';

  @override
  String get accept => 'Terima';

  @override
  String get termsOfUse => 'Ketentuan Penggunaan';

  @override
  String get firstName => 'Nama depan';

  @override
  String get lastName => 'Nama belakang';

  @override
  String get imNotARobot => 'Saya bukan robot';

  @override
  String get signUp => 'Daftar';

  @override
  String get alreadyHaveAnAccount => 'Sudah punya akun?';

  @override
  String get signIn => 'Masuk';

  @override
  String get inactiveUserAlreadyExists => 'Pengguna nonaktif sudah ada';

  @override
  String get inactiveUserAlreadyExistsMessage =>
      'Sudah ada pengguna terdaftar dengan alamat email yang belum diverifikasi.\nKlik tombol \'Kirim ulang\' jika Anda ingin mengirim ulang email verifikasi.';

  @override
  String get assignee => 'Penerima tugas';

  @override
  String get alarmTypes => 'Jenis alarm';

  @override
  String get details => 'Detail';

  @override
  String get status => 'Status';

  @override
  String get severity => 'Tingkat keparahan';

  @override
  String get originator => 'Asal';

  @override
  String get startTime => 'Waktu mulai';

  @override
  String get duration => 'Durasi';

  @override
  String durationDays(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value hari',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value jam',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value menit',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value detik',
    );
    return '$_temp0';
  }

  @override
  String get viewDashboard => 'Lihat dasbor';

  @override
  String get activity => 'Aktivitas';

  @override
  String get addCommentMessage => 'Tambahkan komentar...';

  @override
  String get clear => 'Selesaikan';

  @override
  String get acknowledge => 'Konfirmasi';

  @override
  String get edit => 'Edit';

  @override
  String get editProfile => 'Edit profil';

  @override
  String get delete => 'Hapus';

  @override
  String get edited => 'Diedit';

  @override
  String get deleteComment => 'Hapus komentar';

  @override
  String get areYouSure => 'Apakah Anda yakin?';

  @override
  String get noResultsFound => 'Hasil tidak ditemukan';

  @override
  String get tryRefiningYourQuery => 'Coba persempit kueri Anda';

  @override
  String get failedToLoadTheList => 'Gagal memuat daftar';

  @override
  String get tryRefreshing => 'Coba muat ulang';

  @override
  String get refresh => 'Muat ulang';

  @override
  String get users => 'Pengguna';

  @override
  String get unassigned => 'Belum ditetapkan';

  @override
  String get failedToLoadAlarmDetails => 'Gagal memuat detail alarm';

  @override
  String get somethingWentWrong => 'Terjadi kesalahan';

  @override
  String get chooseRegion => 'Pilih wilayah';

  @override
  String get regions => 'Wilayah';

  @override
  String get selectRegion => 'Pilih wilayah';

  @override
  String get northAmerica => 'Amerika Utara';

  @override
  String get europe => 'Eropa';

  @override
  String get northAmericaRegionShort => 'Virginia Utara';

  @override
  String get europeRegionShort => 'Frankfurt';

  @override
  String get deviceList => 'Daftar perangkat';

  @override
  String dashboards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dasbor',
      one: 'Dasbor',
    );
    return '$_temp0';
  }

  @override
  String get updateRequired => 'Pembaruan diperlukan';

  @override
  String updateTo(Object version) {
    return 'Perbarui ke $version';
  }

  @override
  String get next => 'Berikutnya';

  @override
  String get confirmation => 'Konfirmasi';

  @override
  String get wifiPassword => 'Kata sandi Wi-Fi';

  @override
  String wifiHelpMessage(Object deviceName) {
    return 'Untuk melanjutkan penyiapan perangkat Anda $deviceName, silakan berikan kredensial jaringan Anda.';
  }

  @override
  String wifiPasswordMessage(Object network) {
    return 'Masukkan kata sandi untuk $network';
  }

  @override
  String permissionsNotEnoughMessage(Object permissions) {
    return 'Izin Anda untuk \"$permissions\" tidak cukup untuk melanjutkan. Silakan berikan izin yang diperlukan dan ketuk \"Coba lagi\".';
  }

  @override
  String get sendingWifiCredentials => 'Mengirim kredensial Wi-Fi';

  @override
  String get confirmingWifiConnection => 'Mengonfirmasi koneksi Wi-Fi';

  @override
  String get provisionedSuccessfully => 'Perangkat berhasil disediakan';

  @override
  String get returnToDashboard => 'Kembali ke dasbor';

  @override
  String cannotEstablishSession(Object deviceName) {
    return 'Tidak dapat membuat sesi dengan perangkat $deviceName. Silakan coba lagi';
  }

  @override
  String get claimingDevice => 'Mengklaim perangkat';

  @override
  String get claimingMessageSuccess => 'Perangkat berhasil\ndiklaim';

  @override
  String openAppSettingsToGrantPermissionMessage(Object permissions) {
    return 'Izin Anda untuk \"$permissions\" tidak cukup untuk melanjutkan. Silakan buka pengaturan aplikasi, berikan izin, lalu ketuk \"Coba lagi\".';
  }

  @override
  String get scanACode => 'Pindai kode';

  @override
  String get allowAccess => 'Izinkan akses';

  @override
  String get toggleCamera => 'Ganti kamera';

  @override
  String get toggleFlash => 'Nyalakan/matikan flash';

  @override
  String get unableToUseCamera => 'Tidak dapat menggunakan kamera';

  @override
  String get openSettingsAndGrantAccessToCameraToContinue =>
      'Buka pengaturan dan berikan akses ke kamera untuk melanjutkan';

  @override
  String get notFound => 'Tidak ditemukan';

  @override
  String routeNotDefined(Object name) {
    return 'Rute tidak ditentukan: $name';
  }

  @override
  String get loginWith => 'MASUK DENGAN';

  @override
  String get scanQrCode => 'Pindai kode QR';

  @override
  String get searchResults => 'Hasil pencarian';

  @override
  String get viewAll => 'Lihat semua';

  @override
  String get requestedEntityDoesNotExists => 'Entitas yang diminta tidak ada.';

  @override
  String get noAlarmsFound => 'Alarm tidak ditemukan';

  @override
  String get filters => 'Filter';

  @override
  String get alarmStatusList => 'Daftar status alarm';

  @override
  String get alarmSeverityList => 'Daftar tingkat keparahan alarm';

  @override
  String get cleared => 'Diselesaikan';

  @override
  String get acknowledged => 'Dikonfirmasi';

  @override
  String get unacknowledged => 'Belum dikonfirmasi';

  @override
  String get critical => 'Kritis';

  @override
  String get major => 'Tinggi';

  @override
  String get minor => 'Rendah';

  @override
  String get warning => 'Peringatan';

  @override
  String get indeterminate => 'Tak tentu';

  @override
  String searchUsers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cari pengguna',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'Atur ulang';

  @override
  String get update => 'Perbarui';

  @override
  String get alarmTypeList => 'Daftar jenis alarm';

  @override
  String get anyType => 'Jenis apa saja';

  @override
  String get plusAlarmType => '+ Jenis alarm';

  @override
  String get all => 'Semua';

  @override
  String get allNotifications => 'Semua';

  @override
  String get unread => 'Belum dibaca';

  @override
  String get close => 'Tutup';

  @override
  String get fatalError => 'Kesalahan fatal';

  @override
  String get unknownError => 'Kesalahan tidak diketahui.';

  @override
  String get sessionExpired => 'Sesi telah kedaluwarsa';

  @override
  String get fatalApplicationErrorOccurred =>
      'Terjadi kesalahan fatal pada aplikasi:';

  @override
  String get connectionError => 'Kesalahan koneksi';

  @override
  String get failedToConnectToServer => 'Gagal terhubung ke server';

  @override
  String get retry => 'Coba lagi';

  @override
  String get mobileDashboardShouldBeConfiguredInDeviceProfile =>
      'Dasbor seluler harus dikonfigurasi di profil perangkat!';

  @override
  String get openWifiSettings => 'Buka pengaturan Wi-Fi';

  @override
  String get connectToTheWifiYouUsuallyUse =>
      'Hubungkan ke Wi-Fi yang biasa Anda gunakan';

  @override
  String get returnToTheAppAndTapReadyButton =>
      'Kembali ke aplikasi dan ketuk tombol Siap';

  @override
  String get pleaseFollowTheNextStepsToReconnectnyourPhoneToYour =>
      'Silakan ikuti langkah berikut untuk menghubungkan kembali\nponsel Anda ke Wi-Fi yang biasa Anda gunakan';

  @override
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator =>
      'Notifikasi push belum dikonfigurasi.\nSilakan hubungi administrator sistem Anda.';

  @override
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase =>
      'Firebase belum dikonfigurasi.\n Silakan lihat dokumentasi resmi Firebase untuk\n panduan cara melakukannya.';

  @override
  String get markAllAsRead => 'Tandai semua sudah dibaca';

  @override
  String get profile => 'Profil';

  @override
  String cantLaunchUrlLink(String link) {
    return 'Tidak dapat membuka URL: $link';
  }

  @override
  String get noDashboardsFound => 'Dasbor tidak ditemukan';

  @override
  String get openAppSettings => 'Buka pengaturan aplikasi';

  @override
  String get connectingToDevice => 'Menghubungkan ke perangkat';

  @override
  String get connectToDevice => 'Hubungkan ke perangkat';

  @override
  String get selectWifiNetwork => 'Pilih jaringan Wi-Fi';

  @override
  String get deviceProvisioning => 'Penyediaan perangkat';

  @override
  String get permissions => 'Izin';

  @override
  String get unableConnectToDevice => 'Tidak dapat terhubung ke perangkat';

  @override
  String get deviceNotAbleToFindWifiNearby =>
      'Perangkat tidak dapat menemukan Wi-Fi di sekitar';

  @override
  String connectionToTheWifiNetworkFailednpleaseEnsureThatYour(Object name) {
    return 'Koneksi ke jaringan Wi-Fi $name gagal.\nSilakan pastikan ponsel Anda terhubung ke jaringan Wi-Fi perangkat dan akses Jaringan Lokal diaktifkan untuk aplikasi ini di pengaturan perangkat Anda.';
  }

  @override
  String unableConnectToWifiBecauseNetworksWasntFoundByDevice(Object name) {
    return 'Tidak dapat terhubung ke Wi-Fi karena jaringan tidak ditemukan oleh perangkat $name';
  }

  @override
  String get pleaseFollowTheNextStepsToConnectYourPhoneTo =>
      'Silakan ikuti langkah berikut untuk menghubungkan ponsel Anda ke perangkat';

  @override
  String connectToWifiSimilarToWifiname(Object wifiName) {
    return 'Hubungkan ke Wi-Fi yang mirip dengan $wifiName';
  }

  @override
  String get ready => 'Siap';

  @override
  String get exitDeviceProvisioning => 'Keluar dari penyediaan perangkat';

  @override
  String get noNotificationsFound => 'Notifikasi tidak ditemukan';

  @override
  String get markAsRead => 'Tandai sudah dibaca';

  @override
  String get url => 'URL';

  @override
  String get pleaseScanQrCodeOnYourDevice =>
      'Silakan pindai kode QR pada perangkat Anda';

  @override
  String get search => 'Cari';

  @override
  String get tenant => 'Penyewa';

  @override
  String get tenantProfile => 'Profil penyewa';

  @override
  String get user => 'Pengguna';

  @override
  String get asset => 'Aset';

  @override
  String get deviceProfile => 'Profil perangkat';

  @override
  String get assetProfile => 'Profil aset';

  @override
  String alarms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alarm',
      one: 'Alarm',
    );
    return '$_temp0';
  }

  @override
  String get ruleChain => 'Rantai aturan';

  @override
  String get ruleNode => 'Node aturan';

  @override
  String get edge => 'Edge';

  @override
  String get entityView => 'Tampilan entitas';

  @override
  String get widgetsBundle => 'Bundel widget';

  @override
  String get widgetType => 'Jenis widget';

  @override
  String get apiUsageState => 'Status penggunaan API';

  @override
  String get tbResource => 'Sumber daya';

  @override
  String get otaPackage => 'Paket OTA';

  @override
  String get rpc => 'RPC';

  @override
  String get queue => 'Antrean';

  @override
  String get notificationTarget => 'Penerima notifikasi';

  @override
  String get notificationTemplate => 'Templat notifikasi';

  @override
  String get notificationRequest => 'Permintaan notifikasi';

  @override
  String notifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifikasi',
      one: 'Notifikasi',
    );
    return '$_temp0';
  }

  @override
  String get notificationRule => 'Aturan notifikasi';

  @override
  String get entityGroup => 'Grup entitas';

  @override
  String get converter => 'Konverter';

  @override
  String get integration => 'Integrasi';

  @override
  String get schedulerEvent => 'Acara penjadwal';

  @override
  String get blobEntity => 'Entitas blob';

  @override
  String get role => 'Peran';

  @override
  String get groupPermission => 'Izin grup';

  @override
  String get actionStatusSuccess => 'Berhasil';

  @override
  String get actionStatusFailure => 'Gagal';

  @override
  String get actionTypeAdded => 'Ditambahkan';

  @override
  String get actionTypeDeleted => 'Dihapus';

  @override
  String get actionTypeUpdated => 'Diperbarui';

  @override
  String get actionTypeAttributesUpdated => 'Atribut diperbarui';

  @override
  String get actionTypeAttributesDeleted => 'Atribut dihapus';

  @override
  String get actionTypeRpcCall => 'Panggilan RPC';

  @override
  String get actionTypeCredentialsUpdated => 'Kredensial diperbarui';

  @override
  String get actionTypeAssignedToCustomer => 'Ditetapkan ke pelanggan';

  @override
  String get actionTypeUnassignedFromCustomer => 'Dilepaskan dari pelanggan';

  @override
  String get actionTypeActivated => 'Diaktifkan';

  @override
  String get actionTypeSuspended => 'Ditangguhkan';

  @override
  String get actionTypeCredentialsRead => 'Kredensial dibaca';

  @override
  String get actionTypeAttributesRead => 'Atribut dibaca';

  @override
  String get actionTypeRelationAddOrUpdate => 'Relasi diperbarui';

  @override
  String get actionTypeRelationDeleted => 'Relasi dihapus';

  @override
  String get actionTypeRelationsDeleted => 'Semua relasi dihapus';

  @override
  String get actionTypeAlarmAck => 'Alarm dikonfirmasi';

  @override
  String get actionTypeAlarmClear => 'Alarm diselesaikan';

  @override
  String get actionTypeAlarmDelete => 'Alarm dihapus';

  @override
  String get actionTypeAlarmAssigned => 'Alarm ditetapkan';

  @override
  String get actionTypeAlarmUnassigned => 'Alarm dilepaskan';

  @override
  String get actionTypeLogin => 'Masuk';

  @override
  String get actionTypeLogout => 'Keluar';

  @override
  String get actionTypeLockout => 'Penguncian akun';

  @override
  String get actionTypeAssignedFromTenant => 'Ditetapkan dari penyewa';

  @override
  String get actionTypeAssignedToTenant => 'Ditetapkan ke penyewa';

  @override
  String get actionTypeProvisionSuccess => 'Perangkat disediakan';

  @override
  String get actionTypeProvisionFailure => 'Penyediaan perangkat gagal';

  @override
  String get actionTypeTimeseriesUpdated => 'Telemetri diperbarui';

  @override
  String get actionTypeTimeseriesDeleted => 'Telemetri dihapus';

  @override
  String get actionTypeAssignedToEdge => 'Ditetapkan ke Edge';

  @override
  String get actionTypeUnassignedFromEdge => 'Dilepaskan dari Edge';

  @override
  String get actionTypeAddedComment => 'Komentar ditambahkan';

  @override
  String get actionTypeUpdatedComment => 'Komentar diperbarui';

  @override
  String get actionTypeDeletedComment => 'Komentar dihapus';

  @override
  String get actionTypeSmsSent => 'SMS dikirim';

  @override
  String get actionTypeAddedToEntityGroup => 'Ditambahkan ke grup entitas';

  @override
  String get actionTypeRemovedFromEntityGroup =>
      'Dikeluarkan dari grup entitas';

  @override
  String get actionTypeRestApiRuleEngineCall =>
      'Panggilan REST API mesin aturan';

  @override
  String get actionTypeMadePublic => 'Dijadikan publik';

  @override
  String get actionTypeMadePrivate => 'Dijadikan privat';

  @override
  String get actionTypeChangeOwner => 'Pemilik diubah';

  @override
  String get youDontHavePermissionsToPerformThisOperation =>
      'Anda tidak memiliki izin untuk melakukan operasi ini!';

  @override
  String get itLooksLikeYourPermissionsArentSufficientToCompleteThis =>
      'Sepertinya izin Anda tidak cukup untuk menyelesaikan operasi ini';

  @override
  String fieldIsRequired(String field) {
    return '$field wajib diisi.';
  }

  @override
  String get no2faProvidersFound => 'Penyedia 2FA tidak ditemukan';

  @override
  String get pleaseContactYourSystemAdministrator =>
      'Silakan hubungi administrator sistem Anda';

  @override
  String errorOccured(Object e) {
    return 'Terjadi kesalahan: $e';
  }

  @override
  String get unsavedChanges => 'Perubahan belum disimpan';

  @override
  String get youHaveUnsavedChangesAreYouSureYouWantTo =>
      'Ada perubahan yang belum disimpan. Apakah Anda yakin ingin meninggalkan halaman ini?';

  @override
  String get deleteAccount => 'Hapus akun';

  @override
  String accountDeletionDialogBody(Object authority) {
    return 'Apakah Anda yakin? Anda akan menghapus akun $authority Anda.';
  }

  @override
  String get language => 'Bahasa';

  @override
  String get metricUnitSystem => 'Metrik';

  @override
  String get imperialUnitSystem => 'Imperial';

  @override
  String get hybridUnitSystem => 'Hibrida';

  @override
  String get autoUnitSystem => 'Otomatis';

  @override
  String get languageAuto => 'Otomatis';

  @override
  String get unitSystem => 'Sistem satuan';

  @override
  String get selectCountry => 'Pilih negara';

  @override
  String get hideHomeDashboardToolbar =>
      'Sembunyikan bilah alat dasbor beranda';

  @override
  String get phoneNumberHelperText =>
      'Nomor telepon dalam format E.164, contoh: +1201550123';

  @override
  String get homeDashboard => 'Dasbor beranda';

  @override
  String get security => 'Keamanan';

  @override
  String get twofactorAuthentication => 'Autentikasi dua faktor';

  @override
  String get verificationRequired => 'Verifikasi diperlukan';

  @override
  String get twofactorAuthenticationIsRequired =>
      'Autentikasi dua faktor wajib digunakan';

  @override
  String get setUpAVerificationMethodToContinueWithYourLogin =>
      'Siapkan metode verifikasi untuk melanjutkan proses masuk Anda';

  @override
  String get setUpAVerificationMethod => 'Siapkan metode verifikasi';

  @override
  String get totpSetupSuccessDescription =>
      'Saat Anda masuk berikutnya, Anda perlu memberikan kode autentikasi dua faktor';

  @override
  String get smsSetupSuccessDescription =>
      'Saat Anda masuk berikutnya, Anda akan diminta memasukkan kode keamanan yang akan dikirim ke nomor telepon';

  @override
  String get emailSetupSuccessDescription =>
      'Saat Anda masuk berikutnya, Anda akan diminta memasukkan kode keamanan yang akan dikirim ke alamat email Anda';

  @override
  String get backupCodeSetupSuccessDescription =>
      'Saat Anda masuk berikutnya, Anda dapat menggunakan kode cadangan untuk menyelesaikan autentikasi dua faktor';

  @override
  String get loginToApp => 'Masuk ke aplikasi';

  @override
  String get goBack => 'Kembali';

  @override
  String get done => 'Selesai';

  @override
  String get thisWillMakeYourAccountLessSecure =>
      'Ini akan membuat akun Anda kurang aman';

  @override
  String areYouSureYouWantToDeactivate(Object providerName) {
    return 'Apakah Anda yakin ingin menonaktifkan $providerName?';
  }

  @override
  String get yesDeactivate => 'Ya, nonaktifkan';

  @override
  String get enterAnEmailToUseAsYourAuthenticator =>
      'Masukkan email yang akan digunakan sebagai autentikator Anda.';

  @override
  String get enterAPhoneNumberToUseAsYourAuthenticator =>
      'Masukkan nomor telepon yang akan digunakan sebagai autentikator Anda';

  @override
  String get sendCode => 'Kirim kode';

  @override
  String get copy => 'Salin';

  @override
  String get copiedToClipboard => 'Disalin ke papan klip';

  @override
  String get enter6digitsKeyFromYourAppHere => 'Masukkan kode 6 digit di sini';

  @override
  String digitsCode(int count) {
    return 'Kode $count digit';
  }

  @override
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode =>
      'Salin kunci 32 karakter ke aplikasi autentikator Anda, atau pindai kode QR di bawah';

  @override
  String get applyChanges => 'Terapkan perubahan';

  @override
  String get discardChanges => 'Buang perubahan';

  @override
  String get yesDiscard => 'Ya, buang';

  @override
  String get thisActionCannotBeUndone => 'Tindakan ini tidak dapat diurungkan';

  @override
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou =>
      'Autentikasi dua faktor melindungi akun Anda dari akses tanpa izin. Anda cukup memasukkan kode keamanan saat masuk.';

  @override
  String get calculatedField => 'Bidang terhitung';

  @override
  String get apiKey => 'Kunci API';

  @override
  String get aiModel => 'Model AI';

  @override
  String get adminSettings => 'Pengaturan admin';

  @override
  String get job => 'Tugas';

  @override
  String get mobileAppBundle => 'Bundel aplikasi seluler';

  @override
  String get mobileApp => 'Aplikasi seluler';

  @override
  String get domain => 'Domain';

  @override
  String get oauth2Client => 'Klien OAuth 2.0';

  @override
  String get queueStats => 'Statistik antrean';

  @override
  String get phoneIsRequired => 'Telepon wajib diisi';

  @override
  String get phoneIsInvalid => 'Telepon tidak valid';

  @override
  String get postalCodeIsInvalid => 'Kode pos tidak valid';

  @override
  String get addVerificationMethod => 'Tambahkan metode verifikasi';

  @override
  String get imageSavedToGallery => 'Disimpan ke \'Galeri gambar\' di platform';

  @override
  String get failedToSaveImage => 'Gagal menyimpan gambar';

  @override
  String nSelected(int count) {
    return '$count dipilih';
  }

  @override
  String get selectAll => 'Pilih semua yang dimuat';

  @override
  String failedToPerformOperation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operasi gagal',
    );
    return '$_temp0';
  }

  @override
  String deleteSelectedNotifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hapus $count notifikasi?',
    );
    return '$_temp0';
  }

  @override
  String markSelectedNotificationsAsRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tandai $count notifikasi sebagai sudah dibaca?',
    );
    return '$_temp0';
  }

  @override
  String gettingDataFromHost(Object host) {
    return 'Mengambil data dari host Anda $host';
  }

  @override
  String loggingYouIntoHost(Object host) {
    return 'Sedang masuk ke host $host';
  }

  @override
  String switchingToNewHost(Object host) {
    return 'Mengalihkan Anda ke host baru $host';
  }

  @override
  String failedToObtainLoginTokenFromHost(Object host) {
    return 'Gagal mendapatkan token masuk dari $host. Silakan pindai kode QR baru.';
  }

  @override
  String failedToConnectToHost(Object host) {
    return 'Gagal terhubung ke $host';
  }

  @override
  String hostIsNotThingsBoard(Object host) {
    return '$host bukan server ThingsBoard';
  }

  @override
  String get qrCodeSessionIsNoLongerValid =>
      'Sesi kode QR tidak lagi valid. Silakan muat ulang kode QR dan pindai lagi.';

  @override
  String get openThisLinkTitle => 'Buka tautan ini?';

  @override
  String get linkOpensSignInPage =>
      'Tautan ini membuka halaman masuk server ini. Anda akan dikeluarkan dari server Anda saat ini.';

  @override
  String get linkOpensSignInPageOnly =>
      'Tautan ini membuka halaman masuk server ini.';

  @override
  String linkSignsInAs(Object email) {
    return 'Tautan ini membuat Anda masuk ke server ini sebagai $email.';
  }

  @override
  String get linkSignsIn => 'Tautan ini membuat Anda masuk ke server ini.';

  @override
  String get serverConnectionNotSecure =>
      'Server ini tidak menggunakan koneksi aman.';

  @override
  String get linkToOtherServerNotAllowed =>
      'Aplikasi ini hanya berfungsi dengan servernya sendiri dan tidak dapat membuka tautan ini.';

  @override
  String get liveTrackingActive => 'Pelacakan lokasi langsung';

  @override
  String get liveTrackingPaused => 'Pelacakan langsung dijeda';

  @override
  String get liveTrackingFixes => 'Titik lokasi';

  @override
  String get liveTrackingSaved => 'Disimpan';

  @override
  String get liveTrackingErrors => 'Kesalahan';

  @override
  String liveTrackingCount(String label, int value) {
    return '$label: $value';
  }

  @override
  String get liveTrackingStop => 'Hentikan';

  @override
  String get liveTrackingPause => 'Jeda';

  @override
  String get liveTrackingResume => 'Lanjutkan';

  @override
  String get liveTrackingHide => 'Sembunyikan';

  @override
  String get liveTrackingSessionTitle => 'Pelacakan lokasi langsung';

  @override
  String get liveTrackingTarget => 'Simpan lokasi ke entitas';

  @override
  String get liveTrackingDashboard => 'Dasbor';

  @override
  String get liveTrackingStatus => 'Status';

  @override
  String get liveTrackingStarted => 'Waktu mulai';

  @override
  String get liveTrackingLastFix => 'Titik lokasi terakhir';

  @override
  String get liveTrackingLastError => 'Kesalahan terakhir';

  @override
  String get liveTrackingErrorTargetNotFound =>
      'Tidak dapat menyimpan ke entitas ini — entitas tersebut sudah tidak ada. Pelacakan berlanjut; perbarui target di tindakan dasbor.';

  @override
  String get liveTrackingErrorNoConnection =>
      'Tidak ada koneksi ke server. Titik lokasi ini tidak disimpan — penyimpanan dilanjutkan saat Anda kembali online.';

  @override
  String get liveTrackingErrorUnauthorized =>
      'Sesi Anda telah berakhir. Masuk lagi untuk terus menyimpan lokasi.';

  @override
  String get liveTrackingErrorSavePermissionDenied =>
      'Tidak dapat menyimpan ke entitas ini — Anda tidak memiliki izin. Pelacakan berlanjut; minta administrator Anda untuk memberikan akses.';

  @override
  String get liveTrackingErrorSaveFailed =>
      'Tidak dapat menyimpan titik lokasi ini ke server. Penyimpanan akan dicoba lagi dengan titik lokasi berikutnya.';

  @override
  String get liveTrackingErrorServicesDisabled =>
      'Layanan lokasi dinonaktifkan di perangkat ini.';

  @override
  String get liveTrackingErrorPermissionDenied => 'Izin lokasi ditolak.';

  @override
  String get liveTrackingErrorPermissionDeniedForever =>
      'Izin lokasi ditolak secara permanen. Aktifkan di pengaturan aplikasi.';

  @override
  String get liveTrackingErrorLocation => 'Tidak dapat menentukan lokasi.';

  @override
  String get liveTrackingMenuTitle => 'Pelacakan lokasi langsung';

  @override
  String get liveTrackingNoRecord =>
      'Tidak ada pelacakan aktif dan tidak ada sesi terbaru.';

  @override
  String get liveTrackingLastSession => 'Sesi terakhir';

  @override
  String get liveTrackingStartAgain => 'Mulai lagi';

  @override
  String get liveTrackingEnded => 'Waktu berakhir';

  @override
  String get liveTrackingEndReason => 'Alasan berakhir';

  @override
  String get liveTrackingEndReasonManual => 'Dihentikan secara manual';

  @override
  String get liveTrackingEndReasonMaxDuration => 'Mencapai durasi maks';

  @override
  String get liveTrackingEndReasonInterrupted => 'Terputus';

  @override
  String get serverUpdateRequired => 'Pembaruan server diperlukan';

  @override
  String get backToLogin => 'Kembali ke halaman masuk';

  @override
  String serverRequiresVersion(String minVersion) {
    return 'Aplikasi ini berfungsi dengan ThingsBoard $minVersion atau yang lebih baru.';
  }

  @override
  String get serverLabel => 'Server';

  @override
  String get versionLabel => 'Versi';

  @override
  String get askAdminToUpdateServer =>
      'Minta administrator server Anda untuk memperbarui server.';

  @override
  String get deviceClaimFailed =>
      'Perangkat tidak dapat diklaim. Silakan coba lagi.';

  @override
  String get deviceToClaimNotFound =>
      'Perangkat tidak ditemukan. Silakan hubungi penyedia perangkat.';

  @override
  String get enableAuthenticatorApp => 'Aktifkan aplikasi autentikator';

  @override
  String get enableSmsAuthenticator => 'Aktifkan autentikator SMS';

  @override
  String get enableEmailAuthenticator => 'Aktifkan autentikator email';

  @override
  String get getBackupCode => 'Dapatkan kode cadangan';

  @override
  String get twoFaTotpDescription =>
      'Gunakan aplikasi seperti Google Authenticator, Authy, atau Duo di ponsel Anda untuk melakukan autentikasi. Aplikasi ini akan membuat kode keamanan untuk masuk.';

  @override
  String get twoFaSmsDescription =>
      'Gunakan ponsel Anda untuk melakukan autentikasi. Kami akan mengirimkan kode keamanan melalui pesan SMS saat Anda masuk.';

  @override
  String get twoFaEmailDescription =>
      'Gunakan kode keamanan yang dikirim ke alamat email Anda untuk melakukan autentikasi.';

  @override
  String get twoFaBackupCodeDescription =>
      'Kode sandi sekali pakai yang dapat dicetak ini memungkinkan Anda masuk saat jauh dari ponsel, misalnya saat Anda sedang bepergian.';

  @override
  String get openInAuthenticatorApp => 'Buka di aplikasi autentikator';

  @override
  String get noAuthenticatorAppFound =>
      'Aplikasi autentikator tidak ditemukan. Sebagai gantinya, salin kunci ke aplikasi Anda.';

  @override
  String twoFaProviderEnabled(String provider) {
    return '$provider diaktifkan';
  }

  @override
  String twoFaRequiredByAdmin(String email) {
    return 'Administrator Anda mewajibkan autentikasi dua faktor untuk $email.';
  }

  @override
  String get recommended => 'Direkomendasikan';

  @override
  String get addBackupCodesHint =>
      'Tambahkan juga kode cadangan agar Anda tetap dapat masuk jika ponsel Anda hilang.';

  @override
  String get totpSecretKey => 'Kunci rahasia';

  @override
  String get backupCodesDescription =>
      'Cetak kode-kode ini agar selalu tersedia saat Anda perlu menggunakannya untuk masuk ke akun Anda. Setiap kode cadangan hanya dapat digunakan satu kali.';

  @override
  String get backupCodesWarning =>
      'Setelah Anda meninggalkan halaman ini, kode ini tidak dapat ditampilkan lagi. Simpan dengan aman menggunakan opsi di bawah ini.';

  @override
  String get downloadTxt => 'Unduh (txt)';

  @override
  String get navigateToDashboardUnavailable =>
      'Dasbor ini tidak ada atau Anda tidak memiliki akses ke dasbor ini';
}
