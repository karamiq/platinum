// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Platinum';

  @override
  String get registrationSuccessful => 'Registration successful';

  @override
  String get languageName => 'English';

  @override
  String get switchTheme => 'Switch theme';

  @override
  String get retry => 'Retry';

  @override
  String get defaultErrorMessage => 'Something went wrong';

  @override
  String get noItemsFoundMessage => 'No items found';
}
