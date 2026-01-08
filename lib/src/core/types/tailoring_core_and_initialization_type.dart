// تحسين الألوان لتتناسب مع التصميم الجديد
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_colors.dart';
import 'package:tailoring/src/core/routes/app_routes.dart';

class TailoringCoreAndInitializationType {
  final int id;
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  TailoringCoreAndInitializationType({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}

// الألوان المعدلة لتتناسب مع التصميم الرسمي
class TailoringCoreAndInitializationTypes {
  static List<TailoringCoreAndInitializationType> items = [
    TailoringCoreAndInitializationType(
      id: 1,
      title: 'تصنيفات الأقمشة',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.layerGroup,
      onTap: () => Get.toNamed(AppRoutes.fabricCategoriesPage),
    ),

    TailoringCoreAndInitializationType(
      id: 2,
      title: 'الأقمشة',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.fastBackward,
      onTap: () => Get.toNamed(AppRoutes.fabricsPage),
    ),
    TailoringCoreAndInitializationType(
      id: 3,
      title: 'الوحدات',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.boxesStacked,
      onTap: () => Get.toNamed(AppRoutes.unitGuidesPage),
    ),

    TailoringCoreAndInitializationType(
      id: 4,
      title: 'المجموعات',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.layerGroup,
      onTap: () => Get.toNamed(AppRoutes.itemGroupsPage),
    ),

    TailoringCoreAndInitializationType(
      id: 5,
      title: 'دليل الإصناف',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.pushed,
      onTap: () => Get.toNamed(AppRoutes.itemsPage),
    ),
    TailoringCoreAndInitializationType(
      id: 6,
      title: 'تصنيف الموديلات',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.folderTree,
      onTap: () => Get.toNamed(AppRoutes.modelsCategoriesPage),
    ),
    TailoringCoreAndInitializationType(
      id: 7,
      title: 'الموديلات',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.shirt,
      onTap: () => Get.toNamed(AppRoutes.modelsPage),
    ),
    TailoringCoreAndInitializationType(
      id: 8,
      title: 'القياسات',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.rulerCombined,
      onTap: () => Get.toNamed(AppRoutes.sizeGuidePage),
    ),
    TailoringCoreAndInitializationType(
      id: 9,
      title: 'الخيارات الفرعية',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.layerGroup,
      onTap: () => Get.toNamed(AppRoutes.sewingOptionsPage),
    ),
    // TailoringCoreAndInitializationType(
    //   id: 7,
    //   title: 'الثياب',
    //   color: AppColorsLight.primary,
    //   icon: FontAwesomeIcons.tshirt,
    //   onTap: () => Get.toNamed(AppRoutes.clothingTypesPage),
    // ),
  ];
}
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/routes/routes.dart';

// class TailoringCoreAndInitializationType {
//   final int id;
//   final String title;
//   final IconData icon;
//   final Color color;
//   final VoidCallback onTap;

//   TailoringCoreAndInitializationType({
//     required this.id,
//     required this.title,
//     required this.icon,
//     required this.color,
//     required this.onTap,
//   });
// }

// class TailoringCoreAndInitializationTypes {
//   static List<TailoringCoreAndInitializationType> items = [
//     TailoringCoreAndInitializationType(
//       id: 1,
//       title: 'الوحدات',
//       color: const Color(0xff37B6BD),
//       icon: FontAwesomeIcons.boxesStacked,
//       onTap: () => Get.toNamed(AppRoutes.unitsPage),
//     ),
//     TailoringCoreAndInitializationType(
//       id: 2,
//       title: 'الموديلات',
//       color: Colors.blue,
//       icon: FontAwesomeIcons.boxTissue,
//       onTap: () => Get.toNamed(AppRoutes.modelsPage),
//     ),
//     TailoringCoreAndInitializationType(
//       id: 3,
//       title: 'تصنيف الموديلات',
//       color: Colors.green,
//       icon: FontAwesomeIcons.folderTree,
//       onTap: () => Get.toNamed(AppRoutes.modelsCategoriesPage),
//     ),
//     TailoringCoreAndInitializationType(
//       id: 4,
//       title: 'القياسات',
//       color: Colors.orange,
//       icon: FontAwesomeIcons.calculator,
//       onTap: () {},
//     ),
//     TailoringCoreAndInitializationType(
//       id: 5,
//       title: 'الخيارات الفرعية',
//       color: Colors.blue,
//       icon: FontAwesomeIcons.dollyBox,
//       onTap: () {},
//     ),
//     TailoringCoreAndInitializationType(
//       id: 6,
//       title: 'الثياب',
//       color: Colors.purple,
//       icon: FontAwesomeIcons.equals,
//       onTap: () {},
//     ),
//   ];
// }
