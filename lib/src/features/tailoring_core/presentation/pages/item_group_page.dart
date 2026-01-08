import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/asset_constants.dart';
import 'package:tailoring/src/core/constants/constants.dart';
import 'package:tailoring/src/core/enums/item_group_type.dart';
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
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/item_group/add_item_group_widget.dart';

class ItemGroupsPage extends StatelessWidget {
  const ItemGroupsPage({super.key});

  void _openAddItemGroup() {
    Get.bottomSheet(
      const AddItemGroupWidget(isEditing: false),
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBarWidget(title: "مجموعات الأصناف"),
      body: GetBuilder<ItemGroupController>(
        builder: (controller) {
          // عرض loading بسيط
          if (controller.isLoading) {
            return const Center(child: DSLoadingIndicator());
          }

          // عرض حالة فارغة
          if (controller.itemGroups.isEmpty) {
            return const EmptyWidget(
              imageName: AssetConstants.add,
              label: "اضغط لإضافة مجموعة جديدة",
            );
          }

          // عرض القائمة
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12),
            separatorBuilder:
                (context, index) => const DividerWidget(height: 18),
            itemCount: controller.itemGroups.length,
            itemBuilder: (context, index) {
              final itemGroup = controller.itemGroups[index];
              return _SimpleItemGroupItem(itemGroup: itemGroup);
            },
          );
        },
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddItemGroup,
        icon: AppIcons.add,
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
    );
  }
}

class _SimpleItemGroupItem extends StatelessWidget {
  final ItemGroupEntity itemGroup;

  _SimpleItemGroupItem({required this.itemGroup});
  final controller = Get.find<ItemGroupController>();

  void _openEditItemGroup() {
    Get.bottomSheet(
      AddItemGroupWidget(isEditing: true, itemGroup: itemGroup),
      isScrollControlled: true,
    );
  }

  void _deleteItemGroup() {
    MessageServiceProvider.deleteDialog(
      message: "هل أنت متأكد من حذف ${itemGroup.name}؟",
      onConfirm: () {
        controller.deleteItemGroup(itemGroup.id!);
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMain = ItemGroupTypeUtils.toBool(
      ItemGroupTypeUtils.fromCode(itemGroup.type ?? 0),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(itemGroup.name, style: context.bodyMedium),
          ),
          !isMain
              ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                child: Row(
                  children: [
                    CustomIconWidget(
                      icon: FontAwesomeIcons.folderTree,
                      size: 12,
                      color: context.primaryColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      controller.findById(itemGroup.parent ?? 0).name,
                      style: context.bodySmall?.copyWith(
                        color: context.primaryColor,
                      ),
                    ),
                  ],
                ),
              )
              : const SizedBox(),

          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: _openEditItemGroup,
                  child: CustomIconWidget(
                    icon: FontAwesomeIcons.edit,
                    color: context.primaryColor,
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: _deleteItemGroup,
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
