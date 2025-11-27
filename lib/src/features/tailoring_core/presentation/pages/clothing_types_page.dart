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
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/core/widgets/indicators/ds_loading_indicator.dart';
import 'package:tailoring/src/core/widgets/indicators/empty_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/clothing_type_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/clothing_types/clothing_types_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/clothing_types/add_clothing_types_widget.dart';

class ClothingTypesPage extends StatelessWidget {
  const ClothingTypesPage({super.key});

  void _openAddClothingType() {
    Get.bottomSheet(
      const AddClothingTypesWidget(isEditing: false),
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBarWidget(title: "أنواع الثياب"),
      body: GetBuilder<ClothingTypesController>(
        builder: (controller) {
          // عرض loading بسيط
          if (controller.isLoading) {
            return const Center(child: DSLoadingIndicator());
          }

          // عرض حالة فارغة
          if (controller.clothingTypes.isEmpty) {
            return const EmptyWidget(
              imageName: AssetConstants.add,
              label: "اضغط لإضافة نوع جديد",
            );
          }

          // عرض القائمة
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12),
            separatorBuilder:
                (context, index) => const DividerWidget(height: 18),
            itemCount: controller.clothingTypes.length,
            itemBuilder: (context, index) {
              final clothingType = controller.clothingTypes[index];
              return _SimpleClothingTypeItem(clothingType: clothingType);
            },
          );
        },
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddClothingType,
        icon: AppIcons.add,
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
    );
  }
}

class _SimpleClothingTypeItem extends StatelessWidget {
  final ClothingTypeEntity clothingType;

  const _SimpleClothingTypeItem({required this.clothingType});

  void _openEditClothingType() {
    Get.bottomSheet(
      AddClothingTypesWidget(isEditing: true, clothingType: clothingType),
      isScrollControlled: true,
    );
  }

  void _deleteClothingType() {
    final controller = Get.find<ClothingTypesController>();
    Get.defaultDialog(
      title: "حذف النوع",
      middleText: "هل أنت متأكد من حذف ${clothingType.typeName}؟",
      textConfirm: "نعم",
      textCancel: "لا",
      onConfirm: () {
        controller.deleteClothingType(clothingType.id!);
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
            child: Text(clothingType.typeName, style: context.bodyMedium),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: _openEditClothingType,
                  child: CustomIconWidget(
                    icon: FontAwesomeIcons.edit,
                    color: context.primaryColor,
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: _deleteClothingType,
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
// import 'package:tailoring/src/core/constants/constants.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/utils/direction_utils.dart';
// import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// import 'package:tailoring/src/core/widgets/divider_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/clothing_type_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/widgets/clothing_types/add_clothing_types_widget.dart';

// class ClothingTypesPage extends StatelessWidget {
//   ClothingTypesPage({super.key});

//   final List<ClothingTypeEntity> units = [
//     ClothingTypeEntity(
//       typeName: "ثوب حجازي",
//       status: true,
//       createdAt: "2024-01-01",
//     ),

//     ClothingTypeEntity(
//       typeName: "ثوب خليجي",
//       status: true,
//       createdAt: "2024-02-01",
//     ),
//     ClothingTypeEntity(
//       typeName: "ثوب سعودي",
//       status: false,
//       createdAt: "2024-03-01",
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: customAppBarWidget(title: "أنواع الثياب"),
//       body: ListView.separated(
//         padding: EdgeInsets.symmetric(vertical: 12),
//         shrinkWrap: true,
//         itemCount: units.length,
//         separatorBuilder: (context, index) => DividerWidget(height: 18),
//         itemBuilder:
//             (context, index) => Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Row(
//                 spacing: 20,
//                 children: [
//                   Expanded(
//                     flex: 2,
//                     child: Text(
//                       units[index].typeName,
//                       style: context.bodyMedium,
//                     ),
//                   ),

//                   Expanded(
//                     flex: 1,
//                     child: Row(
//                       spacing: 20,
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         CustomIconWidget(icon: FontAwesomeIcons.edit),

//                         CustomIconWidget(
//                           icon: FontAwesomeIcons.trashCan,
//                           color: context.errorColor,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//       ),

//       floatingActionButton: CustomFloatingActionButton(
//         onPressed: () {
//           Get.bottomSheet(AddClothingTypesWidget(), isScrollControlled: true);
//         },
//         icon: AppIcons.add,
//       ),

//       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
//         context,
//       ),
//     );
//   }
// }
