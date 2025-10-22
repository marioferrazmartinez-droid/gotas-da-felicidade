// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Drops of Happiness';

  @override
  String get language => 'Language';

  @override
  String get welcomeBack => 'Welcome Back!';

  @override
  String get createAccount => 'Create Account';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get minCharMessage => 'min. 6 characters';

  @override
  String get invalidEmailMessage => 'Please enter a valid email.';

  @override
  String get passwordLengthMessage => 'Password must be at least 6 characters.';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get login => 'Login';

  @override
  String get noAccountYet => 'No account yet? Sign Up';

  @override
  String get alreadyHaveAccount => 'Already have an account? Login';

  @override
  String get user => 'User';

  @override
  String get clearAllTooltip => 'Clear all messages';

  @override
  String get logoutTooltip => 'Sign out';

  @override
  String get generateMessageTooltip => 'Generate new message';

  @override
  String get messageOfTheDay => 'Message of the Day';

  @override
  String get generatingMessage => 'Creating your message...';

  @override
  String get tapToGenerate => 'Tap the button to generate an inspiring message! ✨';

  @override
  String get share => 'Share';

  @override
  String get lovedIt => 'Loved it';

  @override
  String get likedIt => 'Liked it';

  @override
  String get addedToFavorites => 'Added to favorites! 💚';

  @override
  String get messageSaved => 'Message saved! 💙';

  @override
  String get noMessageToShare => 'Generate a message before sharing!';

  @override
  String get total => 'Total';

  @override
  String get favorites => 'Favorites';

  @override
  String get rate => 'Rate';

  @override
  String get noSavedMessages => 'No saved messages';

  @override
  String get emptyStateMessage => 'Use the \"Loved it\" or \"Liked it\" buttons to save your favorite messages and build your inspiration collection!';

  @override
  String get deleteMessage => 'Delete message';

  @override
  String get deleteConfirmation => 'Are you sure you want to delete this message?';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get clearAllConfirmationTitle => 'Clear All';

  @override
  String get clearAllConfirmation => 'Are you sure you want to delete ALL messages? This action cannot be undone.';

  @override
  String get clearAll => 'Clear All';

  @override
  String todayAt(Object time) {
    return 'Today at $time';
  }

  @override
  String yesterdayAt(Object time) {
    return 'Yesterday at $time';
  }

  @override
  String daysAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get error_userNotFound => 'No account found with this email.';

  @override
  String get error_wrongPassword => 'Incorrect password. Please try again.';

  @override
  String get error_weakPassword => 'The password provided is too weak.';

  @override
  String get error_emailInUse => 'This email is already in use.';

  @override
  String get error_generalAuthError => 'Authentication failed. Please check your credentials.';

  @override
  String get error_unknown => 'An error occurred. Please try again later.';
}
