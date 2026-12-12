import 'package:flutter/material.dart';

// Supported locales and the translation asset path used by easy_localization.
abstract final class AppLocales {
  static const Locale en = Locale('en');
  static const Locale bn = Locale('bn');
  static const List<Locale> supported = [en, bn];
  static const String path = 'assets/translations';

  // Native name shown in the language picker, so it is not translated.
  static String nativeName(Locale locale) =>
      locale.languageCode == bn.languageCode ? 'বাংলা' : 'English';
}
