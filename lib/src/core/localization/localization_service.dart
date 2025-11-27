import 'package:get/get.dart';
import 'supported_locales.dart';
import 'langs/en.dart';
import 'langs/ar.dart';

class LocalizationService extends Translations {
  static final locale = SupportedLocales.fallbackLocale;
  static final fallbackLocale = SupportedLocales.fallbackLocale;

  @override
  Map<String, Map<String, String>> get keys => {'en_US': en, 'ar_SA': ar};

  static String getLocalized(String key, String locale) {
    if (locale == 'ar') {
      return ar[key] ?? key;
    }
    return key;
  }
}
