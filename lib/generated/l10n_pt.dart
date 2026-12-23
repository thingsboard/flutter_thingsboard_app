// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class SPt extends S {
  SPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'ThingsBoard';

  @override
  String get home => 'Início';

  @override
  String devices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dispositivos',
      one: 'Dispositivo',
    );
    return '$_temp0';
  }

  @override
  String get more => 'Mais';

  @override
  String get customers => 'Clientes';

  @override
  String get assets => 'Ativos';

  @override
  String get tenants => 'Locatários';

  @override
  String get auditLogs => 'Logs de auditoria';

  @override
  String get noCustomersFound => 'Nenhum cliente encontrado';

  @override
  String get noAssetsFound => 'Nenhum ativo encontrado';

  @override
  String get noTenantsFound => 'Nenhum locatário encontrado';

  @override
  String get noDevicesFound => 'Nenhum dispositivo encontrado';

  @override
  String get noAuditLogsFound => 'Nenhum log de auditoria encontrado';

  @override
  String get logout => 'Sair';

  @override
  String get login => 'Entrar';

  @override
  String get loginToYourAccount => 'Entrar na sua conta';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalidText => 'Formato de e-mail inválido.';

  @override
  String get username => 'nome de usuário';

  @override
  String get password => 'Senha';

  @override
  String get passwordForgotText => 'Esqueceu a senha?';

  @override
  String get passwordReset => 'Redefinir senha';

  @override
  String get passwordResetText =>
      'Digite o e-mail associado à sua conta e enviaremos um e-mail com o link para redefinir a senha';

  @override
  String get requestPasswordReset => 'Solicitar redefinição de senha';

  @override
  String get emailVersificationSuccessfullySentNotification =>
      'Link de verificação de e-mail enviado com sucesso!';

  @override
  String get or => 'OU';

  @override
  String get no => 'Não';

  @override
  String get yes => 'Sim';

  @override
  String get title => 'Título';

  @override
  String get country => 'País';

  @override
  String get city => 'Cidade';

  @override
  String get stateOrProvince => 'Estado / Província';

  @override
  String get postalCode => 'CEP / Código postal';

  @override
  String get address => 'Endereço';

  @override
  String get address2 => 'Endereço 2';

  @override
  String get phone => 'Telefone';

  @override
  String get alarmClearTitle => 'Resolver alarme';

  @override
  String get alarmClearText => 'Tem certeza de que deseja resolver o alarme?';

  @override
  String get alarmAcknowledgeTitle => 'Reconhecer alarme';

  @override
  String get alarmAcknowledgeText =>
      'Tem certeza de que deseja reconhecer o alarme?';

  @override
  String get assetName => 'Nome do ativo';

  @override
  String get type => 'Tipo';

  @override
  String get label => 'Rótulo';

  @override
  String get auditLogDetails => 'Detalhes do log de auditoria';

  @override
  String get customerDetails => 'Detalhes do cliente';

  @override
  String get assetDetails => 'Detalhes do ativo';

  @override
  String get tenantDetails => 'Detalhes do locatário';

  @override
  String get entityType => 'Tipo de entidade';

  @override
  String get actionData => 'Dados da ação';

  @override
  String get failureDetails => 'Detalhes da falha';

  @override
  String get allDevices => 'Todos os dispositivos';

  @override
  String get active => 'Ativo';

  @override
  String get inactive => 'Inativo';

  @override
  String get deviceActive => 'Ativo';

  @override
  String get deviceInactive => 'Inativo';

  @override
  String get activeDevices => 'Ativo';

  @override
  String get inactiveDevices => 'Inativo';

  @override
  String get alarmStatusActiveAcknowledged => 'Ativo reconhecido';

  @override
  String get alarmStatusActiveUnacknowledged => 'Ativo não reconhecido';

  @override
  String get alarmStatusClearedAcknowledged => 'Resolvido reconhecido';

  @override
  String get alarmStatusClearedUnacknowledged => 'Resolvido não reconhecido';

  @override
  String get alarmStatusFilterActive => 'Ativo';

  @override
  String get systemAdministrator => 'Administrador do sistema';

  @override
  String get tenantAdministrator => 'Administrador do locatário';

  @override
  String get customer => 'Cliente';

  @override
  String get changePassword => 'Alterar senha';

  @override
  String get currentPasswordRequireText => 'A senha atual é obrigatória.';

  @override
  String get currentPassword => 'Senha atual';

  @override
  String get newPasswordRequireText => 'A nova senha é obrigatória.';

  @override
  String get newPassword => 'Nova senha';

  @override
  String get newPassword2RequireText =>
      'A confirmação da nova senha é obrigatória.';

  @override
  String get newPassword2 => 'Confirmar nova senha';

  @override
  String get passwordErrorNotification =>
      'As senhas inseridas devem ser iguais!';

  @override
  String get profileSuccessNotification => 'Perfil atualizado com sucesso';

  @override
  String get passwordSuccessNotification => 'Senha alterada com sucesso';

  @override
  String get notImplemented => 'Não implementado!';

  @override
  String get listIsEmptyText => 'A lista está vazia no momento.';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get verifyYourIdentity => 'Verificar sua identidade';

  @override
  String get continueText => 'Continuar';

  @override
  String get resendCode => 'Reenviar código';

  @override
  String resendCodeWait(num time) {
    String _temp0 = intl.Intl.pluralLogic(
      time,
      locale: localeName,
      other: '$time segundos',
      one: '1 segundo',
    );
    return 'Reenviar código em $_temp0';
  }

  @override
  String get totpAuthDescription =>
      'Insira o código de segurança do seu aplicativo autenticador.';

  @override
  String smsAuthDescription(Object contact) {
    return 'Um código de segurança foi enviado para o seu telefone em $contact.';
  }

  @override
  String emailAuthDescription(Object contact) {
    return 'Um código de segurança foi enviado para o seu endereço de e-mail em $contact.';
  }

  @override
  String get backupCodeAuthDescription =>
      'Insira um dos seus códigos de backup.';

  @override
  String get toptAuthPlaceholder => 'Código';

  @override
  String get smsAuthPlaceholder => 'Código SMS';

  @override
  String get emailAuthPlaceholder => 'Código de e-mail';

  @override
  String get backupCodeAuthPlaceholder => 'Código de backup';

  @override
  String get verificationCodeIncorrect => 'Código de verificação incorreto';

  @override
  String get verificationCodeManyRequest =>
      'Muitas solicitações para verificar o código de verificação';

  @override
  String get tryAnotherWay => 'Tentar outra forma';

  @override
  String get selectWayToVerify => 'Selecionar uma forma de verificação';

  @override
  String get mfaProviderTopt => 'Aplicativo autenticador';

  @override
  String get mfaProviderSms => 'SMS';

  @override
  String get mfaProviderEmail => 'E-mail';

  @override
  String get mfaProviderBackupCode => 'Código de backup';

  @override
  String get newUserText => 'Novo usuário?';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get emailVerification => 'Verificação de e-mail';

  @override
  String get emailVerificationSentText =>
      'Um e-mail com os detalhes de verificação foi enviado para o endereço de e-mail especificado ';

  @override
  String get emailVerificationInstructionsText =>
      'Siga as instruções fornecidas no e-mail para concluir o procedimento de cadastro. Observação: se você não visualizar o e-mail por um tempo, verifique sua pasta de \'spam\' ou tente reenviar o e-mail clicando no botão \'Reenviar\'.';

  @override
  String get resend => 'Reenviar';

  @override
  String get activatingAccount => 'Ativando conta...';

  @override
  String get accountActivated => 'Conta ativada com sucesso!';

  @override
  String get emailVerified => 'E-mail verificado';

  @override
  String get activatingAccountText =>
      'Sua conta está sendo ativada.\nAguarde...';

  @override
  String accountActivatedText(Object appTitle) {
    return 'Parabéns!\nSua conta $appTitle foi ativada.\nAgora você pode fazer login no seu espaço $appTitle.';
  }

  @override
  String get privacyPolicy => 'Política de Privacidade';

  @override
  String get cancel => 'Cancelar';

  @override
  String get accept => 'Aceitar';

  @override
  String get termsOfUse => 'Termos de Uso';

  @override
  String get firstName => 'Nome';

  @override
  String get lastName => 'Sobrenome';

  @override
  String get imNotARobot => 'Não sou um robô';

  @override
  String get signUp => 'Cadastrar';

  @override
  String get alreadyHaveAnAccount => 'Já tem uma conta?';

  @override
  String get signIn => 'Entrar';

  @override
  String get inactiveUserAlreadyExists => 'Usuário inativo já existe';

  @override
  String get inactiveUserAlreadyExistsMessage =>
      'Já existe um usuário cadastrado com endereço de e-mail não verificado.\nClique no botão \'Reenviar\' se desejar reenviar o e-mail de verificação.';

  @override
  String get assignee => 'Responsável';

  @override
  String get alarmTypes => 'Tipos de alarme';

  @override
  String get details => 'Detalhes';

  @override
  String get status => 'Status';

  @override
  String get severity => 'Severidade';

  @override
  String get originator => 'Originador';

  @override
  String get startTime => 'Hora de início';

  @override
  String get duration => 'Duração';

  @override
  String durationDays(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value dias',
      one: '$value dia',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value horas',
      one: '$value hora',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value minutos',
      one: '$value minuto',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value segundos',
      one: '$value segundo',
    );
    return '$_temp0';
  }

  @override
  String get viewDashboard => 'Visualizar dashboard';

  @override
  String get activity => 'Atividade';

  @override
  String get addCommentMessage => 'Adicionar um comentário...';

  @override
  String get clear => 'Resolver';

  @override
  String get acknowledge => 'Reconhecer';

  @override
  String get edit => 'Editar';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get delete => 'Excluir';

  @override
  String get edited => 'Editado';

  @override
  String get deleteComment => 'Excluir comentário';

  @override
  String get areYouSure => 'Tem certeza?';

  @override
  String get noResultsFound => 'Nenhum resultado encontrado';

  @override
  String get tryRefiningYourQuery => 'Tente refinar sua consulta';

  @override
  String get failedToLoadTheList => 'Falha ao carregar a lista';

  @override
  String get tryRefreshing => 'Tente atualizar';

  @override
  String get refresh => 'Atualizar';

  @override
  String get users => 'Usuários';

  @override
  String get unassigned => 'Não atribuído';

  @override
  String get failedToLoadAlarmDetails =>
      'Falha ao carregar os detalhes do alarme';

  @override
  String get somethingWentWrong => 'Algo deu errado';

  @override
  String get chooseRegion => 'Escolher região';

  @override
  String get regions => 'Regiões';

  @override
  String get selectRegion => 'Selecionar região';

  @override
  String get northAmerica => 'América do Norte';

  @override
  String get europe => 'Europa';

  @override
  String get northAmericaRegionShort => 'N. Virgínia';

  @override
  String get europeRegionShort => 'Frankfurt';

  @override
  String get deviceList => 'Lista de dispositivos';

  @override
  String dashboards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dashboards',
      one: 'Dashboard',
    );
    return '$_temp0';
  }

  @override
  String get updateRequired => 'Atualização necessária';

  @override
  String updateTo(Object version) {
    return 'Atualizar para $version';
  }

  @override
  String get next => 'Próximo';

  @override
  String get confirmation => 'Confirmação';

  @override
  String get wifiPassword => 'Senha Wi-Fi';

  @override
  String wifiHelpMessage(Object deviceName) {
    return 'Para continuar a configuração do seu dispositivo $deviceName, forneça as credenciais da sua rede.';
  }

  @override
  String wifiPasswordMessage(Object network) {
    return 'Digite a senha para $network';
  }

  @override
  String permissionsNotEnoughMessage(Object permissions) {
    return 'Você não tem permissões suficientes (\"$permissions\") para continuar. Conceda as permissões necessárias e toque em \"Tentar novamente\".';
  }

  @override
  String get sendingWifiCredentials => 'Enviando credenciais Wi-Fi';

  @override
  String get confirmingWifiConnection => 'Confirmando conexão Wi-Fi';

  @override
  String get provisionedSuccessfully =>
      'O dispositivo foi provisionado com sucesso';

  @override
  String get returnToDashboard => 'Voltar ao dashboard';

  @override
  String cannotEstablishSession(Object deviceName) {
    return 'Não foi possível estabelecer sessão com o dispositivo $deviceName. Tente novamente';
  }

  @override
  String get claimingDevice => 'Reivindicando dispositivo';

  @override
  String get claimingMessageSuccess => 'Dispositivo reivindicado\ncom sucesso';

  @override
  String openAppSettingsToGrantPermissionMessage(Object permissions) {
    return 'Você não tem permissões suficientes (\"$permissions\") para continuar. Abra as configurações do aplicativo, conceda as permissões e toque em \"Tentar novamente\".';
  }

  @override
  String get scanACode => 'Escanear um código';

  @override
  String get allowAccess => 'Permitir acesso';

  @override
  String get toggleCamera => 'Alternar câmera';

  @override
  String get toggleFlash => 'Alternar flash';

  @override
  String get unableToUseCamera => 'Não é possível usar a câmera';

  @override
  String get openSettingsAndGrantAccessToCameraToContinue =>
      'Abra as configurações e conceda acesso à câmera para continuar';

  @override
  String get notFound => 'Não encontrado';

  @override
  String routeNotDefined(Object name) {
    return 'Rota não definida: $name';
  }

  @override
  String get loginWith => 'ENTRAR COM';

  @override
  String get scanQrCode => 'Escanear QR code';

  @override
  String get searchResults => 'Resultados da pesquisa';

  @override
  String get viewAll => 'Ver todos';

  @override
  String get requestedEntityDoesNotExists =>
      'A entidade solicitada não existe.';

  @override
  String get noAlarmsFound => 'Nenhum alarme encontrado';

  @override
  String get filters => 'Filtros';

  @override
  String get alarmStatusList => 'Lista de status de alarme';

  @override
  String get alarmSeverityList => 'Lista de severidades de alarme';

  @override
  String get cleared => 'Resolvido';

  @override
  String get acknowledged => 'Reconhecido';

  @override
  String get unacknowledged => 'Não reconhecido';

  @override
  String get critical => 'Crítico';

  @override
  String get major => 'Maior';

  @override
  String get minor => 'Menor';

  @override
  String get warning => 'Aviso';

  @override
  String get indeterminate => 'Indeterminado';

  @override
  String searchUsers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pesquisar usuários',
      one: 'Pesquisar usuário',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'Redefinir';

  @override
  String get update => 'Atualizar';

  @override
  String get alarmTypeList => 'Lista de tipos de alarme';

  @override
  String get anyType => 'Qualquer tipo';

  @override
  String get plusAlarmType => '+ Tipo de alarme';

  @override
  String get all => 'Todos';

  @override
  String get allNotifications => 'Todas';

  @override
  String get unread => 'Não lidas';

  @override
  String get close => 'Fechar';

  @override
  String get fatalError => 'Erro fatal';

  @override
  String get unknownError => 'Erro desconhecido.';

  @override
  String get sessionExpired => 'Sessão expirada';

  @override
  String get fatalApplicationErrorOccurred =>
      'Ocorreu um erro fatal no aplicativo:';

  @override
  String get connectionError => 'Erro de conexão';

  @override
  String get failedToConnectToServer => 'Falha ao conectar ao servidor';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get mobileDashboardShouldBeConfiguredInDeviceProfile =>
      'O dashboard móvel deve ser configurado no perfil do dispositivo!';

  @override
  String get openWifiSettings => 'Abrir configurações de Wi-Fi';

  @override
  String get connectToTheWifiYouUsuallyUse =>
      'Conecte-se ao Wi-Fi que você normalmente usa';

  @override
  String get returnToTheAppAndTapReadyButton =>
      'Volte para o aplicativo e toque no botão Pronto';

  @override
  String get pleaseFollowTheNextStepsToReconnectnyourPhoneToYour =>
      'Siga os próximos passos para reconectar\nseu telefone ao seu Wi-Fi habitual';

  @override
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator =>
      'As notificações push não estão configuradas.\nEntre em contato com o administrador do sistema.';

  @override
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase =>
      'O Firebase não está configurado.\n Consulte a documentação oficial do Firebase para\n obter orientação sobre como fazê-lo.';

  @override
  String get markAllAsRead => 'Marcar todas como lidas';

  @override
  String get profile => 'Perfil';

  @override
  String cantLaunchUrlLink(String link) {
    return 'Não é possível abrir a URL: $link';
  }

  @override
  String get noDashboardsFound => 'Nenhum dashboard encontrado';

  @override
  String get openAppSettings => 'Abrir configurações do aplicativo';

  @override
  String get connectingToDevice => 'Conectando ao dispositivo';

  @override
  String get connectToDevice => 'Conectar ao dispositivo';

  @override
  String get selectWifiNetwork => 'Selecionar rede Wi-Fi';

  @override
  String get deviceProvisioning => 'Provisionamento de dispositivo';

  @override
  String get permissions => 'Permissões';

  @override
  String get unableConnectToDevice =>
      'Não foi possível conectar ao dispositivo';

  @override
  String get deviceNotAbleToFindWifiNearby =>
      'O dispositivo não consegue encontrar Wi-Fi nas proximidades';

  @override
  String connectionToTheWifiNetworkFailednpleaseEnsureThatYour(Object name) {
    return 'Falha na conexão com a rede Wi-Fi $name.\nVerifique se o seu telefone está conectado à rede Wi-Fi do dispositivo e se o acesso à Rede Local está habilitado para este aplicativo nas configurações do seu dispositivo.';
  }

  @override
  String unableConnectToWifiBecauseNetworksWasntFoundByDevice(Object name) {
    return 'Não foi possível conectar ao Wi-Fi porque as redes não foram encontradas pelo dispositivo $name';
  }

  @override
  String get pleaseFollowTheNextStepsToConnectYourPhoneTo =>
      'Siga os próximos passos para conectar seu telefone ao dispositivo';

  @override
  String connectToWifiSimilarToWifiname(Object wifiName) {
    return 'Conecte-se ao Wi-Fi semelhante a $wifiName';
  }

  @override
  String get ready => 'Pronto';

  @override
  String get exitDeviceProvisioning => 'Sair do provisionamento do dispositivo';

  @override
  String get noNotificationsFound => 'Nenhuma notificação encontrada';

  @override
  String get markAsRead => 'Marcar como lida';

  @override
  String get url => 'URL';

  @override
  String get pleaseScanQrCodeOnYourDevice =>
      'Escaneie o QR code no seu dispositivo';

  @override
  String get search => 'Pesquisar';

  @override
  String get tenant => 'Locatário';

  @override
  String get tenantProfile => 'Perfil do locatário';

  @override
  String get user => 'Usuário';

  @override
  String get asset => 'Ativo';

  @override
  String get deviceProfile => 'Perfil do dispositivo';

  @override
  String get assetProfile => 'Perfil do ativo';

  @override
  String alarms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alarmes',
      one: 'Alarme',
    );
    return '$_temp0';
  }

  @override
  String get ruleChain => 'Cadeia de regras';

  @override
  String get ruleNode => 'Nó de regra';

  @override
  String get edge => 'Edge';

  @override
  String get entityView => 'Visualização de entidade';

  @override
  String get widgetsBundle => 'Conjunto de widgets';

  @override
  String get widgetType => 'Tipo de widget';

  @override
  String get apiUsageState => 'Estado de uso da API';

  @override
  String get tbResource => 'Recurso';

  @override
  String get otaPackage => 'Pacote OTA';

  @override
  String get rpc => 'RPC';

  @override
  String get queue => 'Fila';

  @override
  String get notificationTarget => 'Destinatário de notificação';

  @override
  String get notificationTemplate => 'Modelo de notificação';

  @override
  String get notificationRequest => 'Solicitação de notificação';

  @override
  String notifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notificações',
      one: 'Notificação',
    );
    return '$_temp0';
  }

  @override
  String get notificationRule => 'Regra de notificação';

  @override
  String get entityGroup => 'Grupo de entidades';

  @override
  String get converter => 'Conversor';

  @override
  String get integration => 'Integração';

  @override
  String get schedulerEvent => 'Evento do agendador';

  @override
  String get blobEntity => 'Entidade Blob';

  @override
  String get role => 'Função';

  @override
  String get groupPermission => 'Permissão de grupo';

  @override
  String get actionStatusSuccess => 'Sucesso';

  @override
  String get actionStatusFailure => 'Falha';

  @override
  String get actionTypeAdded => 'Adicionado';

  @override
  String get actionTypeDeleted => 'Excluído';

  @override
  String get actionTypeUpdated => 'Atualizado';

  @override
  String get actionTypeAttributesUpdated => 'Atributos atualizados';

  @override
  String get actionTypeAttributesDeleted => 'Atributos excluídos';

  @override
  String get actionTypeRpcCall => 'Chamada RPC';

  @override
  String get actionTypeCredentialsUpdated => 'Credenciais atualizadas';

  @override
  String get actionTypeAssignedToCustomer => 'Atribuído ao cliente';

  @override
  String get actionTypeUnassignedFromCustomer =>
      'Atribuição ao cliente cancelada';

  @override
  String get actionTypeActivated => 'Ativado';

  @override
  String get actionTypeSuspended => 'Suspenso';

  @override
  String get actionTypeCredentialsRead => 'Credenciais lidas';

  @override
  String get actionTypeAttributesRead => 'Atributos lidos';

  @override
  String get actionTypeRelationAddOrUpdate => 'Relação atualizada';

  @override
  String get actionTypeRelationDeleted => 'Relação excluída';

  @override
  String get actionTypeRelationsDeleted => 'Todas as relações excluídas';

  @override
  String get actionTypeAlarmAck => 'Alarme reconhecido';

  @override
  String get actionTypeAlarmClear => 'Alarme resolvido';

  @override
  String get actionTypeAlarmDelete => 'Alarme excluído';

  @override
  String get actionTypeAlarmAssigned => 'Alarme atribuído';

  @override
  String get actionTypeAlarmUnassigned => 'Atribuição do alarme cancelada';

  @override
  String get actionTypeLogin => 'Login';

  @override
  String get actionTypeLogout => 'Logout';

  @override
  String get actionTypeLockout => 'Bloqueio';

  @override
  String get actionTypeAssignedFromTenant => 'Atribuído a partir do locatário';

  @override
  String get actionTypeAssignedToTenant => 'Atribuído ao locatário';

  @override
  String get actionTypeProvisionSuccess => 'Dispositivo provisionado';

  @override
  String get actionTypeProvisionFailure =>
      'Falha no provisionamento do dispositivo';

  @override
  String get actionTypeTimeseriesUpdated => 'Telemetria atualizada';

  @override
  String get actionTypeTimeseriesDeleted => 'Telemetria excluída';

  @override
  String get actionTypeAssignedToEdge => 'Atribuído ao Edge';

  @override
  String get actionTypeUnassignedFromEdge => 'Atribuição ao Edge cancelada';

  @override
  String get actionTypeAddedComment => 'Comentário adicionado';

  @override
  String get actionTypeUpdatedComment => 'Comentário atualizado';

  @override
  String get actionTypeDeletedComment => 'Comentário excluído';

  @override
  String get actionTypeSmsSent => 'SMS enviado';

  @override
  String get actionTypeAddedToEntityGroup => 'Adicionado ao grupo de entidades';

  @override
  String get actionTypeRemovedFromEntityGroup =>
      'Removido do grupo de entidades';

  @override
  String get actionTypeRestApiRuleEngineCall =>
      'Chamada REST API do motor de regras';

  @override
  String get actionTypeMadePublic => 'Tornado público';

  @override
  String get actionTypeMadePrivate => 'Tornado privado';

  @override
  String get actionTypeChangeOwner => 'Proprietário alterado';

  @override
  String get youDontHavePermissionsToPerformThisOperation =>
      'Você não tem permissões para executar esta operação!';

  @override
  String get itLooksLikeYourPermissionsArentSufficientToCompleteThis =>
      'Parece que suas permissões não são suficientes para concluir esta operação';

  @override
  String fieldIsRequired(String field) {
    return '$field é um campo obrigatório.';
  }

  @override
  String get no2faProvidersFound => 'Nenhum provedor 2FA encontrado';

  @override
  String get pleaseContactYourSystemAdministrator =>
      'Entre em contato com o administrador do sistema';

  @override
  String errorOccured(Object e) {
    return 'Ocorreu um erro: $e';
  }

  @override
  String get unsavedChanges => 'Alterações não salvas';

  @override
  String get youHaveUnsavedChangesAreYouSureYouWantTo =>
      'Há alterações não salvas. Tem certeza de que deseja sair desta página?';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String accountDeletionDialogBody(Object authority) {
    return 'Tem certeza? Você vai excluir sua conta de $authority.';
  }

  @override
  String get language => 'Idioma';

  @override
  String get metricUnitSystem => 'Métrico';

  @override
  String get imperialUnitSystem => 'Imperial';

  @override
  String get hybridUnitSystem => 'Híbrido';

  @override
  String get autoUnitSystem => 'Automático';

  @override
  String get languageAuto => 'Automático';

  @override
  String get unitSystem => 'Sistema de unidades';

  @override
  String get selectCountry => 'Selecionar país';

  @override
  String get hideHomeDashboardToolbar =>
      'Ocultar barra de ferramentas do dashboard inicial';

  @override
  String get phoneNumberHelperText =>
      'Número de telefone no formato E.164, ex.: +1201550123';

  @override
  String get homeDashboard => 'Dashboard inicial';

  @override
  String get security => 'Segurança';

  @override
  String get twofactorAuthentication => 'Autenticação de dois fatores';

  @override
  String get verificationRequired => 'Verificação obrigatória';

  @override
  String get twofactorAuthenticationIsRequired =>
      'A autenticação de dois fatores é obrigatória';

  @override
  String get setUpAVerificationMethodToContinueWithYourLogin =>
      'Configure um método de verificação para continuar com seu login';

  @override
  String get setUpAVerificationMethod => 'Configurar um método de verificação';

  @override
  String get totpSetupSuccessDescription =>
      'Na próxima vez que fizer login, será necessário fornecer um código de autenticação de dois fatores';

  @override
  String get smsSetupSuccessDescription =>
      'Na próxima vez que fizer login, será solicitado que insira o código de segurança que será enviado para o número de telefone';

  @override
  String get emailSetupSuccessDescription =>
      'Na próxima vez que fizer login, será solicitado que insira o código de segurança que será enviado para o seu endereço de e-mail';

  @override
  String get backupCodeSetupSuccessDescription =>
      'Na próxima vez que você fizer login, poderá usar códigos de backup para concluir a autenticação de dois fatores';

  @override
  String get loginToApp => 'Entrar no aplicativo';

  @override
  String get goBack => 'Voltar';

  @override
  String get done => 'Concluído';

  @override
  String get thisWillMakeYourAccountLessSecure =>
      'Isso tornará sua conta menos segura';

  @override
  String areYouSureYouWantToDeactivate(Object providerName) {
    return 'Tem certeza de que deseja desativar $providerName?';
  }

  @override
  String get yesDeactivate => 'Sim, desativar';

  @override
  String get enterAnEmailToUseAsYourAuthenticator =>
      'Insira um e-mail para usar como autenticador.';

  @override
  String get enterAPhoneNumberToUseAsYourAuthenticator =>
      'Insira um número de telefone para usar como autenticador';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get copy => 'Copiar';

  @override
  String get copiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get enter6digitsKeyFromYourAppHere =>
      'Insira o código de 6 dígitos aqui';

  @override
  String digitsCode(int count) {
    return 'Código de $count dígitos';
  }

  @override
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode =>
      'Copie a chave de 32 caracteres para seu aplicativo autenticador ou escaneie o QR code abaixo';

  @override
  String get applyChanges => 'Aplicar alterações';

  @override
  String get discardChanges => 'Descartar alterações';

  @override
  String get yesDiscard => 'Sim, descartar';

  @override
  String get thisActionCannotBeUndone => 'Esta ação não pode ser desfeita';

  @override
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou =>
      'A autenticação de dois fatores protege sua conta contra acesso não autorizado. Basta inserir um código de segurança ao fazer login.';

  @override
  String get calculatedField => 'Campo calculado';

  @override
  String get apiKey => 'Chave de API';

  @override
  String get aiModel => 'Modelo de IA';

  @override
  String get adminSettings => 'Configurações de administração';

  @override
  String get job => 'Tarefa';

  @override
  String get mobileAppBundle => 'Pacote do aplicativo móvel';

  @override
  String get mobileApp => 'Aplicativo móvel';

  @override
  String get domain => 'Domínio';

  @override
  String get oauth2Client => 'Cliente OAuth 2.0';

  @override
  String get queueStats => 'Estatísticas da fila';

  @override
  String get phoneIsRequired => 'O telefone é obrigatório';

  @override
  String get phoneIsInvalid => 'O telefone é inválido';

  @override
  String get postalCodeIsInvalid => 'O código postal é inválido';

  @override
  String get addVerificationMethod => 'Adicionar método de verificação';

  @override
  String get imageSavedToGallery =>
      'Salvo na \'Galeria de imagens\' da plataforma';

  @override
  String get failedToSaveImage => 'Falha ao salvar a imagem';

  @override
  String nSelected(int count) {
    return 'Selecionadas: $count';
  }

  @override
  String get selectAll => 'Selecionar todas';

  @override
  String failedToPerformOperation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operações falharam',
      one: '$count operação falhou',
    );
    return '$_temp0';
  }

  @override
  String deleteSelectedNotifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count notificações?',
      one: 'Excluir $count notificação?',
    );
    return '$_temp0';
  }

  @override
  String markSelectedNotificationsAsRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Marcar $count notificações como lidas?',
      one: 'Marcar $count notificação como lida?',
    );
    return '$_temp0';
  }

  @override
  String gettingDataFromHost(Object host) {
    return 'Obtendo dados do seu host $host';
  }

  @override
  String loggingYouIntoHost(Object host) {
    return 'Fazendo login no host $host';
  }

  @override
  String switchingToNewHost(Object host) {
    return 'Mudando para o novo host $host';
  }

  @override
  String failedToObtainLoginTokenFromHost(Object host) {
    return 'Falha ao obter um token de login de $host. Escaneie um novo QR code.';
  }

  @override
  String failedToConnectToHost(Object host) {
    return 'Falha ao conectar a $host';
  }

  @override
  String hostIsNotThingsBoard(Object host) {
    return '$host não é um servidor ThingsBoard';
  }

  @override
  String get qrCodeSessionIsNoLongerValid =>
      'A sessão do QR code não é mais válida. Atualize o QR code e escaneie novamente.';

  @override
  String get openThisLinkTitle => 'Abrir este link?';

  @override
  String get linkOpensSignInPage =>
      'Este link abre a página de login deste servidor. Você será desconectado do seu servidor atual.';

  @override
  String get linkOpensSignInPageOnly =>
      'Este link abre a página de login deste servidor.';

  @override
  String linkSignsInAs(Object email) {
    return 'Este link conecta você a este servidor como $email.';
  }

  @override
  String get linkSignsIn => 'Este link conecta você a este servidor.';

  @override
  String get serverConnectionNotSecure =>
      'Este servidor não usa uma conexão segura.';

  @override
  String get linkToOtherServerNotAllowed =>
      'Este aplicativo funciona somente com seu próprio servidor e não pode abrir este link.';

  @override
  String get liveTrackingActive => 'Rastreamento de localização ao vivo';

  @override
  String get liveTrackingPaused => 'Rastreamento ao vivo pausado';

  @override
  String get liveTrackingFixes => 'Posições';

  @override
  String get liveTrackingSaved => 'Salvas';

  @override
  String get liveTrackingErrors => 'Erros';

  @override
  String liveTrackingCount(String label, int value) {
    return '$label: $value';
  }

  @override
  String get liveTrackingStop => 'Parar';

  @override
  String get liveTrackingPause => 'Pausar';

  @override
  String get liveTrackingResume => 'Retomar';

  @override
  String get liveTrackingHide => 'Ocultar';

  @override
  String get liveTrackingSessionTitle => 'Rastreamento de localização ao vivo';

  @override
  String get liveTrackingTarget => 'Salvar localização na entidade';

  @override
  String get liveTrackingDashboard => 'Dashboard';

  @override
  String get liveTrackingStatus => 'Status';

  @override
  String get liveTrackingStarted => 'Hora de início';

  @override
  String get liveTrackingLastFix => 'Última posição';

  @override
  String get liveTrackingLastError => 'Último erro';

  @override
  String get liveTrackingErrorTargetNotFound =>
      'Não é possível salvar nesta entidade — ela não existe mais. O rastreamento continua; atualize o destino na ação do dashboard.';

  @override
  String get liveTrackingErrorNoConnection =>
      'Sem conexão com o servidor. Estas posições não foram salvas — o salvamento será retomado quando você estiver on-line novamente.';

  @override
  String get liveTrackingErrorUnauthorized =>
      'Sua sessão terminou. Entre novamente para continuar salvando a localização.';

  @override
  String get liveTrackingErrorSavePermissionDenied =>
      'Não é possível salvar nesta entidade — você não tem permissão. O rastreamento continua; peça ao seu administrador para conceder acesso.';

  @override
  String get liveTrackingErrorSaveFailed =>
      'Não foi possível salvar esta posição no servidor. O salvamento será tentado novamente com a próxima posição.';

  @override
  String get liveTrackingErrorServicesDisabled =>
      'Os serviços de localização estão desativados neste dispositivo.';

  @override
  String get liveTrackingErrorPermissionDenied =>
      'A permissão de localização foi negada.';

  @override
  String get liveTrackingErrorPermissionDeniedForever =>
      'A permissão de localização foi negada permanentemente. Ative-a nas configurações do aplicativo.';

  @override
  String get liveTrackingErrorLocation =>
      'Não foi possível obter a localização.';

  @override
  String get liveTrackingMenuTitle => 'Rastreamento de localização ao vivo';

  @override
  String get liveTrackingNoRecord =>
      'Nenhum rastreamento ativo e nenhuma sessão recente.';

  @override
  String get liveTrackingLastSession => 'Última sessão';

  @override
  String get liveTrackingStartAgain => 'Iniciar novamente';

  @override
  String get liveTrackingEnded => 'Hora de término';

  @override
  String get liveTrackingEndReason => 'Motivo do encerramento';

  @override
  String get liveTrackingEndReasonManual => 'Interrompido manualmente';

  @override
  String get liveTrackingEndReasonMaxDuration => 'Duração máxima atingida';

  @override
  String get liveTrackingEndReasonInterrupted => 'Interrompido';

  @override
  String get serverUpdateRequired => 'Atualização do servidor necessária';

  @override
  String get backToLogin => 'Voltar ao login';

  @override
  String serverRequiresVersion(String minVersion) {
    return 'Este aplicativo funciona com o ThingsBoard $minVersion ou posterior.';
  }

  @override
  String get serverLabel => 'Servidor';

  @override
  String get versionLabel => 'Versão';

  @override
  String get askAdminToUpdateServer =>
      'Peça ao administrador do servidor para atualizá-lo.';

  @override
  String get deviceClaimFailed =>
      'Não foi possível reivindicar o dispositivo. Tente novamente.';

  @override
  String get deviceToClaimNotFound =>
      'Dispositivo não encontrado. Entre em contato com o fornecedor do dispositivo.';

  @override
  String get enableAuthenticatorApp => 'Ativar aplicativo autenticador';

  @override
  String get enableSmsAuthenticator => 'Ativar autenticador por SMS';

  @override
  String get enableEmailAuthenticator => 'Ativar autenticador por e-mail';

  @override
  String get getBackupCode => 'Obter código de backup';

  @override
  String get twoFaTotpDescription =>
      'Use aplicativos como Google Authenticator, Authy ou Duo no seu telefone para autenticar. Será gerado um código de segurança para login.';

  @override
  String get twoFaSmsDescription =>
      'Use seu telefone para autenticar. Enviaremos um código de segurança via SMS quando você fizer login.';

  @override
  String get twoFaEmailDescription =>
      'Use um código de segurança enviado para seu endereço de e-mail para autenticar.';

  @override
  String get twoFaBackupCodeDescription =>
      'Esses códigos de acesso único imprimíveis permitem que você faça login quando estiver longe do seu telefone, como quando está viajando.';

  @override
  String get openInAuthenticatorApp => 'Abrir no aplicativo autenticador';

  @override
  String get noAuthenticatorAppFound =>
      'Nenhum aplicativo autenticador encontrado. Em vez disso, copie a chave para o seu aplicativo.';

  @override
  String twoFaProviderEnabled(String provider) {
    return '$provider está ativado';
  }

  @override
  String twoFaRequiredByAdmin(String email) {
    return 'Seu administrador exige autenticação de dois fatores para $email.';
  }

  @override
  String get recommended => 'Recomendado';

  @override
  String get addBackupCodesHint =>
      'Adicione também códigos de backup, para que você ainda consiga entrar se perder o telefone.';

  @override
  String get totpSecretKey => 'Chave secreta';

  @override
  String get backupCodesDescription =>
      'Imprima os códigos para tê-los à mão quando precisar usá-los para entrar na sua conta. Cada código de backup pode ser usado uma única vez.';

  @override
  String get backupCodesWarning =>
      'Depois que você sair desta página, estes códigos não poderão ser exibidos novamente. Armazene-os com segurança usando as opções abaixo.';

  @override
  String get downloadTxt => 'Baixar (txt)';

  @override
  String get navigateToDashboardUnavailable =>
      'Este dashboard não existe ou você não tem acesso a ele';
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class SPtPt extends SPt {
  SPtPt() : super('pt_PT');

  @override
  String get appTitle => 'ThingsBoard';

  @override
  String get home => 'Início';

  @override
  String devices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dispositivos',
      one: 'Dispositivo',
    );
    return '$_temp0';
  }

  @override
  String get more => 'Mais';

  @override
  String get customers => 'Clientes';

  @override
  String get assets => 'Ativos';

  @override
  String get tenants => 'Inquilinos';

  @override
  String get auditLogs => 'Registos de auditoria';

  @override
  String get noCustomersFound => 'Nenhum cliente encontrado';

  @override
  String get noAssetsFound => 'Nenhum ativo encontrado';

  @override
  String get noTenantsFound => 'Não foram encontrados inquilinos';

  @override
  String get noDevicesFound => 'Nenhum dispositivo encontrado';

  @override
  String get noAuditLogsFound => 'Nenhum registo de auditoria encontrado';

  @override
  String get logout => 'Terminar sessão';

  @override
  String get login => 'Iniciar sessão';

  @override
  String get loginToYourAccount => 'Inicie sessão na sua conta';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalidText => 'Formato de e-mail inválido.';

  @override
  String get username => 'nome de utilizador';

  @override
  String get password => 'Palavra-passe';

  @override
  String get passwordForgotText => 'Esqueceu-se da palavra-passe?';

  @override
  String get passwordReset => 'Repor palavra-passe';

  @override
  String get passwordResetText =>
      'Introduza o e-mail associado à sua conta e enviaremos um e-mail com uma ligação para repor a palavra-passe';

  @override
  String get requestPasswordReset => 'Pedir reposição da palavra-passe';

  @override
  String get emailVersificationSuccessfullySentNotification =>
      'A ligação de verificação do e-mail foi enviada com êxito!';

  @override
  String get or => 'OU';

  @override
  String get no => 'Não';

  @override
  String get yes => 'Sim';

  @override
  String get title => 'Título';

  @override
  String get country => 'País';

  @override
  String get city => 'Cidade';

  @override
  String get stateOrProvince => 'Estado / província';

  @override
  String get postalCode => 'Código postal';

  @override
  String get address => 'Morada';

  @override
  String get address2 => 'Morada 2';

  @override
  String get phone => 'Telefone';

  @override
  String get alarmClearTitle => 'Resolver alarme';

  @override
  String get alarmClearText =>
      'Tem a certeza de que pretende resolver o alarme?';

  @override
  String get alarmAcknowledgeTitle => 'Reconhecer alarme';

  @override
  String get alarmAcknowledgeText =>
      'Tem a certeza de que pretende reconhecer o alarme?';

  @override
  String get assetName => 'Nome do ativo';

  @override
  String get type => 'Tipo';

  @override
  String get label => 'Etiqueta';

  @override
  String get auditLogDetails => 'Detalhes do registo de auditoria';

  @override
  String get customerDetails => 'Detalhes do cliente';

  @override
  String get assetDetails => 'Detalhes do ativo';

  @override
  String get tenantDetails => 'Detalhes do inquilino';

  @override
  String get entityType => 'Tipo de entidade';

  @override
  String get actionData => 'Dados da ação';

  @override
  String get failureDetails => 'Detalhes da falha';

  @override
  String get allDevices => 'Todos os dispositivos';

  @override
  String get active => 'Ativo';

  @override
  String get inactive => 'Inativo';

  @override
  String get deviceActive => 'Ativo';

  @override
  String get deviceInactive => 'Inativo';

  @override
  String get activeDevices => 'Ativos';

  @override
  String get inactiveDevices => 'Inativos';

  @override
  String get alarmStatusActiveAcknowledged => 'Ativo, reconhecido';

  @override
  String get alarmStatusActiveUnacknowledged => 'Ativo, não reconhecido';

  @override
  String get alarmStatusClearedAcknowledged => 'Resolvido, reconhecido';

  @override
  String get alarmStatusClearedUnacknowledged => 'Resolvido, não reconhecido';

  @override
  String get alarmStatusFilterActive => 'Ativos';

  @override
  String get systemAdministrator => 'Administrador do sistema';

  @override
  String get tenantAdministrator => 'Administrador do inquilino';

  @override
  String get customer => 'Cliente';

  @override
  String get changePassword => 'Alterar palavra-passe';

  @override
  String get currentPasswordRequireText =>
      'A palavra-passe atual é obrigatória.';

  @override
  String get currentPassword => 'Palavra-passe atual';

  @override
  String get newPasswordRequireText => 'A nova palavra-passe é obrigatória.';

  @override
  String get newPassword => 'Nova palavra-passe';

  @override
  String get newPassword2RequireText =>
      'A confirmação da nova palavra-passe é obrigatória.';

  @override
  String get newPassword2 => 'Confirmar nova palavra-passe';

  @override
  String get passwordErrorNotification =>
      'As palavras-passe introduzidas têm de ser iguais!';

  @override
  String get profileSuccessNotification => 'Perfil atualizado com sucesso';

  @override
  String get passwordSuccessNotification =>
      'Palavra-passe alterada com sucesso';

  @override
  String get notImplemented => 'Não implementado!';

  @override
  String get listIsEmptyText => 'A lista está vazia de momento.';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get verifyYourIdentity => 'Verifique a sua identidade';

  @override
  String get continueText => 'Continuar';

  @override
  String get resendCode => 'Reenviar código';

  @override
  String resendCodeWait(num time) {
    String _temp0 = intl.Intl.pluralLogic(
      time,
      locale: localeName,
      other: '$time segundos',
      one: '$time segundo',
    );
    return 'Reenviar código dentro de $_temp0';
  }

  @override
  String get totpAuthDescription =>
      'Introduza o código de segurança da sua aplicação de autenticação.';

  @override
  String smsAuthDescription(Object contact) {
    return 'Foi enviado um código de segurança para o seu telefone $contact.';
  }

  @override
  String emailAuthDescription(Object contact) {
    return 'Foi enviado um código de segurança para o seu endereço de e-mail $contact.';
  }

  @override
  String get backupCodeAuthDescription =>
      'Introduza um dos seus códigos de cópia de segurança.';

  @override
  String get toptAuthPlaceholder => 'Código';

  @override
  String get smsAuthPlaceholder => 'Código SMS';

  @override
  String get emailAuthPlaceholder => 'Código de e-mail';

  @override
  String get backupCodeAuthPlaceholder => 'Código de cópia de segurança';

  @override
  String get verificationCodeIncorrect =>
      'O código de verificação está incorreto';

  @override
  String get verificationCodeManyRequest =>
      'Demasiados pedidos de verificação do código';

  @override
  String get tryAnotherWay => 'Experimentar outro método';

  @override
  String get selectWayToVerify => 'Selecione um método de verificação';

  @override
  String get mfaProviderTopt => 'Aplicação de autenticação';

  @override
  String get mfaProviderSms => 'SMS';

  @override
  String get mfaProviderEmail => 'E-mail';

  @override
  String get mfaProviderBackupCode => 'Código de cópia de segurança';

  @override
  String get newUserText => 'Novo utilizador?';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get emailVerification => 'Verificação do e-mail';

  @override
  String get emailVerificationSentText =>
      'Foi enviado um e-mail com os detalhes de verificação para o endereço de e-mail especificado ';

  @override
  String get emailVerificationInstructionsText =>
      'Siga as instruções indicadas no e-mail para concluir o registo. Nota: se não receber o e-mail dentro de algum tempo, verifique a pasta de \'spam\' ou tente reenviar o e-mail ao clicar no botão \'Reenviar\'.';

  @override
  String get resend => 'Reenviar';

  @override
  String get activatingAccount => 'A ativar a conta...';

  @override
  String get accountActivated => 'Conta ativada com sucesso!';

  @override
  String get emailVerified => 'E-mail verificado';

  @override
  String get activatingAccountText =>
      'A sua conta está a ser ativada.\nAguarde...';

  @override
  String accountActivatedText(Object appTitle) {
    return 'Parabéns!\nA sua conta $appTitle foi ativada.\nJá pode iniciar sessão no seu espaço $appTitle.';
  }

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get cancel => 'Cancelar';

  @override
  String get accept => 'Aceitar';

  @override
  String get termsOfUse => 'Termos de utilização';

  @override
  String get firstName => 'Nome próprio';

  @override
  String get lastName => 'Apelido';

  @override
  String get imNotARobot => 'Não sou um robô';

  @override
  String get signUp => 'Registar-se';

  @override
  String get alreadyHaveAnAccount => 'Já tem uma conta?';

  @override
  String get signIn => 'Iniciar sessão';

  @override
  String get inactiveUserAlreadyExists => 'Já existe um utilizador inativo';

  @override
  String get inactiveUserAlreadyExistsMessage =>
      'Já existe um utilizador registado com um endereço de e-mail não verificado.\nClique no botão \'Reenviar\' se pretender reenviar o e-mail de verificação.';

  @override
  String get assignee => 'Responsável';

  @override
  String get alarmTypes => 'Tipos de alarme';

  @override
  String get details => 'Detalhes';

  @override
  String get status => 'Estado';

  @override
  String get severity => 'Gravidade';

  @override
  String get originator => 'Originador';

  @override
  String get startTime => 'Hora de início';

  @override
  String get duration => 'Duração';

  @override
  String durationDays(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value dias',
      one: '$value dia',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value horas',
      one: '$value hora',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value minutos',
      one: '$value minuto',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count, String value) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$value segundos',
      one: '$value segundo',
    );
    return '$_temp0';
  }

  @override
  String get viewDashboard => 'Ver painel de controlo';

  @override
  String get activity => 'Atividade';

  @override
  String get addCommentMessage => 'Adicione um comentário...';

  @override
  String get clear => 'Resolver';

  @override
  String get acknowledge => 'Reconhecer';

  @override
  String get edit => 'Editar';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get delete => 'Eliminar';

  @override
  String get edited => 'Editado';

  @override
  String get deleteComment => 'Eliminar comentário';

  @override
  String get areYouSure => 'Tem a certeza?';

  @override
  String get noResultsFound => 'Nenhum resultado encontrado';

  @override
  String get tryRefiningYourQuery => 'Tente refinar a sua pesquisa';

  @override
  String get failedToLoadTheList => 'Não foi possível carregar a lista';

  @override
  String get tryRefreshing => 'Tente atualizar';

  @override
  String get refresh => 'Atualizar';

  @override
  String get users => 'Utilizadores';

  @override
  String get unassigned => 'Não atribuído';

  @override
  String get failedToLoadAlarmDetails =>
      'Não foi possível carregar os detalhes do alarme';

  @override
  String get somethingWentWrong => 'Algo correu mal';

  @override
  String get chooseRegion => 'Escolher região';

  @override
  String get regions => 'Regiões';

  @override
  String get selectRegion => 'Selecionar região';

  @override
  String get northAmerica => 'América do Norte';

  @override
  String get europe => 'Europa';

  @override
  String get northAmericaRegionShort => 'Norte da Virgínia';

  @override
  String get europeRegionShort => 'Frankfurt';

  @override
  String get deviceList => 'Lista de dispositivos';

  @override
  String dashboards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Painéis de controlo',
      one: 'Painel de controlo',
    );
    return '$_temp0';
  }

  @override
  String get updateRequired => 'Atualização necessária';

  @override
  String updateTo(Object version) {
    return 'Atualizar para $version';
  }

  @override
  String get next => 'Seguinte';

  @override
  String get confirmation => 'Confirmação';

  @override
  String get wifiPassword => 'Palavra-passe do Wi-Fi';

  @override
  String wifiHelpMessage(Object deviceName) {
    return 'Para continuar a configuração do seu dispositivo $deviceName, introduza as credenciais da sua rede.';
  }

  @override
  String wifiPasswordMessage(Object network) {
    return 'Introduza a palavra-passe da rede $network';
  }

  @override
  String permissionsNotEnoughMessage(Object permissions) {
    return 'Não tem permissões suficientes de \"$permissions\" para continuar. Conceda as permissões necessárias e toque em \"Tentar novamente\".';
  }

  @override
  String get sendingWifiCredentials => 'A enviar as credenciais de Wi-Fi';

  @override
  String get confirmingWifiConnection => 'A confirmar a ligação Wi-Fi';

  @override
  String get provisionedSuccessfully =>
      'O dispositivo foi aprovisionado com êxito';

  @override
  String get returnToDashboard => 'Voltar ao painel de controlo';

  @override
  String cannotEstablishSession(Object deviceName) {
    return 'Não é possível estabelecer sessão com o dispositivo $deviceName. Tente novamente';
  }

  @override
  String get claimingDevice => 'A reivindicar o dispositivo';

  @override
  String get claimingMessageSuccess => 'Dispositivo\nreivindicado com sucesso';

  @override
  String openAppSettingsToGrantPermissionMessage(Object permissions) {
    return 'Não tem permissões suficientes de \"$permissions\" para continuar. Abra as definições da aplicação, conceda as permissões e toque em \"Tentar novamente\".';
  }

  @override
  String get scanACode => 'Ler um código';

  @override
  String get allowAccess => 'Permitir acesso';

  @override
  String get toggleCamera => 'Alternar câmara';

  @override
  String get toggleFlash => 'Alternar flash';

  @override
  String get unableToUseCamera => 'Não é possível utilizar a câmara';

  @override
  String get openSettingsAndGrantAccessToCameraToContinue =>
      'Abra as definições e conceda acesso à câmara para continuar';

  @override
  String get notFound => 'Não encontrado';

  @override
  String routeNotDefined(Object name) {
    return 'Rota não definida: $name';
  }

  @override
  String get loginWith => 'INICIAR SESSÃO COM';

  @override
  String get scanQrCode => 'Ler código QR';

  @override
  String get searchResults => 'Resultados da pesquisa';

  @override
  String get viewAll => 'Ver tudo';

  @override
  String get requestedEntityDoesNotExists => 'A entidade pedida não existe.';

  @override
  String get noAlarmsFound => 'Nenhum alarme encontrado';

  @override
  String get filters => 'Filtros';

  @override
  String get alarmStatusList => 'Lista de estados do alarme';

  @override
  String get alarmSeverityList => 'Lista de gravidades do alarme';

  @override
  String get cleared => 'Resolvido';

  @override
  String get acknowledged => 'Reconhecido';

  @override
  String get unacknowledged => 'Não reconhecido';

  @override
  String get critical => 'Crítico';

  @override
  String get major => 'Grave';

  @override
  String get minor => 'Menor';

  @override
  String get warning => 'Aviso';

  @override
  String get indeterminate => 'Indeterminado';

  @override
  String searchUsers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Procurar utilizadores',
      one: 'Procurar utilizador',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'Repor';

  @override
  String get update => 'Atualizar';

  @override
  String get alarmTypeList => 'Lista de tipos de alarme';

  @override
  String get anyType => 'Qualquer tipo';

  @override
  String get plusAlarmType => '+ Tipo de alarme';

  @override
  String get all => 'Todos';

  @override
  String get allNotifications => 'Todas';

  @override
  String get unread => 'Não lidas';

  @override
  String get close => 'Fechar';

  @override
  String get fatalError => 'Erro fatal';

  @override
  String get unknownError => 'Erro desconhecido.';

  @override
  String get sessionExpired => 'A sessão expirou';

  @override
  String get fatalApplicationErrorOccurred =>
      'Ocorreu um erro fatal da aplicação:';

  @override
  String get connectionError => 'Erro de ligação';

  @override
  String get failedToConnectToServer => 'Falha ao ligar ao servidor';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get mobileDashboardShouldBeConfiguredInDeviceProfile =>
      'O painel de controlo móvel tem de ser configurado no perfil de dispositivo!';

  @override
  String get openWifiSettings => 'Abrir definições de Wi-Fi';

  @override
  String get connectToTheWifiYouUsuallyUse =>
      'Ligue-se à rede Wi-Fi que utiliza habitualmente';

  @override
  String get returnToTheAppAndTapReadyButton =>
      'Regresse à aplicação e toque no botão Pronto';

  @override
  String get pleaseFollowTheNextStepsToReconnectnyourPhoneToYour =>
      'Siga os passos seguintes para voltar a ligar\no seu telemóvel à sua rede Wi-Fi habitual';

  @override
  String
  get pushNotificationsAreNotConfiguredpleaseContactYourSystemAdministrator =>
      'As notificações push não estão configuradas.\nContacte o seu administrador do sistema.';

  @override
  String get firebaseIsNotConfiguredPleaseReferToTheOfficialFirebase =>
      'O Firebase não está configurado.\n Consulte a documentação oficial do Firebase para\n saber como o fazer.';

  @override
  String get markAllAsRead => 'Marcar tudo como lido';

  @override
  String get profile => 'Perfil';

  @override
  String cantLaunchUrlLink(String link) {
    return 'Não é possível abrir o URL: $link';
  }

  @override
  String get noDashboardsFound => 'Nenhum painel de controlo encontrado';

  @override
  String get openAppSettings => 'Abrir definições da aplicação';

  @override
  String get connectingToDevice => 'A ligar ao dispositivo';

  @override
  String get connectToDevice => 'Ligar ao dispositivo';

  @override
  String get selectWifiNetwork => 'Selecionar rede Wi-Fi';

  @override
  String get deviceProvisioning => 'Aprovisionamento de dispositivos';

  @override
  String get permissions => 'Permissões';

  @override
  String get unableConnectToDevice => 'Não foi possível ligar ao dispositivo';

  @override
  String get deviceNotAbleToFindWifiNearby =>
      'O dispositivo não conseguiu encontrar redes Wi-Fi nas proximidades';

  @override
  String connectionToTheWifiNetworkFailednpleaseEnsureThatYour(Object name) {
    return 'A ligação à rede Wi-Fi $name falhou.\nCertifique-se de que o seu telemóvel está ligado à rede Wi-Fi do dispositivo e de que o acesso à rede local está ativado para esta aplicação nas definições do telemóvel.';
  }

  @override
  String unableConnectToWifiBecauseNetworksWasntFoundByDevice(Object name) {
    return 'Não foi possível ligar ao Wi-Fi porque o dispositivo $name não encontrou redes';
  }

  @override
  String get pleaseFollowTheNextStepsToConnectYourPhoneTo =>
      'Siga os passos seguintes para ligar o seu telemóvel ao dispositivo';

  @override
  String connectToWifiSimilarToWifiname(Object wifiName) {
    return 'Ligue-se a uma rede Wi-Fi semelhante a $wifiName';
  }

  @override
  String get ready => 'Pronto';

  @override
  String get exitDeviceProvisioning =>
      'Sair do aprovisionamento do dispositivo';

  @override
  String get noNotificationsFound => 'Não foram encontradas notificações';

  @override
  String get markAsRead => 'Marcar como lido';

  @override
  String get url => 'URL';

  @override
  String get pleaseScanQrCodeOnYourDevice =>
      'Leia o código QR no seu dispositivo';

  @override
  String get search => 'Procurar';

  @override
  String get tenant => 'Inquilino';

  @override
  String get tenantProfile => 'Perfil de inquilino';

  @override
  String get user => 'Utilizador';

  @override
  String get asset => 'Ativo';

  @override
  String get deviceProfile => 'Perfil de dispositivo';

  @override
  String get assetProfile => 'Perfil de ativo';

  @override
  String alarms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alarmes',
      one: 'Alarme',
    );
    return '$_temp0';
  }

  @override
  String get ruleChain => 'Cadeia de regras';

  @override
  String get ruleNode => 'Nó de regra';

  @override
  String get edge => 'Edge';

  @override
  String get entityView => 'Vista de entidade';

  @override
  String get widgetsBundle => 'Pacote de widgets';

  @override
  String get widgetType => 'Tipo de widget';

  @override
  String get apiUsageState => 'Estado de utilização da API';

  @override
  String get tbResource => 'Recurso';

  @override
  String get otaPackage => 'Pacote OTA';

  @override
  String get rpc => 'RPC';

  @override
  String get queue => 'Fila';

  @override
  String get notificationTarget => 'Destinatário da notificação';

  @override
  String get notificationTemplate => 'Modelo de notificação';

  @override
  String get notificationRequest => 'Pedido de notificação';

  @override
  String notifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notificações',
      one: 'Notificação',
    );
    return '$_temp0';
  }

  @override
  String get notificationRule => 'Regra de notificação';

  @override
  String get entityGroup => 'Grupo de entidades';

  @override
  String get converter => 'Conversor';

  @override
  String get integration => 'Integração';

  @override
  String get schedulerEvent => 'Evento do agendador';

  @override
  String get blobEntity => 'Entidade blob';

  @override
  String get role => 'Função';

  @override
  String get groupPermission => 'Permissão de grupo';

  @override
  String get actionStatusSuccess => 'Sucesso';

  @override
  String get actionStatusFailure => 'Falha';

  @override
  String get actionTypeAdded => 'Adicionado';

  @override
  String get actionTypeDeleted => 'Eliminado';

  @override
  String get actionTypeUpdated => 'Atualizado';

  @override
  String get actionTypeAttributesUpdated => 'Atributos atualizados';

  @override
  String get actionTypeAttributesDeleted => 'Atributos eliminados';

  @override
  String get actionTypeRpcCall => 'Chamada RPC';

  @override
  String get actionTypeCredentialsUpdated => 'Credenciais atualizadas';

  @override
  String get actionTypeAssignedToCustomer => 'Atribuído ao cliente';

  @override
  String get actionTypeUnassignedFromCustomer =>
      'Atribuição ao cliente cancelada';

  @override
  String get actionTypeActivated => 'Ativado';

  @override
  String get actionTypeSuspended => 'Suspenso';

  @override
  String get actionTypeCredentialsRead => 'Credenciais lidas';

  @override
  String get actionTypeAttributesRead => 'Atributos lidos';

  @override
  String get actionTypeRelationAddOrUpdate => 'Relação atualizada';

  @override
  String get actionTypeRelationDeleted => 'Relação eliminada';

  @override
  String get actionTypeRelationsDeleted => 'Todas as relações eliminadas';

  @override
  String get actionTypeAlarmAck => 'Reconhecido';

  @override
  String get actionTypeAlarmClear => 'Resolvido';

  @override
  String get actionTypeAlarmDelete => 'Alarme eliminado';

  @override
  String get actionTypeAlarmAssigned => 'Alarme atribuído';

  @override
  String get actionTypeAlarmUnassigned => 'Atribuição do alarme cancelada';

  @override
  String get actionTypeLogin => 'Início de sessão';

  @override
  String get actionTypeLogout => 'Fim de sessão';

  @override
  String get actionTypeLockout => 'Bloqueio';

  @override
  String get actionTypeAssignedFromTenant => 'Atribuído a partir do inquilino';

  @override
  String get actionTypeAssignedToTenant => 'Atribuído ao inquilino';

  @override
  String get actionTypeProvisionSuccess => 'Dispositivo aprovisionado';

  @override
  String get actionTypeProvisionFailure =>
      'Falha no aprovisionamento do dispositivo';

  @override
  String get actionTypeTimeseriesUpdated => 'Telemetria atualizada';

  @override
  String get actionTypeTimeseriesDeleted => 'Telemetria eliminada';

  @override
  String get actionTypeAssignedToEdge => 'Atribuído ao Edge';

  @override
  String get actionTypeUnassignedFromEdge => 'Atribuição ao Edge cancelada';

  @override
  String get actionTypeAddedComment => 'Comentário adicionado';

  @override
  String get actionTypeUpdatedComment => 'Comentário atualizado';

  @override
  String get actionTypeDeletedComment => 'Comentário eliminado';

  @override
  String get actionTypeSmsSent => 'SMS enviado';

  @override
  String get actionTypeAddedToEntityGroup => 'Adicionado ao grupo de entidades';

  @override
  String get actionTypeRemovedFromEntityGroup =>
      'Removido do grupo de entidades';

  @override
  String get actionTypeRestApiRuleEngineCall =>
      'Chamada à REST API do motor de regras';

  @override
  String get actionTypeMadePublic => 'Tornado público';

  @override
  String get actionTypeMadePrivate => 'Tornado privado';

  @override
  String get actionTypeChangeOwner => 'Proprietário alterado';

  @override
  String get youDontHavePermissionsToPerformThisOperation =>
      'Não tem permissões para executar esta operação!';

  @override
  String get itLooksLikeYourPermissionsArentSufficientToCompleteThis =>
      'Parece que as suas permissões não são suficientes para concluir esta operação';

  @override
  String fieldIsRequired(String field) {
    return 'O campo $field é obrigatório.';
  }

  @override
  String get no2faProvidersFound => 'Nenhum fornecedor de 2FA encontrado';

  @override
  String get pleaseContactYourSystemAdministrator =>
      'Contacte o administrador do sistema';

  @override
  String errorOccured(Object e) {
    return 'Ocorreu um erro: $e';
  }

  @override
  String get unsavedChanges => 'Alterações não guardadas';

  @override
  String get youHaveUnsavedChangesAreYouSureYouWantTo =>
      'Tem alterações não guardadas. Tem a certeza de que pretende sair desta página?';

  @override
  String get deleteAccount => 'Eliminar conta';

  @override
  String accountDeletionDialogBody(Object authority) {
    return 'Tem a certeza? Vai eliminar a sua conta de $authority.';
  }

  @override
  String get language => 'Idioma';

  @override
  String get metricUnitSystem => 'Métrico';

  @override
  String get imperialUnitSystem => 'Imperial';

  @override
  String get hybridUnitSystem => 'Híbrido';

  @override
  String get autoUnitSystem => 'Automático';

  @override
  String get languageAuto => 'Automático';

  @override
  String get unitSystem => 'Sistema de unidades';

  @override
  String get selectCountry => 'Selecionar país';

  @override
  String get hideHomeDashboardToolbar =>
      'Ocultar a barra de ferramentas do painel de controlo inicial';

  @override
  String get phoneNumberHelperText =>
      'Número de telefone no formato E.164, p. ex. +1201550123';

  @override
  String get homeDashboard => 'Painel de controlo inicial';

  @override
  String get security => 'Segurança';

  @override
  String get twofactorAuthentication => 'Autenticação de dois fatores';

  @override
  String get verificationRequired => 'Verificação obrigatória';

  @override
  String get twofactorAuthenticationIsRequired =>
      'A autenticação de dois fatores é obrigatória';

  @override
  String get setUpAVerificationMethodToContinueWithYourLogin =>
      'Configure um método de verificação para continuar com o início de sessão';

  @override
  String get setUpAVerificationMethod => 'Configurar um método de verificação';

  @override
  String get totpSetupSuccessDescription =>
      'Da próxima vez que iniciar sessão, terá de indicar um código de autenticação de dois fatores';

  @override
  String get smsSetupSuccessDescription =>
      'Da próxima vez que iniciar sessão, ser-lhe-á pedido que introduza o código de segurança que será enviado para o número de telefone';

  @override
  String get emailSetupSuccessDescription =>
      'Da próxima vez que iniciar sessão, ser-lhe-á pedido que introduza o código de segurança que será enviado para o seu endereço de e-mail';

  @override
  String get backupCodeSetupSuccessDescription =>
      'Da próxima vez que iniciar sessão, poderá utilizar códigos de cópia de segurança para concluir a autenticação de dois fatores';

  @override
  String get loginToApp => 'Iniciar sessão na aplicação';

  @override
  String get goBack => 'Voltar';

  @override
  String get done => 'Concluir';

  @override
  String get thisWillMakeYourAccountLessSecure =>
      'Isto tornará a sua conta menos segura';

  @override
  String areYouSureYouWantToDeactivate(Object providerName) {
    return 'Tem a certeza de que pretende desativar $providerName?';
  }

  @override
  String get yesDeactivate => 'Sim, desativar';

  @override
  String get enterAnEmailToUseAsYourAuthenticator =>
      'Introduza um e-mail para utilizar como autenticador.';

  @override
  String get enterAPhoneNumberToUseAsYourAuthenticator =>
      'Introduza um número de telefone para utilizar como autenticador';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get copy => 'Copiar';

  @override
  String get copiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get enter6digitsKeyFromYourAppHere =>
      'Introduza aqui o código de 6 dígitos';

  @override
  String digitsCode(int count) {
    return 'Código de $count dígitos';
  }

  @override
  String get copy32digitsKeyToYourAuthenticationAppOrScanQrcode =>
      'Copie a chave de 32 caracteres para a sua aplicação de autenticação ou leia o código QR abaixo';

  @override
  String get applyChanges => 'Aplicar alterações';

  @override
  String get discardChanges => 'Descartar alterações';

  @override
  String get yesDiscard => 'Sim, descartar';

  @override
  String get thisActionCannotBeUndone => 'Esta ação não pode ser anulada';

  @override
  String
  get twofactorAuthenticationProtectsYourAccountFromUnauthorizedAccessAllYou =>
      'A autenticação de dois fatores protege a sua conta contra o acesso não autorizado. Basta introduzir um código de segurança quando iniciar sessão.';

  @override
  String get calculatedField => 'Campo calculado';

  @override
  String get apiKey => 'Chave de API';

  @override
  String get aiModel => 'Modelo de IA';

  @override
  String get adminSettings => 'Definições de administração';

  @override
  String get job => 'Tarefa';

  @override
  String get mobileAppBundle => 'Pacote móvel';

  @override
  String get mobileApp => 'Aplicação móvel';

  @override
  String get domain => 'Domínio';

  @override
  String get oauth2Client => 'Cliente OAuth 2.0';

  @override
  String get queueStats => 'Estatísticas da fila';

  @override
  String get phoneIsRequired => 'O telefone é obrigatório';

  @override
  String get phoneIsInvalid => 'O telefone é inválido';

  @override
  String get postalCodeIsInvalid => 'O código postal é inválido';

  @override
  String get addVerificationMethod => 'Adicionar método de verificação';

  @override
  String get imageSavedToGallery =>
      'Guardada na \'Galeria de imagens\' da plataforma';

  @override
  String get failedToSaveImage => 'Falha ao guardar a imagem';

  @override
  String nSelected(int count) {
    return 'Selecionadas: $count';
  }

  @override
  String get selectAll => 'Selecionar tudo';

  @override
  String failedToPerformOperation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operações falharam',
      one: '$count operação falhou',
    );
    return '$_temp0';
  }

  @override
  String deleteSelectedNotifications(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar $count notificações?',
      one: 'Eliminar $count notificação?',
    );
    return '$_temp0';
  }

  @override
  String markSelectedNotificationsAsRead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Marcar $count notificações como lidas?',
      one: 'Marcar $count notificação como lida?',
    );
    return '$_temp0';
  }

  @override
  String gettingDataFromHost(Object host) {
    return 'A obter dados do seu anfitrião $host';
  }

  @override
  String loggingYouIntoHost(Object host) {
    return 'A iniciar sessão no anfitrião $host';
  }

  @override
  String switchingToNewHost(Object host) {
    return 'A mudar para o novo anfitrião $host';
  }

  @override
  String failedToObtainLoginTokenFromHost(Object host) {
    return 'Não foi possível obter um token de início de sessão de $host. Leia um novo código QR.';
  }

  @override
  String failedToConnectToHost(Object host) {
    return 'Falha ao ligar a $host';
  }

  @override
  String hostIsNotThingsBoard(Object host) {
    return '$host não é um servidor ThingsBoard';
  }

  @override
  String get qrCodeSessionIsNoLongerValid =>
      'A sessão do código QR já não é válida. Atualize o código QR e leia-o novamente.';

  @override
  String get openThisLinkTitle => 'Abrir esta ligação?';

  @override
  String get linkOpensSignInPage =>
      'Esta ligação abre a página de início de sessão deste servidor. A sessão no seu servidor atual será terminada.';

  @override
  String get linkOpensSignInPageOnly =>
      'Esta ligação abre a página de início de sessão deste servidor.';

  @override
  String linkSignsInAs(Object email) {
    return 'Esta ligação inicia sessão neste servidor como $email.';
  }

  @override
  String get linkSignsIn => 'Esta ligação inicia sessão neste servidor.';

  @override
  String get serverConnectionNotSecure =>
      'Este servidor não utiliza uma ligação segura.';

  @override
  String get linkToOtherServerNotAllowed =>
      'Esta aplicação funciona apenas com o seu próprio servidor e não pode abrir esta ligação.';

  @override
  String get liveTrackingActive => 'Seguimento da localização em tempo real';

  @override
  String get liveTrackingPaused => 'Seguimento em tempo real em pausa';

  @override
  String get liveTrackingFixes => 'Posições';

  @override
  String get liveTrackingSaved => 'Guardadas';

  @override
  String get liveTrackingErrors => 'Erros';

  @override
  String liveTrackingCount(String label, int value) {
    return '$label: $value';
  }

  @override
  String get liveTrackingStop => 'Parar';

  @override
  String get liveTrackingPause => 'Pausar';

  @override
  String get liveTrackingResume => 'Retomar';

  @override
  String get liveTrackingHide => 'Ocultar';

  @override
  String get liveTrackingSessionTitle =>
      'Seguimento da localização em tempo real';

  @override
  String get liveTrackingTarget => 'Guardar localização na entidade';

  @override
  String get liveTrackingDashboard => 'Painel de controlo';

  @override
  String get liveTrackingStatus => 'Estado';

  @override
  String get liveTrackingStarted => 'Hora de início';

  @override
  String get liveTrackingLastFix => 'Última posição';

  @override
  String get liveTrackingLastError => 'Último erro';

  @override
  String get liveTrackingErrorTargetNotFound =>
      'Não é possível guardar nesta entidade — já não existe. O seguimento continua; atualize o destino na ação do painel de controlo.';

  @override
  String get liveTrackingErrorNoConnection =>
      'Sem ligação ao servidor. Estas posições não foram guardadas — as posições voltam a ser guardadas quando a ligação for restabelecida.';

  @override
  String get liveTrackingErrorUnauthorized =>
      'A sua sessão terminou. Inicie sessão novamente para continuar a guardar a localização.';

  @override
  String get liveTrackingErrorSavePermissionDenied =>
      'Não é possível guardar nesta entidade — não tem permissão. O seguimento continua; peça ao seu administrador que conceda acesso.';

  @override
  String get liveTrackingErrorSaveFailed =>
      'Não foi possível guardar esta posição no servidor. Será feita nova tentativa com a próxima posição.';

  @override
  String get liveTrackingErrorServicesDisabled =>
      'Os serviços de localização estão desativados neste dispositivo.';

  @override
  String get liveTrackingErrorPermissionDenied =>
      'A permissão de localização foi recusada.';

  @override
  String get liveTrackingErrorPermissionDeniedForever =>
      'A permissão de localização foi recusada permanentemente. Ative-a nas definições da aplicação.';

  @override
  String get liveTrackingErrorLocation => 'Não foi possível obter a posição.';

  @override
  String get liveTrackingMenuTitle => 'Seguimento da localização em tempo real';

  @override
  String get liveTrackingNoRecord => 'Sem seguimento ativo nem sessão recente.';

  @override
  String get liveTrackingLastSession => 'Última sessão';

  @override
  String get liveTrackingStartAgain => 'Iniciar novamente';

  @override
  String get liveTrackingEnded => 'Hora de fim';

  @override
  String get liveTrackingEndReason => 'Motivo do fim';

  @override
  String get liveTrackingEndReasonManual => 'Parado manualmente';

  @override
  String get liveTrackingEndReasonMaxDuration => 'Duração máxima atingida';

  @override
  String get liveTrackingEndReasonInterrupted => 'Interrompido';

  @override
  String get serverUpdateRequired => 'É necessário atualizar o servidor';

  @override
  String get backToLogin => 'Voltar ao início de sessão';

  @override
  String serverRequiresVersion(String minVersion) {
    return 'Esta aplicação funciona com o ThingsBoard $minVersion ou posterior.';
  }

  @override
  String get serverLabel => 'Servidor';

  @override
  String get versionLabel => 'Versão';

  @override
  String get askAdminToUpdateServer =>
      'Peça ao administrador do seu servidor que o atualize.';

  @override
  String get deviceClaimFailed =>
      'Não foi possível reivindicar o dispositivo. Tente novamente.';

  @override
  String get deviceToClaimNotFound =>
      'Dispositivo não encontrado. Contacte o fornecedor do dispositivo.';

  @override
  String get enableAuthenticatorApp => 'Ativar aplicação de autenticação';

  @override
  String get enableSmsAuthenticator => 'Ativar autenticador por SMS';

  @override
  String get enableEmailAuthenticator => 'Ativar autenticador por e-mail';

  @override
  String get getBackupCode => 'Obter código de cópia de segurança';

  @override
  String get twoFaTotpDescription =>
      'Utilize aplicações como o Google Authenticator, o Authy ou o Duo no seu telemóvel para se autenticar. A aplicação irá gerar um código de segurança para iniciar sessão.';

  @override
  String get twoFaSmsDescription =>
      'Utilize o seu telemóvel para se autenticar. Enviaremos um código de segurança por mensagem SMS quando iniciar sessão.';

  @override
  String get twoFaEmailDescription =>
      'Utilize um código de segurança enviado para o seu endereço de e-mail para se autenticar.';

  @override
  String get twoFaBackupCodeDescription =>
      'Estes códigos de acesso de utilização única, que pode imprimir, permitem iniciar sessão quando não tem o telemóvel consigo, por exemplo, quando está em viagem.';

  @override
  String get openInAuthenticatorApp => 'Abrir na aplicação de autenticação';

  @override
  String get noAuthenticatorAppFound =>
      'Nenhuma aplicação de autenticação encontrada. Em alternativa, copie a chave para a sua aplicação.';

  @override
  String twoFaProviderEnabled(String provider) {
    return '$provider: ativado';
  }

  @override
  String twoFaRequiredByAdmin(String email) {
    return 'O seu administrador exige a autenticação de dois fatores para $email.';
  }

  @override
  String get recommended => 'Recomendado';

  @override
  String get addBackupCodesHint =>
      'Adicione também códigos de cópia de segurança para poder iniciar sessão mesmo que perca o telemóvel.';

  @override
  String get totpSecretKey => 'Chave secreta';

  @override
  String get backupCodesDescription =>
      'Imprima os códigos para os ter à mão quando precisar de os utilizar para iniciar sessão na sua conta. Cada código de cópia de segurança só pode ser utilizado uma vez.';

  @override
  String get backupCodesWarning =>
      'Depois de sair desta página, estes códigos não poderão ser mostrados novamente. Guarde-os em segurança através das opções abaixo.';

  @override
  String get downloadTxt => 'Transferir (txt)';

  @override
  String get navigateToDashboardUnavailable =>
      'Este painel de controlo não existe ou não tem acesso a ele';
}
