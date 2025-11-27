import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../keys/shared_pref_keys.dart';
import 'app_theme.dart';

class ThemeController extends GetxController {
  final GetStorage storage = Get.find();
  late ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;
  ThemeData get lightTheme => AppTheme.lightTheme;
  ThemeData get darkTheme => AppTheme.darkTheme;

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  void _loadTheme() {
    final savedTheme = storage.read(SharedPrefKeys.theme);
    if (savedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
    } else {
      _themeMode = ThemeMode.light;
    }
    Get.changeThemeMode(_themeMode);
  }

  void toggleTheme() {
    if (_themeMode == ThemeMode.dark) {
      _themeMode = ThemeMode.light;
      storage.write(SharedPrefKeys.theme, 'light');
    } else {
      _themeMode = ThemeMode.dark;
      storage.write(SharedPrefKeys.theme, 'dark');
    }
    Get.changeThemeMode(_themeMode);
  }
}
