import 'package:flutter/material.dart';
import 'package:intl_flutter/providers/locale_provider.dart';
import 'package:provider/provider.dart';

import '../../../l10n/I10n.dart';

class LanguagesDropdown extends StatelessWidget {
  const LanguagesDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LocaleProvider>(context);
    final locale = provider.locale;
    return DropdownButton(
      value: locale,
      items: L10n.all.map((locale) {
        return DropdownMenuItem(
          value: locale,
          onTap: () {
            provider.setLocale(locale);
          },
          child: Text(L10n.getName(locale.languageCode)),
        );
      }).toList(),
      onChanged: (_) {},
    );
  }
}
