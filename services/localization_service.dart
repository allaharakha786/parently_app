import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalizationService extends GetxService {
  static LocalizationService get to => Get.find();

  static const String _languageKey = 'language_code';
  static const String _countryKey = 'country_code';

  late SharedPreferences _prefs;

  // Default locale
  static const Locale defaultLocale = Locale('en', 'US');

  // Supported locales
  static final List<Locale> supportedLocales = [
    const Locale('en', 'US'),
    const Locale('sv', 'SE'),
    const Locale('fr', 'FR'),
    const Locale('ar', 'AE'),
    const Locale('es', 'ES'),
  ];

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Locale get currentLocale {
    String? languageCode = _prefs.getString(_languageKey);
    String? countryCode = _prefs.getString(_countryKey);

    if (languageCode != null && countryCode != null) {
      return Locale(languageCode, countryCode);
    }
    return defaultLocale;
  }

  void updateLocale(Locale locale) {
    Get.updateLocale(locale);
    _prefs.setString(_languageKey, locale.languageCode);
    _prefs.setString(_countryKey, locale.countryCode ?? '');
  }

  String get languageCode => currentLocale.languageCode;
}
