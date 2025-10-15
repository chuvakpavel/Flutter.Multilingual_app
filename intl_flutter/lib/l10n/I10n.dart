import 'package:flutter/material.dart';

class L10n {

  static final Locale defaultLocale = Locale('en');

  static final all = [
    defaultLocale,
    const Locale('de'),
  ];

  static getName(String code){
    switch(code){
      case 'en':
        return 'English';
      case 'de':
        return 'German';
    }
  }
}