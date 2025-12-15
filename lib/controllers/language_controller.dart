import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';

class LanguageController extends GetxController {
  final storage = GetStorage();
  final _locale = const Locale('en', 'US').obs;

  Locale get locale => _locale.value;

  @override
  void onInit() {
    super.onInit();
    _loadLanguage();
  }

  void _loadLanguage() {
    final savedLang = storage.read('language') as String? ?? 'en_US';
    _locale.value = _getLocaleFromString(savedLang);
  }

  void changeLanguage(String langCode) {
    _locale.value = _getLocaleFromString(langCode);
    storage.write('language', langCode);
    Get.updateLocale(_locale.value);
  }

  Locale _getLocaleFromString(String langCode) {
    switch (langCode) {
      case 'en_US':
        return const Locale('en', 'US');
      case 'ku_IQ':
        return const Locale('ku', 'IQ');
      case 'ar_SA':
        return const Locale('ar', 'SA');
      default:
        return const Locale('en', 'US');
    }
  }

  String getCurrentLanguageName() {
    final langCode = storage.read('language') as String? ?? 'en_US';
    switch (langCode) {
      case 'en_US':
        return 'English';
      case 'ku_IQ':
        return 'کوردی';
      case 'ar_SA':
        return 'العربية';
      default:
        return 'English';
    }
  }

  bool isRTL() {
    final langCode = storage.read('language') as String? ?? 'en_US';
    return langCode == 'ar_SA' || langCode == 'ku_IQ';
  }
}
