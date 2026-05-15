import 'package:flutter/material.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [Locale('en'), Locale('fil'), Locale('hil')];

  static const _localizedValues = {
    'en': {
      'appTitle': 'BANTAY-DENGUE',
      'tagline': 'Learn. Prevent. Protect.',
      'home': 'Home',
      'assessments': 'Assessments',
      'leaderboard': 'Leaderboard',
      'notifications': 'Notifications',
      'profile': 'Profile',
      'admin': 'Admin',
      'dailyTip': 'Daily Prevention Tip',
      'dengueAlert': 'Dengue Alert',
      'emergency': 'Emergency',
    },
    'fil': {
      'appTitle': 'BANTAY-DENGUE',
      'tagline': 'Matuto. Umiwas. Mag-ingat.',
      'home': 'Home',
      'assessments': 'Pagsusuri',
      'leaderboard': 'Leaderboard',
      'notifications': 'Notipikasyon',
      'profile': 'Profile',
      'admin': 'Admin',
      'dailyTip': 'Araw-araw na Tip',
      'dengueAlert': 'Babala sa Dengue',
      'emergency': 'Emerhensiya',
    },
    'hil': {
      'appTitle': 'BANTAY-DENGUE',
      'tagline': 'Matuto. Likawi. Panalipdi.',
      'home': 'Balay',
      'assessments': 'Pagtamod',
      'leaderboard': 'Panguna',
      'notifications': 'Pahibalo',
      'profile': 'Profile',
      'admin': 'Admin',
      'dailyTip': 'Adlaw-adlaw nga Tip',
      'dengueAlert': 'Pahimangno Dengue',
      'emergency': 'Emerhensya',
    },
  };

  String t(String key) => _localizedValues[locale.languageCode]?[key] ?? _localizedValues['en']![key] ?? key;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any((l) => l.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) => false;
}
