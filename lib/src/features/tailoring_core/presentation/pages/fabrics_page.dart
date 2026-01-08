import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_icons.dart';
import 'package:tailoring/src/core/constants/asset_constants.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/utils/direction_utils.dart';
import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/core/widgets/indicators/ds_loading_indicator.dart';
import 'package:tailoring/src/core/widgets/indicators/empty_widget.dart';
import 'package:tailoring/src/core/widgets/media/custom_image.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabrics_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabrics_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabric_category_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/fabric/add_fabric_widget.dart';

class FabricsPage extends StatelessWidget {
  const FabricsPage({super.key});

  void _openAddFabric() {
    Get.bottomSheet(
      const AddFabricWidget(isEditing: false),
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    // تحميل فئات الأقمشة مسبقاً
    final categoriesController = Get.find<FabricCategoryController>();

    return Scaffold(
      appBar: customAppBarWidget(title: "الأقمشة"),
      body: GetBuilder<FabricsController>(
        builder: (controller) {
          // عرض loading بسيط
          if (controller.isLoading) {
            return const Center(child: DSLoadingIndicator());
          }

          // عرض حالة فارغة
          if (controller.fabrics.isEmpty) {
            return const EmptyWidget(
              imageName: AssetConstants.add,
              label: "لا توجد أقمشة، ابدأ بإضافة قماش جديد",
            );
          }

          // عرض القائمة
          return ListView.separated(
            separatorBuilder: (_, __) => const DividerWidget(height: 18),
            itemCount: controller.fabrics.length,
            itemBuilder: (context, index) {
              final fabric = controller.fabrics[index];
              return _SimpleFabricItem(
                fabric: fabric,
                categoriesController: categoriesController,
              );
            },
          );
        },
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddFabric,
        icon: AppIcons.add,
      ),
    );
  }
}

class _SimpleFabricItem extends StatelessWidget {
  final FabricsEntity fabric;
  final FabricCategoryController categoriesController;

  const _SimpleFabricItem({
    required this.fabric,
    required this.categoriesController,
  });

  void _openEditFabric() {
    Get.bottomSheet(
      AddFabricWidget(isEditing: true, fabric: fabric),
      isScrollControlled: true,
    );
  }

  void _deleteFabric() {
    final controller = Get.find<FabricsController>();
    Get.defaultDialog(
      title: "حذف القماش",
      middleText: "هل أنت متأكد من حذف ${fabric.fabricName}؟",
      textConfirm: "نعم",
      textCancel: "لا",
      onConfirm: () {
        controller.deleteFabric(fabric.id!);
        Get.back();
      },
    );
  }

  // الحصول على اسم الفئة من الـ ID
  String _getCategoryName(int? categoryId) {
    if (categoryId == null) return 'غير محدد';
    try {
      final category = categoriesController.findById(categoryId);
      return category.name;
    } catch (e) {
      return 'غير محدد';
    }
  }

  // عرض الألوان كمستطيلات صغيرة
  Widget _buildColorsIndicator() {
    return Row(
      children:
          fabric.colors.take(3).map((color) {
            return Container(
              width: 16,
              height: 16,
              margin: const EdgeInsets.only(left: 2),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.grey.shade300),
              ),
            );
          }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categoryName = _getCategoryName(fabric.fabricCategoryId);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // صورة القماش
          CustomImage(width: 70, height: 70, imageMemory: fabric.image),
          const SizedBox(width: 12),

          // معلومات القماش
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            fabric.fabricName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            fabric.fabricCode,
                            style: context.bodySmall?.copyWith(
                              color: context.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: _openEditFabric,
                          child: CustomIconWidget(
                            icon: FontAwesomeIcons.edit,
                            color: context.primaryColor,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 16),
                        GestureDetector(
                          onTap: _deleteFabric,
                          child: CustomIconWidget(
                            icon: FontAwesomeIcons.trashCan,
                            size: 18,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // فئة القماش
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: context.outlineColor,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            color: context.primaryColor,
                            FontAwesomeIcons.layerGroup,
                            size: 12,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            categoryName,
                            style: context.xsSubLabelSmall.apply(
                              color: context.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // الألوان
                    if (fabric.colors.isNotEmpty)
                      Row(
                        children: [
                          _buildColorsIndicator(),
                          if (fabric.colors.length > 3)
                            Container(
                              margin: const EdgeInsets.only(left: 4),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: context.primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '+${fabric.colors.length - 3}',
                                style: context.xsSubLabelSmall.copyWith(
                                  color: context.primaryColor,
                                ),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
