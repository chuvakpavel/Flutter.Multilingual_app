import 'dart:ui';

import 'package:flutter/material.dart';

import '../l10n/I10n.dart';

class LocaleProvider extends ChangeNotifier {

  Locale _locale = (() {
  final deviceLocale = PlatformDispatcher.instance.locale;
  return L10n.all.contains(Locale(deviceLocale.languageCode))
  ? Locale(deviceLocale.languageCode)
      : L10n.defaultLocale;
  })();

  Locale get locale => _locale;

  void setLocale(Locale locale){
    _locale = locale;
    notifyListeners();
  }
}