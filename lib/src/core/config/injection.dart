library dependency_injection;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tailoring/src/core/localization/locale_controller.dart';
import 'package:tailoring/src/core/services/shared_per.dart';
import 'package:tailoring/src/core/theme/theme_controller.dart';

class DependencyInjection {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    Get.lazyPut<SharedPreferences>(() => sharedPreferences, fenix: true);

    Get.lazyPut(() => SharedPreferencesService(Get.find()), fenix: true);

    Get.lazyPut<GetStorage>(() => GetStorage(), fenix: true);

    // Initialize controllers
    Get.lazyPut(() => ThemeController(), fenix: true);
    Get.lazyPut(() => LocaleController(), fenix: true);
    Get.lazyPut(() => RouteObserver(), fenix: true);

    Get.lazyPut(() => RouteObserver<PageRoute>(), fenix: true);
  }
}
