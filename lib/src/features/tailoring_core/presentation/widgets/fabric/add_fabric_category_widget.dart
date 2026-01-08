import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/button_variant.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabric_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabric_category_controller.dart';

class AddFabricCategoryWidget extends StatelessWidget {
  final FabricCategoryEntity? fabricCategory;
  final bool isEditing;

  const AddFabricCategoryWidget({
    super.key,
    this.fabricCategory,
    this.isEditing = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
        color: context.background,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header with drag handle
          _buildHeader(context),
          // Content with smart scrolling
          _buildContent(),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        // Drag handle
        Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: context.outlineColor.withOpacity(0.4),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
        // Title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                isEditing ? "تعديل فئة القماش" : "إضافة فئة جديدة",
                style: context.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildContent() {
    return Flexible(
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _BuildForm(
            isEditing: isEditing,
            fabricCategory: fabricCategory,
          ),
        ),
      ),
    );
  }
}

class _BuildForm extends StatelessWidget {
  final bool isEditing;
  final FabricCategoryEntity? fabricCategory;
  final FabricCategoryController controller =
      Get.find<FabricCategoryController>();

  _BuildForm({required this.isEditing, this.fabricCategory});

  @override
  Widget build(BuildContext context) {
    final categoryName = (fabricCategory?.name ?? '').obs;
    final description = (fabricCategory?.note ?? '').obs;
    final isActive = (fabricCategory?.isDeleted != true).obs;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // اسم الفئة
        Obx(
          () => DSInputField(
            title: 'اسم الفئة *',
            hint: 'أدخل اسم الفئة',
            initialValue: categoryName.value,
            onChanged: (value) => categoryName.value = value,
          ),
        ),

        const SizedBox(height: 16),

        // الوصف
        Obx(
          () => DSInputField(
            title: 'الوصف',
            hint: 'أدخل وصفاً للفئة',
            initialValue: description.value,
            onChanged: (value) => description.value = value,
            maxLines: 3,
          ),
        ),

        const SizedBox(height: 16),

        // الحالة
        Obx(
          () => LabeledCheckbox(
            value: isActive.value,
            label: 'مفعلة',
            onChanged: (val) => isActive.value = val ?? false,
          ),
        ),

        const SizedBox(height: 24),

        // أزرار الحفظ
        Row(
          children: [
            Expanded(
              flex: 2,
              child: DSButton(
                onPressed:
                    () => _saveFabricCategory(
                      categoryName.value,
                      description.value,
                      isActive.value,
                    ),
                label: isEditing ? "تحديث" : "حفظ",
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: DSButton(
                variant: DSButtonVariant.secondary,
                onPressed: () => Get.back(),
                label: "إلغاء",
              ),
            ),
          ],
        ),
      ],
    );
  }

  bool _validateForm(String categoryNameValue) {
    if (categoryNameValue.trim().isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إدخال اسم الفئة',
      );
      return false;
    }

    return true;
  }

  Future<void> _saveFabricCategory(
    String categoryName,
    String description,
    bool isActive,
  ) async {
    if (!_validateForm(categoryName)) return;

    final fabricCategoryEntity = FabricCategoryEntity(
      id: isEditing ? fabricCategory!.id : null,
      name: categoryName.trim(),
      note: description.trim().isNotEmpty ? description.trim() : null,
      createdAt:
          isEditing ? fabricCategory!.createdAt : DateTime.now().toString(),
      createdBy:
          isEditing ? fabricCategory!.createdBy : 1, // استبدل بـ user id حقيقي
      updatedAt: isEditing ? DateTime.now().toString() : null,
      updatedBy: isEditing ? 1 : null, // استبدل بـ user id حقيقي
      deletedAt: isActive ? null : DateTime.now().toString(),
      isDeleted: !isActive,
    );

    final success = await controller.addOrUpdateFabricCategory(
      isEditing: isEditing,
      fabricCategory: fabricCategoryEntity,
    );

    if (success) {
      Get.back();
    }
  }
}
