import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/asset_constants.dart';
import 'package:tailoring/src/core/constants/constants.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/utils/direction_utils.dart';
import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/core/widgets/indicators/ds_loading_indicator.dart';
import 'package:tailoring/src/core/widgets/indicators/empty_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/unit_guides/add_unit_guide_widget.dart';

class UnitGuidesPage extends StatelessWidget {
  const UnitGuidesPage({super.key});

  void _openAddUnitGuide() {
    Get.bottomSheet(
      const AddUnitGuideWidget(isEditing: false),
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBarWidget(title: "الوحدات"),
      body: GetBuilder<UnitGuidesController>(
        builder: (controller) {
          // عرض loading بسيط
          if (controller.isLoading) {
            return const Center(child: DSLoadingIndicator());
          }

          // عرض حالة فارغة
          if (controller.unitGuides.isEmpty) {
            return const EmptyWidget(
              imageName: AssetConstants.add,
              label: "اضغط لإضافة وحدة جديدة",
            );
          }

          // عرض القائمة
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12),
            separatorBuilder:
                (context, index) => const DividerWidget(height: 18),
            itemCount: controller.unitGuides.length,
            itemBuilder: (context, index) {
              final unitGuide = controller.unitGuides[index];
              return _SimpleUnitGuideItem(unitGuide: unitGuide);
            },
          );
        },
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddUnitGuide,
        icon: AppIcons.add,
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
    );
  }
}

class _SimpleUnitGuideItem extends StatelessWidget {
  final UnitGuideEntity unitGuide;

  const _SimpleUnitGuideItem({required this.unitGuide});

  void _openEditUnitGuide() {
    Get.bottomSheet(
      AddUnitGuideWidget(isEditing: true, unitGuide: unitGuide),
      isScrollControlled: true,
    );
  }

  void _deleteUnitGuide() {
    final controller = Get.find<UnitGuidesController>();

    MessageServiceProvider.deleteDialog(
      message: "هل أنت متأكد من حذف ${unitGuide.unitName}؟",
      onConfirm: () {
        controller.deleteUnitGuide(unitGuide.id!);
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(unitGuide.unitName, style: context.bodyMedium),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            child: Row(
              children: [
                CustomIconWidget(
                  icon: FontAwesomeIcons.folderTree,
                  size: 12,
                  color: context.primaryColor,
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: _openEditUnitGuide,
                  child: CustomIconWidget(
                    icon: FontAwesomeIcons.edit,
                    color: context.primaryColor,
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: _deleteUnitGuide,
                  child: CustomIconWidget(
                    icon: FontAwesomeIcons.trashCan,
                    color: context.errorColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/constants/asset_constants.dart';
// import 'package:tailoring/src/core/constants/constants.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/utils/direction_utils.dart';
// import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// import 'package:tailoring/src/core/widgets/divider_widget.dart';
// import 'package:tailoring/src/core/widgets/indicators/empty_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/widgets/unit_guides/add_unit_guide_widget.dart';

// class UnitGuidesPage extends StatelessWidget {
//   const UnitGuidesPage({super.key});

//   void _openAddUnitGuide() {
//     Get.bottomSheet(
//       const AddUnitGuideWidget(isEditing: false),
//       isScrollControlled: true,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: customAppBarWidget(title: "الوحدات"),
//       body: GetX<UnitGuidesController>(
//         builder: (controller) {
//           if (controller.unitGuides.isEmpty) {
//             return const EmptyWidget(
//               imageName: AssetConstants.add,
//               label: "اضغط لإضافة وحدة جديدة",
//             );
//           }

//           return ListView.separated(
//             padding: const EdgeInsets.symmetric(vertical: 12),
//             separatorBuilder: (context, index) => DividerWidget(height: 18),
//             itemCount: controller.unitGuides.length,
//             itemBuilder: (context, index) {
//               final unitGuide = controller.unitGuides[index];
//               return _SimpleUnitGuideItem(unitGuide: unitGuide);
//             },
//           );
//         },
//       ),
//       floatingActionButton: CustomFloatingActionButton(
//         onPressed: _openAddUnitGuide,
//         icon: AppIcons.add,
//       ),
//       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
//         context,
//       ),
//     );
//   }
// }

// class _SimpleUnitGuideItem extends StatelessWidget {
//   final UnitGuideEntity unitGuide;

//   const _SimpleUnitGuideItem({required this.unitGuide});

//   void _openEditUnitGuide() {
//     Get.bottomSheet(
//       AddUnitGuideWidget(isEditing: true, unitGuide: unitGuide),
//       isScrollControlled: true,
//     );
//   }

//   void _deleteUnitGuide() {
//     final controller = Get.find<UnitGuidesController>();
//     Get.defaultDialog(
//       title: "حذف الوحدة",
//       middleText: "هل أنت متأكد من حذف ${unitGuide.unitName}؟",
//       textConfirm: "نعم",
//       textCancel: "لا",
//       onConfirm: () {
//         controller.deleteUnitGuide(unitGuide.id!);
//         Get.back();
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 2,
//             child: Text(unitGuide.unitName, style: context.bodyMedium),
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               // color: context.primaryColor.withOpacity(.1),
//             ),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CustomIconWidget(
//                   icon: FontAwesomeIcons.folderTree,
//                   size: 12,
//                   color: context.primaryColor,
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   unitGuide.unitType,
//                   style: context.xsSubLabelSmall.apply(
//                     color: context.primaryColor,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 GestureDetector(
//                   onTap: _openEditUnitGuide,
//                   child: CustomIconWidget(
//                     icon: FontAwesomeIcons.edit,
//                     color: context.primaryColor,
//                   ),
//                 ),
//                 const SizedBox(width: 20),
//                 GestureDetector(
//                   onTap: _deleteUnitGuide,
//                   child: CustomIconWidget(
//                     icon: FontAwesomeIcons.trashCan,
//                     color: context.errorColor,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }






// // import 'package:flutter/material.dart';
// // import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/core/constants/asset_constants.dart';
// // import 'package:tailoring/src/core/constants/constants.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/extensions/style_context.dart';
// // import 'package:tailoring/src/core/utils/direction_utils.dart';
// // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// // import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
// // import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// // import 'package:tailoring/src/core/widgets/indicators/empty_widget.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/widgets/unit_guides/add_unit_guide_widget.dart';

// // class UnitGuidesPage extends StatelessWidget {
// //   const UnitGuidesPage({super.key});

// //   void _openAddUnitGuide() {
// //     Get.bottomSheet(
// //       const AddUnitGuideWidget(isEditing: false),
// //       isScrollControlled: true,
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: customAppBarWidget(title: "الوحدات"),
// //       body: GetBuilder<UnitGuidesController>(
// //         builder: (controller) {
// //           if (controller.unitGuides.isEmpty) {
// //             return const EmptyWidget(
// //               imageName: AssetConstants.add,
// //               label: "اضغط لإضافة وحدة جديدة",
// //             );
// //           }

// //           return ListView.builder(
// //             padding: const EdgeInsets.symmetric(vertical: 8),
// //             itemCount: controller.unitGuides.length,
// //             itemBuilder: (context, index) {
// //               final unitGuide = controller.unitGuides[index];
// //               return _SimpleUnitGuideItem(unitGuide: unitGuide);
// //             },
// //           );
// //         },
// //       ),
// //       floatingActionButton: CustomFloatingActionButton(
// //         onPressed: _openAddUnitGuide,
// //         icon: AppIcons.add,
// //       ),
// //       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
// //         context,
// //       ),
// //     );
// //   }
// // }

// // class _SimpleUnitGuideItem extends StatelessWidget {
// //   final UnitGuideEntity unitGuide;

// //   const _SimpleUnitGuideItem({required this.unitGuide});

// //   void _openEditUnitGuide() {
// //     Get.bottomSheet(
// //       AddUnitGuideWidget(isEditing: true, unitGuide: unitGuide),
// //       isScrollControlled: true,
// //     );
// //   }

// //   void _deleteUnitGuide() {
// //     final controller = Get.find<UnitGuidesController>();
// //     Get.defaultDialog(
// //       title: "حذف الوحدة",
// //       middleText: "هل أنت متأكد من حذف ${unitGuide.unitName}؟",
// //       textConfirm: "نعم",
// //       textCancel: "لا",
// //       onConfirm: () {
// //         controller.deleteUnitGuide(unitGuide.id!);
// //         Get.back();
// //       },
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
// //       child: Card(
// //         child: Padding(
// //           padding: const EdgeInsets.all(12),
// //           child: Row(
// //             children: [
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text(unitGuide.unitName, style: context.bodyMedium),
// //                     const SizedBox(height: 2),
// //                     Text(
// //                       "${unitGuide.unitType} • ${unitGuide.conversionFactor}",
// //                       style: context.xsSubLabelSmall,
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               Row(
// //                 children: [
// //                   IconButton(
// //                     onPressed: _openEditUnitGuide,
// //                     icon: const Icon(FontAwesomeIcons.edit, size: 18),
// //                     color: context.primaryColor,
// //                     padding: EdgeInsets.zero,
// //                     constraints: const BoxConstraints(),
// //                   ),
// //                   const SizedBox(width: 8),
// //                   IconButton(
// //                     onPressed: _deleteUnitGuide,
// //                     icon: const Icon(FontAwesomeIcons.trashCan, size: 18),
// //                     color: context.errorColor,
// //                     padding: EdgeInsets.zero,
// //                     constraints: const BoxConstraints(),
// //                   ),
// //                 ],
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }


// // // import 'package:flutter/material.dart';
// // // import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// // // import 'package:get/get.dart';
// // // import 'package:tailoring/src/core/constants/constants.dart';
// // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // import 'package:tailoring/src/core/utils/direction_utils.dart';
// // // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// // // import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
// // // import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// // // import 'package:tailoring/src/core/widgets/divider_widget.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
// // // import 'package:tailoring/src/features/tailoring_core/presentation/widgets/unit_guides/add_unit_guide_widget.dart';

// // // class UnitGuidesPage extends StatelessWidget {
// // //   UnitGuidesPage({super.key});

// // //   final List<UnitGuideEntity> units = [
// // //     UnitGuideEntity(
// // //       unitName: "انش",
// // //       unitType: "وحدة رئيسية",
// // //       conversionFactor: 1.0,
// // //       status: true,
// // //       createdAt: "2024-01-01",
// // //     ),

// // //     UnitGuideEntity(
// // //       unitName: "سم",
// // //       unitType: "وحدة فرعية",
// // //       conversionFactor: 2.54,
// // //       status: true,
// // //       createdAt: "2024-02-01",
// // //     ),
// // //     UnitGuideEntity(
// // //       unitName: "متر",
// // //       unitType: "وحدة رئيسية",
// // //       conversionFactor: 100.0,
// // //       status: false,
// // //       createdAt: "2024-03-01",
// // //     ),
// // //     UnitGuideEntity(
// // //       unitName: "ياردا",
// // //       unitType: "وحدة فرعية",
// // //       conversionFactor: 30.48,
// // //       status: true,
// // //       createdAt: "2024-04-01",
// // //     ),

// // //     UnitGuideEntity(
// // //       unitName: "لفة",
// // //       unitType: "وحدة فرعية",
// // //       conversionFactor: 12.0,
// // //       status: false,
// // //       createdAt: "2024-05-01",
// // //     ),

// // //     UnitGuideEntity(
// // //       unitName: "طاقة",
// // //       unitType: "وحدة رئيسية",
// // //       conversionFactor: 30.48,
// // //       status: true,
// // //       createdAt: "2024-06-01",
// // //     ),
// // //   ];

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: customAppBarWidget(title: "الوحدات"),
// // //       body: ListView.separated(
// // //         padding: EdgeInsets.symmetric(vertical: 12),
// // //         shrinkWrap: true,
// // //         itemCount: units.length,
// // //         separatorBuilder: (context, index) => DividerWidget(height: 18),
// // //         itemBuilder:
// // //             (context, index) => Padding(
// // //               padding: const EdgeInsets.symmetric(horizontal: 16),
// // //               child: Row(
// // //                 spacing: 20,
// // //                 children: [
// // //                   Expanded(
// // //                     flex: 2,
// // //                     child: Text(
// // //                       units[index].unitName,
// // //                       style: context.bodyMedium,
// // //                     ),
// // //                   ),
// // //                   Container(
// // //                     padding: EdgeInsets.symmetric(horizontal: 7, vertical: 2),
// // //                     decoration: BoxDecoration(
// // //                       borderRadius: BorderRadius.circular(8),
// // //                       // color: context.primaryColor.withOpacity(.1),
// // //                     ),
// // //                     child: Row(
// // //                       crossAxisAlignment: CrossAxisAlignment.center,
// // //                       mainAxisAlignment: MainAxisAlignment.center,
// // //                       children: [
// // //                         CustomIconWidget(
// // //                           icon: FontAwesomeIcons.folderTree,
// // //                           size: 12,
// // //                           color: context.primaryColor,
// // //                         ),
// // //                         SizedBox(width: 6),
// // //                         Text(
// // //                           units[index].unitType,
// // //                           style: context.xsSubLabelSmall.apply(
// // //                             color: context.primaryColor,
// // //                           ),
// // //                         ),
// // //                       ],
// // //                     ),
// // //                   ),
// // //                   Expanded(
// // //                     flex: 1,
// // //                     child: Row(
// // //                       spacing: 20,
// // //                       mainAxisAlignment: MainAxisAlignment.end,
// // //                       children: [
// // //                         CustomIconWidget(icon: FontAwesomeIcons.edit),

// // //                         CustomIconWidget(
// // //                           icon: FontAwesomeIcons.trashCan,
// // //                           color: context.errorColor,
// // //                         ),
// // //                       ],
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //       ),

// // //       floatingActionButton: CustomFloatingActionButton(
// // //         onPressed: () {
// // //           Get.bottomSheet(AddUnitGuideWidget(), isScrollControlled: true);
// // //         },
// // //         icon: AppIcons.add,
// // //       ),

// // //       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
// // //         context,
// // //       ),
// // //     );
// // //   }
// // // }
