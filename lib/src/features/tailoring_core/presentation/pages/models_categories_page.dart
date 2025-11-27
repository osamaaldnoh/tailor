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
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/models_categories/add_model_category_widget.dart';

class ModelsCategoriesPage extends StatelessWidget {
  const ModelsCategoriesPage({super.key});

  void _openAddModelCategory() {
    Get.bottomSheet(
      const AddModelCategoryWidget(isEditing: false),
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBarWidget(title: "تصنيف الموديلات"),
      body: GetBuilder<ModelCategoriesController>(
        builder: (controller) {
          // عرض loading بسيط
          if (controller.isLoading) {
            return const Center(child: DSLoadingIndicator());
          }

          // عرض حالة فارغة
          if (controller.modelCategories.isEmpty) {
            return const EmptyWidget(
              imageName: AssetConstants.add,
              label: "اضغط لإضافة تصنيف جديد",
            );
          }

          // عرض القائمة
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12),
            separatorBuilder:
                (context, index) => const DividerWidget(height: 18),
            itemCount: controller.modelCategories.length,
            itemBuilder: (context, index) {
              final modelCategory = controller.modelCategories[index];
              return _SimpleModelCategoryItem(modelCategory: modelCategory);
            },
          );
        },
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddModelCategory,
        icon: AppIcons.add,
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
    );
  }
}

class _SimpleModelCategoryItem extends StatelessWidget {
  final ModelCategoryEntity modelCategory;

  const _SimpleModelCategoryItem({required this.modelCategory});

  void _openEditModelCategory() {
    Get.bottomSheet(
      AddModelCategoryWidget(isEditing: true, modelCategory: modelCategory),
      isScrollControlled: true,
    );
  }

  void _deleteModelCategory() {
    final controller = Get.find<ModelCategoriesController>();
    MessageServiceProvider.deleteDialog(
      message: "هل أنت متأكد من حذف ${modelCategory.mcName}؟",

      onConfirm: () {
        controller.deleteModelCategory(modelCategory.id!);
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
            child: Text(modelCategory.mcName, style: context.bodyMedium),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: _openEditModelCategory,
                  child: CustomIconWidget(
                    icon: FontAwesomeIcons.edit,
                    color: context.primaryColor,
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: _deleteModelCategory,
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
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/widgets/models_categories/add_model_category_widget.dart';

// class ModelsCategoriesPage extends StatelessWidget {
//   ModelsCategoriesPage({super.key});

//   final List<ModelCategoryEntity> modelCategories = [
//     ModelCategoryEntity(
//       mcName: "موديل الرقبة",
//       status: true,
//       createdAt: "2025-02-12",
//     ),
//     ModelCategoryEntity(
//       mcName: "موديل الجبزور",
//       status: true,
//       createdAt: "2025-03-01",
//     ),
//     ModelCategoryEntity(
//       mcName: "موديل جيب الصدر",
//       status: true,
//       createdAt: "2025-07-04",
//     ),
//     ModelCategoryEntity(
//       mcName: "موديل الجيب الجانبي",
//       status: false,
//       createdAt: "2025-30-08",
//     ),
//     ModelCategoryEntity(
//       mcName: "حشو الجبزور",
//       status: true,
//       createdAt: "2025-20-11",
//     ),
//     ModelCategoryEntity(
//       mcName: "التطريز",
//       status: true,
//       createdAt: "2025-19-09",
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: customAppBarWidget(title: "تصنيف الموديلات"),
//       body: ListView.separated(
//         padding: EdgeInsets.symmetric(vertical: 12),
//         shrinkWrap: true,
//         itemCount: modelCategories.length,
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
//                       modelCategories[index].mcName,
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
//           Get.bottomSheet(AddModelCategoryWidget(), isScrollControlled: true);
//         },
//         icon: AppIcons.add,
//       ),

//       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
//         context,
//       ),
//     );
//   }
// }
