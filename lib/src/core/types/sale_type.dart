// تحسين الألوان لتتناسب مع التصميم الجديد
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_colors.dart';
import 'package:tailoring/src/core/routes/app_routes.dart';

class SaleType {
  final int id;
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  SaleType({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}

// الألوان المعدلة لتتناسب مع التصميم الرسمي
class SaleTypes {
  static List<SaleType> items = [
    SaleType(
      id: 1,
      title: 'قياس جديد',
      color: AppColorsLight.primary,
      icon: FontAwesomeIcons.ruler,
      onTap: () => Get.toNamed(AppRoutes.categorySelectionPage),
    ),

    // SaleType(
    //   id: 2,
    //   title: 'المجموعات',
    //   color: AppColorsLight.primary,
    //   icon: FontAwesomeIcons.layerGroup,
    //   onTap: () => Get.toNamed(AppRoutes.itemGroupsPage),
    // ),
    // SaleType(
    //   id: 2,
    //   title: 'دليل الإصناف',
    //   color: AppColorsLight.primary,
    //   icon: FontAwesomeIcons.layerGroup,
    //   onTap: () => Get.toNamed(AppRoutes.itemsPage),
    // ),

    // SaleType(
    //   id: 3,
    //   title: 'تصنيف الموديلات',
    //   color: AppColorsLight.primary,
    //   icon: FontAwesomeIcons.folderTree,
    //   onTap: () => Get.toNamed(AppRoutes.modelsCategoriesPage),
    // ),
    // SaleType(
    //   id: 4,
    //   title: 'الموديلات',
    //   color: AppColorsLight.primary,
    //   icon: FontAwesomeIcons.shirt,
    //   onTap: () => Get.toNamed(AppRoutes.modelsPage),
    // ),
    // SaleType(
    //   id: 5,
    //   title: 'القياسات',
    //   color: AppColorsLight.primary,
    //   icon: FontAwesomeIcons.rulerCombined,
    //   onTap: () => Get.toNamed(AppRoutes.sizeGuidePage),
    // ),
    // SaleType(
    //   id: 6,
    //   title: 'الخيارات الفرعية',
    //   color: AppColorsLight.primary,
    //   icon: FontAwesomeIcons.layerGroup,
    //   onTap: () => Get.toNamed(AppRoutes.sewingOptionsPage),
    // ),
    // SaleType(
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

// class SaleType {
//   final int id;
//   final String title;
//   final IconData icon;
//   final Color color;
//   final VoidCallback onTap;

//   SaleType({
//     required this.id,
//     required this.title,
//     required this.icon,
//     required this.color,
//     required this.onTap,
//   });
// }

// class SaleTypes {
//   static List<SaleType> items = [
//     SaleType(
//       id: 1,
//       title: 'الوحدات',
//       color: const Color(0xff37B6BD),
//       icon: FontAwesomeIcons.boxesStacked,
//       onTap: () => Get.toNamed(AppRoutes.unitsPage),
//     ),
//     SaleType(
//       id: 2,
//       title: 'الموديلات',
//       color: Colors.blue,
//       icon: FontAwesomeIcons.boxTissue,
//       onTap: () => Get.toNamed(AppRoutes.modelsPage),
//     ),
//     SaleType(
//       id: 3,
//       title: 'تصنيف الموديلات',
//       color: Colors.green,
//       icon: FontAwesomeIcons.folderTree,
//       onTap: () => Get.toNamed(AppRoutes.modelsCategoriesPage),
//     ),
//     SaleType(
//       id: 4,
//       title: 'القياسات',
//       color: Colors.orange,
//       icon: FontAwesomeIcons.calculator,
//       onTap: () {},
//     ),
//     SaleType(
//       id: 5,
//       title: 'الخيارات الفرعية',
//       color: Colors.blue,
//       icon: FontAwesomeIcons.dollyBox,
//       onTap: () {},
//     ),
//     SaleType(
//       id: 6,
//       title: 'الثياب',
//       color: Colors.purple,
//       icon: FontAwesomeIcons.equals,
//       onTap: () {},
//     ),
//   ];
// }
