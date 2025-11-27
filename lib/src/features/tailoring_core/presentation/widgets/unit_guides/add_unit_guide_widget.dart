import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/button_variant.dart';
import 'package:tailoring/src/core/enums/input_type.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';

class AddUnitGuideWidget extends StatelessWidget {
  final UnitGuideEntity? unitGuide;
  final bool isEditing;

  const AddUnitGuideWidget({super.key, this.unitGuide, this.isEditing = false});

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
                isEditing ? "تعديل الوحدة" : "إضافة وحدة جديدة",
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
          child: _BuildForm(isEditing: isEditing, unitGuide: unitGuide),
        ),
      ),
    );
  }
}

class _BuildForm extends StatelessWidget {
  final bool isEditing;
  final UnitGuideEntity? unitGuide;
  final UnitGuidesController controller = Get.find<UnitGuidesController>();

  _BuildForm({required this.isEditing, this.unitGuide});

  @override
  Widget build(BuildContext context) {
    // استخدام Rx فقط للحقول التي تحتاج تفاعل فوري
    final name = (unitGuide?.unitName ?? '').obs;
    // final conversionFactor = (unitGuide?.conversionFactor.toString() ?? '').obs;
    // final selectedType = (unitGuide?.unitType ?? 'وحدة رئيسية').obs;
    final isActive = (unitGuide?.status ?? true).obs;

    // دالة التحقق من الصحة - خارج دالة build
    bool _validateForm(String nameValue) {
      if (nameValue.trim().isEmpty) {
        MessageServiceProvider.snackBar(
          toastType: ToastType.error,
          message: 'يرجى إدخال اسم الوحدة',
        );
        return false;
      }

      // if (factorValue.trim().isEmpty) {
      //   MessageServiceProvider.snackBar(
      //     toastType: ToastType.error,
      //     message: 'يرجى إدخال معامل التحويل',
      //   );
      //   return false;
      // }

      // final factor = double.tryParse(factorValue);
      // if (factor == null || factor <= 0) {
      //   MessageServiceProvider.snackBar(
      //     toastType: ToastType.error,
      //     message: 'يرجى إدخال معامل تحويل صحيح',
      //   );
      //   return false;
      // }

      return true;
    }

    // دالة الحفظ - خارج دالة build
    Future<void> _saveUnitGuide(
      String name,
      // String conversionFactor,
      // String selectedType,
      bool isActive,
    ) async {
      if (!_validateForm(name)) return;

      final unitGuideEntity = UnitGuideEntity(
        id: isEditing ? unitGuide!.id : null,
        unitName: name.trim(),
        // unitType: selectedType,
        // conversionFactor: double.parse(conversionFactor),
        status: isActive,
        createdAt: isEditing ? unitGuide!.createdAt : DateTime.now().toString(),
        updatedAt: isEditing ? DateTime.now().toString() : "",
      );

      final success = await controller.addOrUpdateUnitGuide(
        isEditing: isEditing,
        unitGuide: unitGuideEntity,
      );

      if (success) {
        Get.back();
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // اسم الوحدة
        Obx(
          () => DSInputField(
            title: 'اسم الوحدة',
            hint: 'أدخل اسم الوحدة',
            initialValue: name.value,
            onChanged: (value) => name.value = value,
          ),
        ),

        const SizedBox(height: 10),

        // الحالة
        Obx(
          () => LabeledCheckbox(
            value: isActive.value,
            label: 'الحالة',
            onChanged: (val) => isActive.value = val ?? false,
          ),
        ),
        const SizedBox(height: 16),

        // أزرار الحفظ والإلغاء
        Row(
          children: [
            Expanded(
              flex: 2,
              child: DSButton(
                onPressed:
                    () => _saveUnitGuide(
                      name.value,
                      // conversionFactor.value,
                      // selectedType.value,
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
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/enums/button_variant.dart';
// import 'package:tailoring/src/core/enums/input_type.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';

// class AddUnitGuideWidget extends StatelessWidget {
//   final UnitGuideEntity? unitGuide;
//   final bool isEditing;

//   const AddUnitGuideWidget({super.key, this.unitGuide, this.isEditing = false});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       constraints: BoxConstraints(
//         maxHeight:
//             MediaQuery.of(context).size.height *
//             0.85, // أقصى ارتفاع 85% من الشاشة
//       ),
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(8),
//           topRight: Radius.circular(8),
//         ),
//         color: context.background,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(height: 12),
//           // مقبض السحب
//           Container(
//             width: 40,
//             height: 4,
//             decoration: BoxDecoration(
//               color: context.outlineColor,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           const SizedBox(height: 16),
//           // المحتوى مع Scroll قابل للتمدد
//           Flexible(
//             child: SingleChildScrollView(
//               physics: const ClampingScrollPhysics(), // منع التمرير الزائد
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Padding(
//                 padding: EdgeInsets.only(bottom: 16),
//                 child: _BuildForm(isEditing: isEditing, unitGuide: unitGuide),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _BuildForm extends StatelessWidget {
//   final bool isEditing;
//   final UnitGuideEntity? unitGuide;
//   final UnitGuidesController controller = Get.find<UnitGuidesController>();

//   _BuildForm({required this.isEditing, this.unitGuide});

//   @override
//   Widget build(BuildContext context) {
//     // متغيرات بسيطة - لا حاجة لـ Rx
//     String name = unitGuide?.unitName ?? '';
//     String conversionFactor =
//         unitGuide?.conversionFactor.toString() ?? ''; // فارغ بدلاً من '1.0'
//     String selectedType = unitGuide?.unitType ?? 'وحدة رئيسية';
//     final isActive = (unitGuide?.status ?? true).obs;

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         // اسم الوحدة
//         DSInputField(
//           title: 'اسم الوحدة',
//           hint: 'أدخل اسم الوحدة',
//           initialValue: name,
//           onChanged: (value) => name = value,
//         ),
//         const SizedBox(height: 16),

//         // نوع الوحدة ومعامل التحويل
//         Row(
//           children: [
//             Expanded(
//               child: CustomDropdown<String>(
//                 items: const ['وحدة رئيسية', 'وحدة قياس'],
//                 value: selectedType,
//                 onChanged: (value) => selectedType = value!,
//                 itemBuilder: (item) => item,
//                 title: 'نوع الوحدة',
//                 hint: 'اختر نوع الوحدة',
//               ),
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: DSInputField(
//                 title: 'معامل التحويل *', // إضافة نجمة للإشارة أنه إجباري
//                 hint: 'أدخل معامل التحويل',
//                 initialValue: conversionFactor,
//                 onChanged: (value) => conversionFactor = value,
//                 type: DSInputType.number,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),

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
//                     () => _saveUnitGuide(
//                       context,
//                       name,
//                       conversionFactor,
//                       selectedType,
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
//         const SizedBox(height: 8), // مسافة إضافية في الأسفل
//       ],
//     );
//   }

//   Future<void> _saveUnitGuide(
//     BuildContext context,
//     String name,
//     String conversionFactor,
//     String selectedType,
//     bool isActive,
//   ) async {
//     // التحقق من صحة البيانات - اسم الوحدة
//     if (name.trim().isEmpty) {
//       MessageServiceProvider.snackBar(
//         toastType: ToastType.error,
//         message: 'يرجى إدخال اسم الوحدة',
//       );
//       return;
//     }

//     // التحقق من صحة البيانات - معامل التحويل (إجباري الآن)
//     if (conversionFactor.trim().isEmpty) {
//       MessageServiceProvider.snackBar(
//         toastType: ToastType.error,
//         message: 'يرجى إدخال معامل التحويل',
//       );
//       return;
//     }

//     final factor = double.tryParse(conversionFactor);
//     if (factor == null || factor <= 0) {
//       MessageServiceProvider.snackBar(
//         toastType: ToastType.error,
//         message: 'يرجى إدخال معامل تحويل صحيح',
//       );
//       return;
//     }

//     final unitGuideEntity = UnitGuideEntity(
//       id: isEditing ? unitGuide!.id : 0,
//       unitName: name.trim(),
//       unitType: selectedType,
//       conversionFactor: factor,
//       status: isActive,
//       createdAt: DateTime.now().toString(),
//     );

//     await controller.addOrUpdateUnitGuide(
//       isEditing: isEditing,
//       unitGuide: unitGuideEntity,
//     );
//   }
// }

// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/core/enums/button_variant.dart';
// // import 'package:tailoring/src/core/enums/input_type.dart';
// // import 'package:tailoring/src/core/enums/status.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';

// // class AddUnitGuideWidget extends StatelessWidget {
// //   final UnitGuideEntity? unitGuide;
// //   final bool isEditing;

// //   const AddUnitGuideWidget({super.key, this.unitGuide, this.isEditing = false});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         borderRadius: const BorderRadius.only(
// //           topLeft: Radius.circular(8),
// //           topRight: Radius.circular(8),
// //         ),
// //         color: context.background,
// //       ),
// //       child: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             const SizedBox(height: 12),
// //             Container(
// //               width: 40,
// //               height: 4,
// //               decoration: BoxDecoration(
// //                 color: context.outlineColor,
// //                 borderRadius: BorderRadius.circular(2),
// //               ),
// //             ),
// //             const SizedBox(height: 16),
// //             _BuildForm(isEditing: isEditing, unitGuide: unitGuide),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class _BuildForm extends StatelessWidget {
// //   final bool isEditing;
// //   final UnitGuideEntity? unitGuide;

// //   _BuildForm({required this.isEditing, this.unitGuide});
// //   final UnitGuidesController controller = Get.find<UnitGuidesController>();

// //   @override
// //   Widget build(BuildContext context) {
// //     // استخدام Rx للحقول التفاعلية فقط
// //     final name = (unitGuide?.unitName ?? '').obs;
// //     final type = (unitGuide?.unitType ?? '').obs;
// //     final conversionFactor =
// //         (unitGuide?.conversionFactor.toString() ?? '1.0').obs;
// //     final isActive = (unitGuide?.status ?? true).obs;

// //     void saveUnitGuide() async {
// //       if (name.value.trim().isEmpty) {
// //         MessageServiceProvider.snackBar(
// //           toastType: ToastType.error,
// //           message: 'يرجى إدخال اسم الوحدة',
// //         );
// //         return;
// //       }

// //       if (type.value.trim().isEmpty) {
// //         MessageServiceProvider.snackBar(
// //           toastType: ToastType.error,
// //           message: 'يرجى إدخال نوع الوحدة',
// //         );
// //         return;
// //       }

// //       final factor = double.tryParse(conversionFactor.value);
// //       if (factor == null || factor <= 0) {
// //         MessageServiceProvider.snackBar(
// //           toastType: ToastType.error,
// //           message: 'يرجى إدخال معامل تحويل صحيح',
// //         );
// //         return;
// //       }

// //       final unitGuideEntity = UnitGuideEntity(
// //         id: isEditing ? unitGuide!.id : 0,
// //         unitName: name.value.trim(),
// //         unitType: type.value.trim(),
// //         conversionFactor: factor,
// //         status: isActive.value,
// //         createdAt: DateTime.now().toString(),
// //       );

// //       final success = await controller.addOrUpdateUnitGuide(
// //         isEditing: isEditing,
// //         unitGuide: unitGuideEntity,
// //       );

// //       if (success) {
// //         Get.back();
// //         // Get.snackbar(
// //         //   'نجاح',
// //         //   isEditing ? 'تم تحديث الوحدة بنجاح' : 'تم إضافة الوحدة بنجاح',
// //         //   backgroundColor: Colors.green,
// //         //   colorText: Colors.white,
// //         // );
// //       }
// //     }

// //     return Column(
// //       mainAxisSize: MainAxisSize.min,
// //       children: [
// //         // اسم الوحدة
// //         Obx(
// //           () => DSInputField(
// //             title: 'اسم الوحدة',
// //             hint: 'أدخل اسم الوحدة',
// //             initialValue: name.value,
// //             onChanged: (value) => name.value = value,
// //           ),
// //         ),
// //         const SizedBox(height: 16),

// //         // نوع الوحدة ومعامل التحويل
// //         Row(
// //           children: [
// //             Expanded(
// //               child: Obx(
// //                 () => CustomDropdown<String>(
// //                   items: const ['خياطة', 'تصميم', 'جاهز'],
// //                   value: "خياطة",
// //                   onChanged: (value) {},
// //                   itemBuilder: (item) => item,
// //                   title: 'نوع الموديل',
// //                   hint: 'اختر نوع الموديل',
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(width: 10),
// //             Expanded(
// //               child: Obx(
// //                 () => DSInputField(
// //                   title: 'معامل التحويل',
// //                   hint: 'أدخل معامل التحويل',
// //                   initialValue: conversionFactor.value,
// //                   onChanged: (value) => conversionFactor.value = value,
// //                   type: DSInputType.number,
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //         const SizedBox(height: 16),

// //         // الحالة
// //         Obx(
// //           () => LabeledCheckbox(
// //             value: isActive.value,
// //             label: 'الحالة',
// //             onChanged: (val) => isActive.value = val ?? false,
// //           ),
// //         ),
// //         const SizedBox(height: 16),

// //         // زر الحفظ
// //         Row(
// //           spacing: 8,
// //           children: [
// //             Expanded(
// //               flex: 2,
// //               child: DSButton(
// //                 onPressed: saveUnitGuide,
// //                 label: isEditing ? "تحديث" : "حفظ",
// //               ),
// //             ),
// //             Expanded(
// //               child: DSButton(
// //                 variant: DSButtonVariant.secondary,
// //                 onPressed: () => Get.back(),
// //                 label: "إلغاء",
// //               ),
// //             ),
// //           ],
// //         ),
// //         const SizedBox(height: 24),
// //       ],
// //     );
// //   }
// // }

// // // import 'package:flutter/material.dart';
// // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';

// // // class AddUnitGuideWidget extends StatelessWidget {
// // //   const AddUnitGuideWidget({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       decoration: BoxDecoration(
// // //         borderRadius: BorderRadius.only(
// // //           topLeft: Radius.circular(8),
// // //           topRight: Radius.circular(8),
// // //         ),
// // //         color: context.background,
// // //       ),
// // //       child: Padding(
// // //         padding: const EdgeInsets.symmetric(horizontal: 16),
// // //         child: Column(
// // //           mainAxisSize: MainAxisSize.min,
// // //           children: [
// // //             SizedBox(height: 12),
// // //             Container(
// // //               width: 40,
// // //               height: 4,
// // //               decoration: BoxDecoration(
// // //                 color: context.outlineColor,
// // //                 borderRadius: BorderRadius.circular(2),
// // //               ),
// // //             ),
// // //             SizedBox(height: 16),

// // //             DSInputField(title: 'اسم الوحدة', hint: 'أدخل اسم الوحدة'),

// // //             Row(
// // //               spacing: 10,
// // //               children: [
// // //                 Expanded(
// // //                   child: DSInputField(
// // //                     title: 'نوع الوحدة',
// // //                     hint: 'أدخل نوع الوحدة',
// // //                   ),
// // //                 ),
// // //                 Expanded(
// // //                   child: DSInputField(
// // //                     title: 'معامل التحويل',
// // //                     hint: 'أدخل معامل التحويل',
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //             SizedBox(height: 16),
// // //             LabeledCheckbox(
// // //               value: false,
// // //               label: 'الحالة',
// // //               onChanged: (val) {},
// // //               // marginTop: 16,
// // //             ),
// // //             SizedBox(height: 16),
// // //             CustomButton(onPressed: () {}, text: "حفظ"),
// // //             SizedBox(height: 24),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
