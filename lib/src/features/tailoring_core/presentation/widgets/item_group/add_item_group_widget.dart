import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/button_variant.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';

class AddItemGroupWidget extends StatelessWidget {
  final ItemGroupEntity? itemGroup;
  final bool isEditing;

  const AddItemGroupWidget({super.key, this.itemGroup, this.isEditing = false});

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
                isEditing ? "تعديل المجموعة" : "إضافة مجموعة جديدة",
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
          child: _BuildForm(isEditing: isEditing, itemGroup: itemGroup),
        ),
      ),
    );
  }
}

class _BuildForm extends StatelessWidget {
  final bool isEditing;
  final ItemGroupEntity? itemGroup;
  final ItemGroupController controller = Get.find<ItemGroupController>();

  _BuildForm({required this.isEditing, this.itemGroup});

  @override
  Widget build(BuildContext context) {
    final groupName = (itemGroup?.name ?? '').obs;
    final description = (itemGroup?.note ?? '').obs;
    final RxString type = (itemGroup?.type.toString() ?? '').obs;
    final parentId = (itemGroup?.parent ?? 0).obs;
    final isActive = (itemGroup?.status ?? true).obs;

    // بيانات نموذجية - استبدلها ببيانات حقيقية من الـ controller
    final availableTypes = ['ملابس', 'أقمشة', 'إكسسوارات'];
    final parentGroups = [
      {'id': 0, 'name': 'لا يوجد'},
      {'id': 1, 'name': 'ملابس رجالية'},
      {'id': 2, 'name': 'ملابس نسائية'},
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // اسم المجموعة
        Obx(
          () => DSInputField(
            title: 'اسم المجموعة *',
            hint: 'أدخل اسم المجموعة',
            initialValue: groupName.value,
            onChanged: (value) => groupName.value = value,
          ),
        ),

        Row(
          children: [
            // النوع
            Expanded(
              flex: 1,
              child: Obx(
                () => CustomDropdown<String>(
                  items: availableTypes,
                  value: type.value.isEmpty ? '' : type.value,
                  onChanged: (value) => type.value = value ?? '',
                  itemBuilder: (item) => item,
                  title: 'النوع *',
                  hint: 'اختر النوع',
                ),
              ),
            ),

            const SizedBox(width: 10),

            // التصنيف الأب
            Expanded(
              flex: 1,
              child: Obx(
                () => CustomDropdown<String>(
                  items: parentGroups.map((e) => e['name'] as String).toList(),
                  value:
                      parentId.value == 0
                          ? null
                          : parentGroups.firstWhere(
                                (e) => e['id'] == parentId.value,
                              )['name']
                              as String,
                  onChanged: (value) {
                    if (value != null) {
                      final selected = parentGroups.firstWhere(
                        (e) => e['name'] == value,
                      );
                      parentId.value = selected['id'] as int;
                    }
                  },
                  itemBuilder: (item) => item,
                  title: 'التصنيف الأب',
                  hint: 'اختر التصنيف الأب',
                ),
              ),
            ),
          ],
        ),

        // باقي الحقول...
        Obx(
          () => DSInputField(
            title: 'الوصف',
            hint: 'أدخل وصفاً',
            initialValue: description.value,
            onChanged: (value) => description.value = value,
            maxLines: 3,
          ),
        ),

        const SizedBox(height: 10),

        Obx(
          () => LabeledCheckbox(
            value: isActive.value,
            label: 'الحالة',
            onChanged: (val) => isActive.value = val ?? false,
          ),
        ),

        const SizedBox(height: 16),

        // أزرار الحفظ
        Row(
          children: [
            Expanded(
              flex: 2,
              child: DSButton(
                onPressed:
                    () => _saveItemGroup(
                      groupName.value,
                      description.value,
                      type.value,
                      parentId.value,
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

  bool _validateForm(String groupNameValue) {
    if (groupNameValue.trim().isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إدخال اسم المجموعة',
      );
      return false;
    }

    return true;
  }

  Future<void> _saveItemGroup(
    String groupName,
    String description,
    String type,
    int parentId,

    bool isActive,
  ) async {
    if (!_validateForm(groupName)) return;

    final itemGroupEntity = ItemGroupEntity(
      id: isEditing ? itemGroup!.id : null,
      name: groupName.trim(),
      note: description.trim(),
      status: isActive,
      createdAt: isEditing ? itemGroup!.createdAt : DateTime.now().toString(),
      updatedAt: isEditing ? DateTime.now().toString() : "",
    );

    final success = await controller.addOrUpdateItemGroup(
      isEditing: isEditing,
      itemGroup: itemGroupEntity,
    );

    if (success) {
      Get.back();
    }
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/enums/button_variant.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';

// class AddItemGroupWidget extends StatelessWidget {
//   final ItemGroupEntity? itemGroup;
//   final bool isEditing;

//   const AddItemGroupWidget({super.key, this.itemGroup, this.isEditing = false});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.85,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(12),
//           topRight: Radius.circular(12),
//         ),
//         color: context.background,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Header with drag handle
//           _buildHeader(context),
//           // Content with smart scrolling
//           _buildContent(),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeader(BuildContext context) {
//     return Column(
//       children: [
//         const SizedBox(height: 12),
//         // Drag handle
//         Container(
//           width: 40,
//           height: 4,
//           decoration: BoxDecoration(
//             color: context.outlineColor.withOpacity(0.4),
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         const SizedBox(height: 16),
//         // Title
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Row(
//             children: [
//               Text(
//                 isEditing ? "تعديل المجموعة" : "إضافة مجموعة جديدة",
//                 style: context.titleMedium?.copyWith(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//       ],
//     );
//   }

//   Widget _buildContent() {
//     return Flexible(
//       child: SingleChildScrollView(
//         physics: const ClampingScrollPhysics(),
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Padding(
//           padding: const EdgeInsets.only(bottom: 16),
//           child: _BuildForm(isEditing: isEditing, itemGroup: itemGroup),
//         ),
//       ),
//     );
//   }
// }

// class _BuildForm extends StatelessWidget {
//   final bool isEditing;
//   final ItemGroupEntity? itemGroup;
//   final ItemGroupController controller = Get.find<ItemGroupController>();

//   _BuildForm({required this.isEditing, this.itemGroup});

//   @override
//   Widget build(BuildContext context) {
//     // استخدام Rx فقط للحقول التي تحتاج تفاعل فوري
//     final groupName = (itemGroup?.name ?? '').obs;
//     final description = (itemGroup?.note ?? '').obs;
//     final isActive = (itemGroup?.status ?? true).obs;

//     // دالة التحقق من الصحة
//     bool _validateForm(String groupNameValue) {
//       if (groupNameValue.trim().isEmpty) {
//         MessageServiceProvider.snackBar(
//           toastType: ToastType.error,
//           message: 'يرجى إدخال اسم المجموعة',
//         );
//         return false;
//       }

//       return true;
//     }

//     // دالة الحفظ
//     Future<void> _saveItemGroup(
//       String groupName,
//       String description,
//       bool isActive,
//     ) async {
//       if (!_validateForm(groupName)) return;

//       final itemGroupEntity = ItemGroupEntity(
//         id: isEditing ? itemGroup!.id : null,
//         name: groupName.trim(),
//         note: description.trim(),
//         status: isActive,
//         createdAt: isEditing ? itemGroup!.createdAt : DateTime.now().toString(),
//         updatedAt: isEditing ? DateTime.now().toString() : "",
//       );

//       final success = await controller.addOrUpdateItemGroup(
//         isEditing: isEditing,
//         itemGroup: itemGroupEntity,
//       );

//       if (success) {
//         Get.back();
//       }
//     }

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // اسم المجموعة
//         Obx(
//           () => DSInputField(
//             title: 'اسم المجموعة',
//             hint: 'أدخل اسم المجموعة',
//             initialValue: groupName.value,
//             onChanged: (value) => groupName.value = value,
//           ),
//         ),

//         const SizedBox(height: 16),

//         // الوصف
//         Obx(
//           () => DSInputField(
//             title: 'الوصف (اختياري)',
//             hint: 'أدخل وصف للمجموعة',
//             initialValue: description.value,
//             onChanged: (value) => description.value = value,
//             maxLines: 3,
//           ),
//         ),

//         const SizedBox(height: 10),

//         // الحالة
//         Obx(
//           () => LabeledCheckbox(
//             value: isActive.value,
//             label: 'الحالة',
//             onChanged: (val) => isActive.value = val ?? false,
//           ),
//         ),
//         const SizedBox(height: 16),

//         // أزرار الحفظ والإلغاء
//         Row(
//           children: [
//             Expanded(
//               flex: 2,
//               child: DSButton(
//                 onPressed:
//                     () => _saveItemGroup(
//                       groupName.value,
//                       description.value,
//                       isActive.value,
//                     ),
//                 label: isEditing ? "تحديث" : "حفظ",
//               ),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: DSButton(
//                 variant: DSButtonVariant.secondary,
//                 onPressed: () => Get.back(),
//                 label: "إلغاء",
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//       ],
//     );
//   }
// }
