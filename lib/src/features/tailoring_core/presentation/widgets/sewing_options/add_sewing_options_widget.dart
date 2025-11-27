import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/button_variant.dart';
import 'package:tailoring/src/core/enums/input_type.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/sewing_options/sewing_options_controller.dart';

class AddSewingOptionsWidget extends StatelessWidget {
  final SewingOptionEntity? sewingOption;
  final bool isEditing;

  const AddSewingOptionsWidget({
    super.key,
    this.sewingOption,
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
                isEditing ? "تعديل الخيار" : "إضافة خيار جديد",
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
          child: _BuildForm(isEditing: isEditing, sewingOption: sewingOption),
        ),
      ),
    );
  }
}

class _BuildForm extends StatelessWidget {
  final bool isEditing;
  final SewingOptionEntity? sewingOption;
  final SewingOptionsController controller =
      Get.find<SewingOptionsController>();

  _BuildForm({required this.isEditing, this.sewingOption});

  // دالة التحقق من الصحة
  bool _validateForm(String nameValue) {
    if (nameValue.trim().isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إدخال اسم الخيار',
      );
      return false;
    }
    return true;
  }

  // دالة الحفظ
  Future<void> _saveSewingOption(
    String name,
    String notes,
    bool isActive,
  ) async {
    if (!_validateForm(name)) return;

    final sewingOptionEntity = SewingOptionEntity(
      id: isEditing ? sewingOption!.id : null,
      optionName: name.trim(),
      notes: notes.trim(),
      status: isActive,
      createdAt:
          isEditing ? sewingOption!.createdAt : DateTime.now().toString(),
      updatedAt: isEditing ? DateTime.now().toString() : "",
    );

    final success = await controller.addOrUpdateSewingOption(
      isEditing: isEditing,
      sewingOption: sewingOptionEntity,
    );

    if (success) {
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    // استخدام Rx فقط للحقول التي تحتاج تفاعل فوري
    final name = (sewingOption?.optionName ?? '').obs;
    final notes = (sewingOption?.notes ?? '').obs;
    final isActive = (sewingOption?.status ?? true).obs;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // اسم الخيار
        Obx(
          () => DSInputField(
            title: 'اسم الخيار',
            hint: 'أدخل اسم الخيار',
            initialValue: name.value,
            onChanged: (value) => name.value = value,
          ),
        ),

        // ملاحظات
        Obx(
          () => DSInputField(
            title: 'ملاحظات',
            hint: 'أدخل الملاحظات',
            initialValue: notes.value,
            onChanged: (value) => notes.value = value,
            maxLines: 2,
          ),
        ),
        const SizedBox(height: 16),

        // الحالة
        Obx(
          () => LabeledCheckbox(
            value: isActive.value,
            label: 'الحالة',
            onChanged: (val) => isActive.value = val ?? false,
          ),
        ),
        const SizedBox(height: 24),

        // أزرار الحفظ والإلغاء
        Row(
          children: [
            Expanded(
              flex: 2,
              child: DSButton(
                onPressed:
                    () => _saveSewingOption(
                      name.value,
                      notes.value,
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
        const SizedBox(height: 8),
      ],
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';

// class AddSewingOptionsWidget extends StatelessWidget {
//   const AddSewingOptionsWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(8),
//           topRight: Radius.circular(8),
//         ),
//         color: context.background,
//       ),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SizedBox(height: 12),
//             Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: context.outlineColor,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             SizedBox(height: 16),

//             DSInputField(title: 'اسم الخيار', hint: 'أدخل اسم الخيار'),
//             DSInputField(title: 'ملاحظات', hint: "", maxLines: 2),

//             SizedBox(height: 16),

//             /// 🔘 الحالة
//             LabeledCheckbox(value: true, label: 'الحالة', onChanged: (val) {}),

//             SizedBox(height: 16),
//             CustomButton(onPressed: () {}, text: "حفظ"),
//             SizedBox(height: 24),
//           ],
//         ),
//       ),
//     );
//   }
// }
