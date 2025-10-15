// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get title => 'Wir sind Igniscor!';

  @override
  String get description =>
      'Mithilfe von .NET MAUI und Flutter haben wir uns seit sieben Jahren auf die Entwicklung maßgeschneiderter, innovativer und plattformübergreifender Softwareentwicklungslösungen spezialisiert.\n\nUnsere Lösungen sind das Ergebnis des richtigen Teams und bewährter Prozesse. ';

  @override
  String get homePageTitle => 'Heim';

  @override
  String get settingsPageTitle => 'Einstellungen';

  @override
  String get chooseLanguageTitle => '🇩🇪 Sprache auswählen:';

  @override
  String get dateTitle => '📅 Datum:';

  @override
  String get currencyTitle => '💰 Währung:';

  @override
  String get timeTitle => '🕒 Zeit:';

  @override
  String platformVersion(String platformVersion) {
    return '📱Plattform: $platformVersion';
  }
}
