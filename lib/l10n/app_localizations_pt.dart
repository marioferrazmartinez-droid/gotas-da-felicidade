// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Gotas da Felicidade';

  @override
  String get language => 'Idioma';

  @override
  String get welcomeBack => 'Bem-vindo de volta!';

  @override
  String get createAccount => 'Criar Conta';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get minCharMessage => 'mínimo 6 caracteres';

  @override
  String get invalidEmailMessage => 'Por favor, insira um e-mail válido.';

  @override
  String get passwordLengthMessage => 'A senha deve ter pelo menos 6 caracteres.';

  @override
  String get forgotPassword => 'Esqueceu a senha?';

  @override
  String get login => 'Login';

  @override
  String get noAccountYet => 'Não tem conta? Cadastre-se';

  @override
  String get alreadyHaveAccount => 'Já tem conta? Faça Login';

  @override
  String get user => 'Usuário';

  @override
  String get clearAllTooltip => 'Limpar todas as mensagens';

  @override
  String get logoutTooltip => 'Sair da conta';

  @override
  String get generateMessageTooltip => 'Gerar nova mensagem';

  @override
  String get messageOfTheDay => 'Mensagem do Dia';

  @override
  String get generatingMessage => 'Criando sua mensagem...';

  @override
  String get tapToGenerate => 'Toque no botão para gerar uma mensagem inspiradora! ✨';

  @override
  String get share => 'Compartilhar';

  @override
  String get lovedIt => 'Amei';

  @override
  String get likedIt => 'Gostei';

  @override
  String get addedToFavorites => 'Adicionado aos favoritos! 💚';

  @override
  String get messageSaved => 'Mensagem salva! 💙';

  @override
  String get noMessageToShare => 'Gere uma mensagem antes de compartilhar!';

  @override
  String get total => 'Total';

  @override
  String get favorites => 'Favoritos';

  @override
  String get rate => 'Taxa';

  @override
  String get noSavedMessages => 'Nenhuma mensagem salva';

  @override
  String get emptyStateMessage => 'Use os botões \"Amei\" ou \"Gostei\" para salvar suas mensagens favoritas e construir sua coleção de inspiração!';

  @override
  String get deleteMessage => 'Excluir mensagem';

  @override
  String get deleteConfirmation => 'Tem certeza que deseja excluir esta mensagem?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Excluir';

  @override
  String get clearAllConfirmationTitle => 'Limpar tudo';

  @override
  String get clearAllConfirmation => 'Tem certeza que deseja excluir TODAS as mensagens? Esta ação não pode ser desfeita.';

  @override
  String get clearAll => 'Limpar Tudo';

  @override
  String todayAt(Object time) {
    return 'Hoje às $time';
  }

  @override
  String yesterdayAt(Object time) {
    return 'Ontem às $time';
  }

  @override
  String daysAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias atrás',
      one: '1 dia atrás',
    );
    return '$_temp0';
  }

  @override
  String get error_userNotFound => 'Nenhuma conta encontrada com este e-mail.';

  @override
  String get error_wrongPassword => 'Senha incorreta. Tente novamente.';

  @override
  String get error_weakPassword => 'A senha fornecida é muito fraca.';

  @override
  String get error_emailInUse => 'Este e-mail já está em uso.';

  @override
  String get error_generalAuthError => 'Falha na autenticação. Verifique suas credenciais.';

  @override
  String get error_unknown => 'Ocorreu um erro. Tente novamente mais tarde.';
}
