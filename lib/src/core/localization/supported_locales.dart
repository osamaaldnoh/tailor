import 'dart:ui';

class SupportedLocales {
  static const List<String> languages = ['en', 'ar'];
  static const List<Locale> locales = [Locale('en', 'US'), Locale('ar', 'SA')];

  static Locale fallbackLocale = const Locale('en', 'US');
}
