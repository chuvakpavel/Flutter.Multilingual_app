// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title => 'We are Igniscor!';

  @override
  String get description =>
      'With the help of .NET MAUI and Flutter, we specialise in creating custom, innovative cross-platform software development solutions over the past 7 years. \n\nOur solutions are the result of the right team and verified processes. ';

  @override
  String get homePageTitle => 'Home';

  @override
  String get settingsPageTitle => 'Settings';

  @override
  String get chooseLanguageTitle => '🇺🇸 Choose language:';

  @override
  String get dateTitle => '📅 Date:';

  @override
  String get currencyTitle => '💰 Currency:';

  @override
  String get timeTitle => '🕒 Time:';

  @override
  String platformVersion(String platformVersion) {
    return '📱 Platform: $platformVersion';
  }
}
