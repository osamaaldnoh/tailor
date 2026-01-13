import 'package:get/get.dart';
import 'package:tailoring/src/core/localization/localization_service.dart';
import 'package:tailoring/src/core/theme/theme_controller.dart';

import 'package:flutter/material.dart';
import 'src/core/routes/routes.dart';

class RootApp extends StatelessWidget {
  RootApp({super.key});
  final ThemeController themeController = Get.find<ThemeController>();
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // title: AppConfig.appName,
      theme: themeController.lightTheme,
      darkTheme: themeController.darkTheme,
      themeMode: themeController.themeMode,
      // initialBinding: AppBindings(),
      // initialRoute: AppRoutes.bottomNavBar,
      initialRoute: AppRoutes.initial,
      getPages: AppPages.routes,
      translations: LocalizationService(),
      locale: Locale("ar"),
      fallbackLocale: LocalizationService.fallbackLocale,
      defaultTransition: Transition.fade,
      opaqueRoute: Get.isOpaqueRouteDefault,
      popGesture: Get.isPopGestureEnable,
      transitionDuration: const Duration(milliseconds: 300),
      navigatorObservers: [Get.find<RouteObserver>()],
    );
  }
}
