import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl_flutter/pages/settings/widgets/languages_dropdown.dart';
import 'package:intl_flutter/pages/settings/widgets/settings_card.dart';
import 'package:provider/provider.dart';

import '../../generated/l10n/app_localizations.dart';
import '../../providers/locale_provider.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocaleProvider>(context).locale.toString();
    final deviceInfo = "${Platform.operatingSystem} ${Platform.operatingSystemVersion}";

    return SafeArea(
      child: Center(
        child: Column(
          children: [
            Text(AppLocalizations.of(context)!.settingsPageTitle, style: TextStyle(fontSize: 40, fontWeight: FontWeight.w600),),
            SettingsCard(
              child: Column(
                children: [
                  Text(AppLocalizations.of(context)!.dateTitle, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),),
                  Text(DateFormat.yMMMMd(locale).format(DateTime.now()),),
                ],
              ),
            ),
            SettingsCard(
              child: Column(
                children: [
                  Text(AppLocalizations.of(context)!.currencyTitle, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),),
                  Text(NumberFormat.simpleCurrency(locale: locale,).format(10000).toString(),),
                ],
              ),
            ),
            SettingsCard(
              child: Column(
                children: [
                  Text(AppLocalizations.of(context)!.timeTitle, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),),
                  Text(DateFormat.jm(locale).format(DateTime.now()),),
                ],
              ),
            ),
            SettingsCard(
              child: Text(AppLocalizations.of(context)!.platformVersion(deviceInfo), style: TextStyle(fontSize: 16,)),
            ),
            SettingsCard(
              child: Column(
                children: [
                  Text(AppLocalizations.of(context)!.chooseLanguageTitle, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                  LanguagesDropdown(),
                ],
              ),
            ),
            const SizedBox(height: 20,),
          ],
        ),
      ),
    );
  }
}