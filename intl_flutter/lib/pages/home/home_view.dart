import 'package:flutter/material.dart';

import '../../generated/l10n/app_localizations.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/images/igniscor_logo.png'),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(10.0).copyWith(top: 20),
            child: Column(
              children: [
                Text('fref'),
                Text(AppLocalizations.of(context)!.title,
                  style: TextStyle(
                    color: Color(0xFFFF5024),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(AppLocalizations.of(context)!.description, textAlign: TextAlign.justify,),
                const SizedBox(height: 20),
                Expanded(child: Image.asset('assets/images/home_image.png')),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
