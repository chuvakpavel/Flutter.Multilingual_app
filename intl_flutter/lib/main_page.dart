import 'package:flutter/material.dart';
import 'package:intl_flutter/pages/home/home_view.dart';
import 'package:intl_flutter/pages/settings/settings_view.dart';

import 'generated/l10n/app_localizations.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<Widget> _pages = [
    HomeView(),
    SettingsView(),
  ];
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentPage],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.amber,
        selectedItemColor: Colors.white,
        currentIndex: _currentPage,
        onTap: (index) => setState(() {
          _currentPage = index;
        }),
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.home_filled), label: AppLocalizations.of(context)!.homePageTitle),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: AppLocalizations.of(context)!.settingsPageTitle),
        ],
      ),
    );
  }
}
