import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl_flutter/generated/l10n/app_localizations.dart';
import 'package:intl_flutter/providers/locale_provider.dart';
import 'package:provider/provider.dart';

import 'l10n/I10n.dart';
import 'main_page.dart';


void main() {
  runApp(
      ChangeNotifierProvider(
        create: (_) => LocaleProvider(),
        child: const MyApp()
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){

    final provider = Provider.of<LocaleProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        textTheme: Theme.of(context).textTheme.apply(
          fontFamily: 'Poppins',
          fontSizeFactor: 1.2,
        ),
      ),
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: provider.locale,
      supportedLocales: L10n.all,
      home: MainPage(),
    );
  }
}

