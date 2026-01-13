import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_strings.dart';
import 'package:tailoring/src/core/routes/routes.dart';
import 'package:tailoring/src/core/services/shared_per.dart';

class AppInitializationMiddleware extends GetMiddleware {
  final SharedPreferencesService _sharedPreferencesService = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    if (_sharedPreferencesService.getBool(AppKeys.appInitialized) == true) {
      return const RouteSettings(name: AppRoutes.bottomNavBar);
    }

    return null;
  }
}
