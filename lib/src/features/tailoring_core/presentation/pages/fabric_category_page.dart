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
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabric_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabric_category_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/fabric/add_fabric_category_widget.dart';

class FabricCategoriesPage extends StatelessWidget {
  const FabricCategoriesPage({super.key});

  void _openAddFabricCategory() {
    Get.bottomSheet(
      const AddFabricCategoryWidget(isEditing: false),
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBarWidget(title: "فئات الأقمشة"),
      body: GetBuilder<FabricCategoryController>(
        builder: (controller) {
          // عرض loading بسيط
          if (controller.isLoading) {
            return const Center(child: DSLoadingIndicator());
          }

          // عرض حالة فارغة
          if (controller.fabricCategories.isEmpty) {
            return const EmptyWidget(
              imageName: AssetConstants.add,
              label: "لا توجد فئات أقمشة، ابدأ بإضافة فئة جديدة",
            );
          }

          // عرض القائمة
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12),
            separatorBuilder:
                (context, index) => const DividerWidget(height: 18),
            itemCount: controller.fabricCategories.length,
            itemBuilder: (context, index) {
              final fabricCategory = controller.fabricCategories[index];
              return _SimpleFabricCategoryItem(fabricCategory: fabricCategory);
            },
          );
        },
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddFabricCategory,
        icon: AppIcons.add,
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
    );
  }
}

class _SimpleFabricCategoryItem extends StatelessWidget {
  final FabricCategoryEntity fabricCategory;

  const _SimpleFabricCategoryItem({required this.fabricCategory});

  void _openEditFabricCategory() {
    Get.bottomSheet(
      AddFabricCategoryWidget(isEditing: true, fabricCategory: fabricCategory),
      isScrollControlled: true,
    );
  }

  void _deleteFabricCategory() {
    final controller = Get.find<FabricCategoryController>();

    MessageServiceProvider.deleteDialog(
      message: "هل أنت متأكد من حذف فئة '${fabricCategory.name}'؟",
      onConfirm: () {
        controller.deleteFabricCategory(fabricCategory.id!);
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(fabricCategory.name, style: context.bodyMedium),
                if (fabricCategory.note != null &&
                    fabricCategory.note!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      fabricCategory.note!,
                      style: context.bodySmall?.copyWith(
                        color: context.outlineColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: context.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  icon: FontAwesomeIcons.layerGroup,
                  size: 12,
                  color: context.primaryColor,
                ),
                const SizedBox(width: 4),
                Text(
                  "فئة",
                  style: context.bodySmall?.copyWith(
                    color: context.primaryColor,
                  ),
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
                  onTap: _openEditFabricCategory,
                  child: CustomIconWidget(
                    icon: FontAwesomeIcons.edit,
                    color: context.primaryColor,
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: _deleteFabricCategory,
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
