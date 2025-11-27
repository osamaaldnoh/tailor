import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../keys/shared_pref_keys.dart';

class LocaleController extends GetxController {
  final GetStorage storage = Get.find();
  late Locale _locale;

  Locale get locale => _locale;

  @override
  void onInit() {
    super.onInit();
    _loadSavedLocale();
  }

  void _loadSavedLocale() {
    final langCode = storage.read(SharedPrefKeys.locale) ?? 'en';
    _locale = Locale(langCode);
    Get.updateLocale(_locale);
  }

  void changeLocale(Locale newLocale) {
    _locale = newLocale;
    storage.write(SharedPrefKeys.locale, newLocale.languageCode);
    Get.updateLocale(newLocale);
  }

  void switchLanguage() {
    final newLang = _locale.languageCode == 'en' ? 'ar' : 'en';
    changeLocale(Locale(newLang));
  }
}
