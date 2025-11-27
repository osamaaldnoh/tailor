import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tailoring/src/core/constants/constants.dart';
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
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

class AddModelWidget extends StatelessWidget {
  final ModelEntity? model;
  final bool isEditing;

  const AddModelWidget({super.key, this.model, this.isEditing = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.9,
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
        children: [_buildHeader(context), _buildContent()],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: context.outlineColor.withOpacity(0.4),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                isEditing ? "تعديل الموديل" : "إضافة موديل جديد",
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
          child: _BuildForm(isEditing: isEditing, model: model),
        ),
      ),
    );
  }
}

class _BuildForm extends StatefulWidget {
  final bool isEditing;
  final ModelEntity? model;

  const _BuildForm({required this.isEditing, this.model});

  @override
  State<_BuildForm> createState() => _BuildFormState();
}

class _BuildFormState extends State<_BuildForm> {
  final ModelsController _modelsController = Get.find<ModelsController>();
  final ModelCategoriesController _categoriesController =
      Get.find<ModelCategoriesController>();
  final ImagePicker _picker = ImagePicker();

  File? _selectedImage;
  String _name = '';
  String _ordering = '';
  String _notes = '';
  bool _isActive = true;
  String _selectedCategoryName = '';

  @override
  void initState() {
    super.initState();
    _initializeForm();
  }

  void _initializeForm() {
    _name = widget.model?.modelName ?? '';
    _ordering = widget.model?.modelOrdering?.toString() ?? '';
    _notes = widget.model?.notes ?? '';
    _isActive = widget.model?.status ?? true;

    // تحديد التصنيف الحالي
    if (widget.model?.mcId != null) {
      final category = _categoriesController.findById(widget.model!.mcId!);
      _selectedCategoryName = category.mcName;
    }
  }

  List<String> _getCategoryNames() {
    return _categoriesController.modelCategories
        .where((category) => category.status == true)
        .map((cat) => cat.mcName)
        .toList();
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );
    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
      });
    }
  }

  void _removeImage() {
    setState(() => _selectedImage = null);
  }

  bool _validateForm() {
    if (_name.trim().isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إدخال اسم الموديل',
      );
      return false;
    }

    if (_selectedCategoryName.isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى اختيار نوع الموديل',
      );
      return false;
    }

    return true;
  }

  Future<void> _saveModel() async {
    if (!_validateForm()) return;

    final category = _categoriesController.findByName(_selectedCategoryName);
    if (category == null) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'نوع الموديل غير صحيح',
      );
      return;
    }

    // تحويل الصورة إلى Uint8List إذا كانت موجودة
    Uint8List? imageBytes;
    if (_selectedImage != null) {
      imageBytes = await _selectedImage!.readAsBytes();
    }

    final modelEntity = ModelEntity(
      id: widget.isEditing ? widget.model!.id : null,
      modelName: _name.trim(),
      mcId: category.id!,
      modelOrdering:
          _ordering.trim().isEmpty ? 0 : int.tryParse(_ordering) ?? 0,
      notes: _notes.trim(),
      modelProfile: imageBytes ?? widget.model?.modelProfile,
      status: _isActive,
      createdAt:
          widget.isEditing
              ? widget.model!.createdAt
              : DateTime.now().toString(),
      updatedAt: widget.isEditing ? DateTime.now().toString() : "",
    );

    final success = await _modelsController.addOrUpdateModel(
      isEditing: widget.isEditing,
      model: modelEntity,
    );

    if (success) {
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryNames = _getCategoryNames();

    // تحديد القيمة الافتراضية إذا كانت فارغة
    if (_selectedCategoryName.isEmpty && categoryNames.isNotEmpty) {
      _selectedCategoryName = categoryNames.first;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // قسم الصورة
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: context.outlineColor),
              image:
                  _selectedImage != null
                      ? DecorationImage(
                        image: FileImage(_selectedImage!),
                        fit: BoxFit.cover,
                      )
                      : widget.model?.modelProfile != null
                      ? DecorationImage(
                        image: MemoryImage(widget.model!.modelProfile!),
                        fit: BoxFit.cover,
                      )
                      : null,
            ),
            child:
                _selectedImage == null && widget.model?.modelProfile == null
                    ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: context.primaryColor.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.add_a_photo_outlined,
                            color: context.primaryColor,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "انقر لاختيار صورة الموديل",
                          style: context.bodyMedium?.copyWith(
                            color: context.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "يفضل مقاس 800×600 بكسل",
                          style: context.bodySmall?.copyWith(
                            color: context.textDisabledColor,
                          ),
                        ),
                      ],
                    )
                    : Stack(
                      children: [
                        Positioned(
                          top: 8,
                          left: 8,
                          child: GestureDetector(
                            onTap: _removeImage,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                shape: BoxShape.circle,
                              ),
                              padding: const EdgeInsets.all(4),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
          ),
        ),
        // const SizedBox(height: 10),

        // نوع الموديل
        CustomDropdown<String>(
          items: categoryNames,
          value: _selectedCategoryName,
          onChanged: (value) {
            setState(() {
              _selectedCategoryName = value!;
            });
          },
          itemBuilder: (item) => item,
          title: 'نوع الموديل',
          hint: categoryNames.isEmpty ? 'لا توجد تصنيفات' : 'اختر نوع الموديل',
          enabled: categoryNames.isNotEmpty,
        ),

        // اسم الموديل
        DSInputField(
          title: 'اسم الموديل',
          hint: 'أدخل اسم الموديل',
          initialValue: _name,
          onChanged: (value) => setState(() => _name = value),
        ),

        // ترتيب العرض
        DSInputField(
          title: 'ترتيب العرض',
          hint: 'أدخل ترتيب العرض',
          initialValue: _ordering,
          onChanged: (value) => setState(() => _ordering = value),
          type: DSInputType.number,
        ),

        // ملاحظات
        DSInputField(
          title: 'ملاحظات',
          hint: 'اكتب أي تفاصيل إضافية هنا',
          initialValue: _notes,
          onChanged: (value) => setState(() => _notes = value),
          maxLines: 2,
        ),
        const SizedBox(height: 10),

        // الحالة
        LabeledCheckbox(
          value: _isActive,
          label: 'الحالة',
          onChanged: (val) => setState(() => _isActive = val ?? false),
        ),
        const SizedBox(height: 16),

        // أزرار الحفظ والإلغاء
        Row(
          children: [
            Expanded(
              flex: 2,
              child: DSButton(
                onPressed: categoryNames.isNotEmpty ? _saveModel : () {},
                label: widget.isEditing ? "تحديث" : "حفظ الموديل",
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

// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:tailoring/src/core/constants/constants.dart';
// import 'package:tailoring/src/core/enums/button_variant.dart';
// import 'package:tailoring/src/core/enums/input_type.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

// class AddModelWidget extends StatelessWidget {
//   final ModelEntity? model;
//   final bool isEditing;

//   const AddModelWidget({super.key, this.model, this.isEditing = false});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.9,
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
//                 isEditing ? "تعديل الموديل" : "إضافة موديل جديد",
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
//           child: _BuildForm(isEditing: isEditing, model: model),
//         ),
//       ),
//     );
//   }
// }

// class _BuildForm extends StatefulWidget {
//   final bool isEditing;
//   final ModelEntity? model;

//   const _BuildForm({required this.isEditing, this.model});

//   @override
//   State<_BuildForm> createState() => _BuildFormState();
// }

// class _BuildFormState extends State<_BuildForm> {
//   final ModelCategoriesController _categoriesController =
//       Get.find<ModelCategoriesController>();
//   final ModelsController controller = Get.find<ModelsController>();
//   final ImagePicker picker = ImagePicker();
//   File? _selectedImage;

//   Future<void> _pickImage() async {
//     final picked = await picker.pickImage(
//       source: ImageSource.gallery,
//       imageQuality: 75,
//     );
//     if (picked != null) {
//       setState(() {
//         _selectedImage = File(picked.path);
//       });
//     }
//   }

//   void _removeImage() {
//     setState(() => _selectedImage = null);
//   }

//   // دالة التحقق من الصحة
//   bool _validateForm(String nameValue, String orderingValue) {
//     if (nameValue.trim().isEmpty) {
//       MessageServiceProvider.snackBar(
//         toastType: ToastType.error,
//         message: 'يرجى إدخال اسم الموديل',
//       );
//       return false;
//     }

//     if (orderingValue.trim().isNotEmpty) {
//       final ordering = int.tryParse(orderingValue);
//       if (ordering == null || ordering <= 0) {
//         MessageServiceProvider.snackBar(
//           toastType: ToastType.error,
//           message: 'يرجى إدخال ترتيب عرض صحيح',
//         );
//         return false;
//       }
//     }

//     return true;
//   }

//   // دالة الحفظ
//   Future<void> _saveModel(
//     String name,
//     String modelType,
//     String ordering,
//     String notes,
//     bool isActive,
//   ) async {
//     if (!_validateForm(name, ordering)) return;

//     // تحويل الصورة إلى Uint8List إذا كانت موجودة
//     Uint8List? imageBytes;
//     if (_selectedImage != null) {
//       imageBytes = await _selectedImage!.readAsBytes();
//     }

//     final modelEntity = ModelEntity(
//       id: widget.isEditing ? widget.model!.id : null,
//       modelName: name.trim(),
//       mcId: _getModelTypeId(modelType),
//       modelOrdering: ordering.trim().isEmpty ? 0 : int.parse(ordering),
//       notes: notes.trim(),
//       modelProfile: imageBytes ?? widget.model?.modelProfile,
//       status: isActive,
//       createdAt:
//           widget.isEditing
//               ? widget.model!.createdAt
//               : DateTime.now().toString(),
//       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
//     );

//     final success = await controller.addOrUpdateModel(
//       isEditing: widget.isEditing,
//       model: modelEntity,
//     );

//     if (success) {
//       Get.back();
//     }
//   }

//   int _getModelTypeId(String modelType) {
//     switch (modelType) {
//       case 'خياطة':
//         return 1;
//       case 'تصميم':
//         return 2;
//       case 'جاهز':
//         return 3;
//       default:
//         return 1;
//     }
//   }

//   String _getModelTypeName(int? typeId) {
//     switch (typeId) {
//       case 1:
//         return 'خياطة';
//       case 2:
//         return 'تصميم';
//       case 3:
//         return 'جاهز';
//       default:
//         return 'خياطة';
//     }
//   }

//   //   // الحصول على الـ ID من اسم التصنيف
//   // int? _getCategoryId(String categoryName) {
//   //   final category = _categoriesController.modelCategories.firstWhere(
//   //     (cat) => cat.mcName == categoryName,
//   //     orElse: () => ModelCategoryEntity.empty(),
//   //   );
//   //   return category.id;
//   // }

//   @override
//   Widget build(BuildContext context) {
//     // استخدام Rx فقط للحقول التي تحتاج تفاعل فوري
//     final name = (widget.model?.modelName ?? '').obs;
//     final selectedCategoryName =
//         (_categoriesController.findById(widget.model?.mcId ?? 0).mcName).obs;

//     // final modelType = (_getModelTypeName(widget.model?.mcId) ?? 'خياطة').obs;
//     final ordering = (widget.model?.modelOrdering?.toString() ?? '').obs;
//     final notes = (widget.model?.notes ?? '').obs;
//     final isActive = (widget.model?.status ?? true).obs;

//     // تحميل الصورة الحالية إذا كانت في وضع التعديل
//     if (widget.isEditing &&
//         widget.model?.modelProfile != null &&
//         _selectedImage == null) {
//       // يمكن تحويل Uint8List إلى File إذا لزم الأمر
//       // أو استخدام MemoryImage مباشرة في الواجهة
//     }
//     print(_categoriesController.modelCategories);
//     final activeCategories =
//         _categoriesController.modelCategories
//             .where((category) => category.status == true)
//             .toList();
//     final categoryNames = activeCategories.map((cat) => cat.mcName).toList();

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // قسم الصورة
//         GestureDetector(
//           onTap: _pickImage,
//           child: Container(
//             height: 160,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(
//                 color: context.outlineColor.withOpacity(0.25),
//                 width: 1.2,
//               ),
//               image:
//                   _selectedImage != null
//                       ? DecorationImage(
//                         image: FileImage(_selectedImage!),
//                         fit: BoxFit.cover,
//                       )
//                       : widget.model?.modelProfile != null
//                       ? DecorationImage(
//                         image: MemoryImage(widget.model!.modelProfile!),
//                         fit: BoxFit.cover,
//                       )
//                       : null,
//             ),
//             child:
//                 _selectedImage == null && widget.model?.modelProfile == null
//                     ? Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             color: context.primaryColor.withOpacity(0.1),
//                             shape: BoxShape.circle,
//                           ),
//                           child: Icon(
//                             Icons.add_a_photo_outlined,
//                             color: context.primaryColor,
//                             size: 28,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         Text(
//                           "انقر لاختيار صورة الموديل",
//                           style: context.bodyMedium?.copyWith(
//                             color: context.textSecondary,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           "يفضل مقاس 800×600 بكسل",
//                           style: context.bodySmall?.copyWith(
//                             color: context.textDisabledColor,
//                           ),
//                         ),
//                       ],
//                     )
//                     : Stack(
//                       children: [
//                         Positioned(
//                           top: 8,
//                           left: 8,
//                           child: GestureDetector(
//                             onTap: _removeImage,
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 color: Colors.black.withOpacity(0.6),
//                                 shape: BoxShape.circle,
//                               ),
//                               padding: const EdgeInsets.all(4),
//                               child: const Icon(
//                                 Icons.close,
//                                 color: Colors.white,
//                                 size: 16,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//           ),
//         ),
//         const SizedBox(height: 16),

//         // نوع الموديل
//         // Obx(
//         //   () => CustomDropdown<String>(
//         //     items: const ['خياطة', 'تصميم', 'جاهز'],
//         //     value: modelType.value,
//         //     onChanged: (value) => modelType.value = value!,
//         //     itemBuilder: (item) => item,
//         //     title: 'نوع الموديل',
//         //     hint: 'اختر نوع الموديل',
//         //   ),
//         // ),

//         // نوع الموديل (من دليل الموديلات)
//         Obx(
//           () => CustomDropdown<String>(
//             items: categoryNames,
//             value:
//                 selectedCategoryName.value.isNotEmpty
//                     ? selectedCategoryName.value
//                     : categoryNames.isNotEmpty
//                     ? categoryNames.first
//                     : '',
//             onChanged: (value) {
//               if (value != null) {
//                 selectedCategoryName.value = value;
//               }
//             },
//             itemBuilder: (item) => item,
//             title: 'نوع الموديل',
//             hint:
//                 categoryNames.isEmpty
//                     ? 'لا توجد تصنيفات متاحة'
//                     : 'اختر نوع الموديل',
//             enabled: categoryNames.isNotEmpty,
//           ),
//         ),
//         // اسم الموديل
//         Obx(
//           () => DSInputField(
//             title: 'اسم الموديل',
//             hint: 'أدخل اسم الموديل',
//             initialValue: name.value,
//             onChanged: (value) => name.value = value,
//           ),
//         ),

//         // ترتيب العرض
//         Obx(
//           () => DSInputField(
//             title: 'ترتيب العرض',
//             hint: 'أدخل ترتيب العرض',
//             initialValue: ordering.value,
//             onChanged: (value) => ordering.value = value,
//             type: DSInputType.number,
//           ),
//         ),

//         // ملاحظات
//         Obx(
//           () => DSInputField(
//             title: 'ملاحظات',
//             hint: 'اكتب أي تفاصيل إضافية هنا',
//             initialValue: notes.value,
//             onChanged: (value) => notes.value = value,
//             maxLines: 2,
//           ),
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
//                     () => _saveModel(
//                       name.value,
//                       _categoriesController
//                           .findByName(selectedCategoryName.value)
//                           .mcName,
//                       ordering.value,
//                       notes.value,
//                       isActive.value,
//                     ),
//                 label: widget.isEditing ? "تحديث" : "حفظ الموديل",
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

// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:tailoring/src/core/constants/constants.dart';
// // import 'package:tailoring/src/core/enums/input_type.dart';
// // import 'package:tailoring/src/core/enums/input_variant.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/extensions/padding_extensions.dart';
// // import 'package:tailoring/src/core/extensions/style_context.dart';
// // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';

// // class AddModelWidget extends StatefulWidget {
// //   const AddModelWidget({super.key});

// //   @override
// //   State<AddModelWidget> createState() => _AddModelWidgetState();
// // }

// // class _AddModelWidgetState extends State<AddModelWidget> {
// //   File? _selectedImage;
// //   final picker = ImagePicker();

// //   Future<void> _pickImage() async {
// //     final picked = await picker.pickImage(
// //       source: ImageSource.gallery,
// //       imageQuality: 75,
// //     );
// //     if (picked != null) {
// //       setState(() {
// //         _selectedImage = File(picked.path);
// //       });
// //     }
// //   }

// //   void _removeImage() {
// //     setState(() => _selectedImage = null);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return AnimatedContainer(
// //       duration: const Duration(milliseconds: 300),
// //       decoration: BoxDecoration(
// //         color: context.background,
// //         borderRadius: const BorderRadius.only(
// //           topLeft: Radius.circular(12),
// //           topRight: Radius.circular(12),
// //         ),
// //       ),
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //       child: SingleChildScrollView(
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             const SizedBox(height: 8),
// //             Container(
// //               width: 40,
// //               height: 4,
// //               decoration: BoxDecoration(
// //                 color: context.outlineColor.withOpacity(0.4),
// //                 borderRadius: BorderRadius.circular(2),
// //               ),
// //             ),
// //             const SizedBox(height: 20),

// //             /// 🖼️ قسم الصورة
// //             GestureDetector(
// //               onTap: _pickImage,
// //               child: AnimatedContainer(
// //                 duration: const Duration(milliseconds: 300),
// //                 height: 160,
// //                 width: double.infinity,
// //                 decoration: BoxDecoration(
// //                   // color: context.surface,
// //                   borderRadius: BorderRadius.circular(8),
// //                   border: Border.all(
// //                     color: context.outlineColor.withOpacity(0.25),
// //                     width: 1.2,
// //                   ),
// //                   image:
// //                       _selectedImage != null
// //                           ? DecorationImage(
// //                             image: FileImage(_selectedImage!),
// //                             fit: BoxFit.cover,
// //                           )
// //                           : null,
// //                 ),
// //                 child:
// //                     _selectedImage == null
// //                         ? Column(
// //                           mainAxisAlignment: MainAxisAlignment.center,
// //                           children: [
// //                             Container(
// //                               padding: const EdgeInsets.all(10),
// //                               decoration: BoxDecoration(
// //                                 color: context.primaryColor.withOpacity(0.1),
// //                                 shape: BoxShape.circle,
// //                               ),
// //                               child: Icon(
// //                                 Icons.add_a_photo_outlined,
// //                                 color: context.primaryColor,
// //                                 size: 28,
// //                               ),
// //                             ),
// //                             const SizedBox(height: 10),
// //                             Text(
// //                               "انقر لاختيار صورة الموديل",
// //                               style: context.bodyMedium?.copyWith(
// //                                 color: context.textSecondary,
// //                                 fontWeight: FontWeight.w500,
// //                               ),
// //                             ),
// //                             const SizedBox(height: 4),
// //                             Text(
// //                               "يفضل مقاس 800×600 بكسل",
// //                               style: context.bodySmall?.copyWith(
// //                                 color: context.textDisabledColor,
// //                               ),
// //                             ),
// //                           ],
// //                         )
// //                         : Stack(
// //                           children: [
// //                             Positioned(
// //                               top: 8,
// //                               left: 8,
// //                               child: GestureDetector(
// //                                 onTap: _removeImage,
// //                                 child: Container(
// //                                   decoration: BoxDecoration(
// //                                     color: Colors.black.withOpacity(0.6),
// //                                     shape: BoxShape.circle,
// //                                   ),
// //                                   padding: const EdgeInsets.all(4),
// //                                   child: const Icon(
// //                                     Icons.close,
// //                                     color: Colors.white,
// //                                     size: 16,
// //                                   ),
// //                                 ),
// //                               ),
// //                             ),
// //                             Positioned(
// //                               bottom: 8,
// //                               right: 8,
// //                               child: Container(
// //                                 decoration: BoxDecoration(
// //                                   color: context.primaryColor,
// //                                   shape: BoxShape.circle,
// //                                 ),
// //                                 padding: const EdgeInsets.all(6),
// //                                 child: const Icon(
// //                                   Icons.edit,
// //                                   color: Colors.white,
// //                                   size: 16,
// //                                 ),
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //               ),
// //             ),

// //             const SizedBox(height: 14),

// //             /// 🔹 القائمة المنسدلة
// //             CustomDropdown<String>(
// //               items: const ['خياطة', 'تصميم', 'جاهز'],
// //               value: "خياطة",
// //               onChanged: (value) {},
// //               itemBuilder: (item) => item,
// //               title: 'نوع الموديل',
// //               hint: 'اختر نوع الموديل',
// //               prefixIcon: Icon(Icons.category_outlined, size: 22),
// //             ),

// //             const DSInputField(
// //               title: 'اسم الموديل',
// //               hint: 'أدخل اسم الموديل',
// //               prefixIcon: Icons.style_outlined,
// //             ),

// //             const DSInputField(
// //               title: 'ترتيب العرض',
// //               hint: 'أدخل ترتيب العرض',
// //               type: DSInputType.number,
// //               prefixIcon: Icons.sort_outlined,
// //             ),

// //             const DSInputField(
// //               title: 'ملاحظات',
// //               hint: 'اكتب أي تفاصيل إضافية هنا',
// //               maxLines: 2,
// //               prefixIcon: Icons.note_alt_outlined,
// //             ),

// //             const SizedBox(height: 16),

// //             LabeledCheckbox(value: true, label: 'الحالة', onChanged: (val) {}),

// //             const SizedBox(height: 20),

// //             /// ✅ زر الحفظ
// //             DSButton(onPressed: () {}, label: "حفظ الموديل"),
// //             const SizedBox(height: 24),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // // import 'package:flutter/material.dart';
// // // // import 'package:tailoring/src/core/enums/input_type.dart';
// // // // import 'package:tailoring/src/core/enums/input_variant.dart';
// // // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';

// // // // class AddModelWidget extends StatelessWidget {
// // // //   const AddModelWidget({super.key});

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Container(
// // // //       decoration: BoxDecoration(
// // // //         borderRadius: const BorderRadius.only(
// // // //           topLeft: Radius.circular(20),
// // // //           topRight: Radius.circular(20),
// // // //         ),
// // // //         color: context.background,
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: Colors.black.withOpacity(0.1),
// // // //             blurRadius: 20,
// // // //             offset: const Offset(0, -5),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: Padding(
// // // //         padding: const EdgeInsets.symmetric(horizontal: 20),
// // // //         child: Column(
// // // //           mainAxisSize: MainAxisSize.min,
// // // //           children: [
// // // //             // Header with Image and Title
// // // //             _buildHeader(context),

// // // //             const SizedBox(height: 24),

// // // //             // Image Upload Section
// // // //             _buildImageUploadSection(context),

// // // //             const SizedBox(height: 24),

// // // //             // Form Fields
// // // //             _buildFormFields(context),

// // // //             const SizedBox(height: 24),

// // // //             // Actions
// // // //             _buildActionButtons(context),

// // // //             const SizedBox(height: 32),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _buildHeader(BuildContext context) {
// // // //     return Column(
// // // //       children: [
// // // //         const SizedBox(height: 12),
// // // //         // Drag Handle
// // // //         Container(
// // // //           width: 40,
// // // //           height: 4,
// // // //           decoration: BoxDecoration(
// // // //             color: context.outlineColor.withOpacity(0.3),
// // // //             borderRadius: BorderRadius.circular(2),
// // // //           ),
// // // //         ),
// // // //         const SizedBox(height: 16),

// // // //         // Title with Icon
// // // //         Row(
// // // //           children: [
// // // //             Container(
// // // //               padding: const EdgeInsets.all(8),
// // // //               decoration: BoxDecoration(
// // // //                 color: context.primaryColor.withOpacity(0.1),
// // // //                 borderRadius: BorderRadius.circular(12),
// // // //               ),
// // // //               child: Icon(
// // // //                 Icons.add_circle_outline,
// // // //                 color: context.primaryColor,
// // // //                 size: 24,
// // // //               ),
// // // //             ),
// // // //             const SizedBox(width: 12),
// // // //             Text(
// // // //               'إضافة موديل جديد',
// // // //               style: context.titleLarge?.copyWith(
// // // //                 fontWeight: FontWeight.bold,
// // // //                 color: context.textPrimary,
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }

// // // //   Widget _buildImageUploadSection(BuildContext context) {
// // // //     return Column(
// // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // //       children: [
// // // //         Text(
// // // //           'صورة الموديل',
// // // //           style: context.titleMedium?.copyWith(
// // // //             fontWeight: FontWeight.w600,
// // // //             color: context.textPrimary,
// // // //           ),
// // // //         ),
// // // //         const SizedBox(height: 12),

// // // //         Container(
// // // //           height: 120,
// // // //           decoration: BoxDecoration(
// // // //             borderRadius: BorderRadius.circular(16),
// // // //             border: Border.all(
// // // //               color: context.outlineColor.withOpacity(0.3),
// // // //               width: 1.5,
// // // //             ),
// // // //             // color: context.surfaceColor.withOpacity(0.5),
// // // //           ),
// // // //           child: Stack(
// // // //             children: [
// // // //               // Upload Area
// // // //               Positioned.fill(
// // // //                 child: Column(
// // // //                   mainAxisAlignment: MainAxisAlignment.center,
// // // //                   children: [
// // // //                     Container(
// // // //                       padding: const EdgeInsets.all(12),
// // // //                       decoration: BoxDecoration(
// // // //                         color: context.primaryColor.withOpacity(0.1),
// // // //                         shape: BoxShape.circle,
// // // //                       ),
// // // //                       child: Icon(
// // // //                         Icons.camera_alt_outlined,
// // // //                         color: context.primaryColor,
// // // //                         size: 28,
// // // //                       ),
// // // //                     ),
// // // //                     const SizedBox(height: 8),
// // // //                     Text(
// // // //                       'انقر لرفع صورة',
// // // //                       style: context.bodyMedium?.copyWith(
// // // //                         color: context.textSecondary,
// // // //                       ),
// // // //                     ),
// // // //                     Text(
// // // //                       'الحجم المقترح: 800x600 بكسل',
// // // //                       style: context.bodySmall?.copyWith(
// // // //                         color: context.textDisabledColor,
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               ),

// // // //               // Remove Button (if image exists)
// // // //               Positioned(
// // // //                 top: 8,
// // // //                 left: 8,
// // // //                 child: Container(
// // // //                   padding: const EdgeInsets.all(4),
// // // //                   decoration: BoxDecoration(
// // // //                     color: context.errorColor.withOpacity(0.9),
// // // //                     shape: BoxShape.circle,
// // // //                   ),
// // // //                   child: Icon(Icons.close, color: Colors.white, size: 16),
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),

// // // //         // Image Preview Grid (if multiple images)
// // // //         const SizedBox(height: 12),
// // // //         _buildImagePreviewGrid(context),
// // // //       ],
// // // //     );
// // // //   }

// // // //   Widget _buildImagePreviewGrid(BuildContext context) {
// // // //     // Simulate uploaded images
// // // //     final hasImages = false; // Change to true to see preview

// // // //     if (!hasImages) return const SizedBox();

// // // //     return Column(
// // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // //       children: [
// // // //         Text(
// // // //           'الصور المرفوعة',
// // // //           style: context.bodyMedium?.copyWith(
// // // //             fontWeight: FontWeight.w500,
// // // //             color: context.textSecondary,
// // // //           ),
// // // //         ),
// // // //         const SizedBox(height: 8),
// // // //         SizedBox(
// // // //           height: 80,
// // // //           child: ListView(
// // // //             scrollDirection: Axis.horizontal,
// // // //             children: List.generate(
// // // //               3,
// // // //               (index) => _buildImagePreviewItem(context, index),
// // // //             ),
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }

// // // //   Widget _buildImagePreviewItem(BuildContext context, int index) {
// // // //     return Container(
// // // //       width: 80,
// // // //       height: 80,
// // // //       margin: const EdgeInsets.only(left: 8),
// // // //       decoration: BoxDecoration(
// // // //         borderRadius: BorderRadius.circular(12),
// // // //         image: DecorationImage(
// // // //           image: NetworkImage('https://picsum.photos/200/300?random=$index'),
// // // //           fit: BoxFit.cover,
// // // //         ),
// // // //         border: Border.all(
// // // //           color: context.outlineColor.withOpacity(0.3),
// // // //           width: 1,
// // // //         ),
// // // //       ),
// // // //       child: Stack(
// // // //         children: [
// // // //           Positioned(
// // // //             top: 4,
// // // //             left: 4,
// // // //             child: Container(
// // // //               padding: const EdgeInsets.all(2),
// // // //               decoration: BoxDecoration(
// // // //                 color: Colors.black.withOpacity(0.6),
// // // //                 shape: BoxShape.circle,
// // // //               ),
// // // //               child: Icon(Icons.close, color: Colors.white, size: 12),
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _buildFormFields(BuildContext context) {
// // // //     return Column(
// // // //       children: [
// // // //         // Category Dropdown
// // // //         CustomDropdown<String>(
// // // //           items: ['موديل صيفي', 'موديل شتوي', 'موديل ربيعي', 'موديل خريف'],
// // // //           value: "موديل صيفي",
// // // //           onChanged: (value) {},
// // // //           itemBuilder: (item) => item,
// // // //           title: 'نوع الموديل',
// // // //           hint: 'اختر نوع الموديل',
// // // //           prefixIcon: Container(
// // // //             padding: const EdgeInsets.all(12),
// // // //             child: Icon(
// // // //               Icons.category_outlined,
// // // //               size: 20,
// // // //               color: context.textSecondary,
// // // //             ),
// // // //           ),
// // // //         ),

// // // //         const SizedBox(height: 16),

// // // //         // Model Name
// // // //         DSInputField(
// // // //           title: 'اسم الموديل',
// // // //           hint: 'أدخل اسم الموديل',
// // // //           prefixIcon: Icons.flag_outlined,
// // // //         ),

// // // //         const SizedBox(height: 16),

// // // //         // Display Order
// // // //         DSInputField(
// // // //           title: 'ترتيب العرض',
// // // //           hint: 'أدخل ترتيب العرض',
// // // //           prefixIcon: Icons.sort_outlined,
// // // //           type: DSInputType.number,
// // // //         ),

// // // //         const SizedBox(height: 16),

// // // //         // Notes
// // // //         DSInputField(
// // // //           title: 'ملاحظات',
// // // //           hint: "أضف ملاحظات حول الموديل...",
// // // //           maxLines: 3,
// // // //           prefixIcon: Icons.note_outlined,
// // // //           variant: DSInputVariant.filled,
// // // //         ),

// // // //         const SizedBox(height: 16),

// // // //         // Status Checkbox
// // // //         Container(
// // // //           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// // // //           decoration: BoxDecoration(
// // // //             // color: context.surfaceColor,
// // // //             borderRadius: BorderRadius.circular(12),
// // // //             border: Border.all(color: context.outlineColor.withOpacity(0.2)),
// // // //           ),
// // // //           child: LabeledCheckbox(
// // // //             value: true,
// // // //             label: 'تفعيل الموديل',
// // // //             // labelStyle: context.titleMedium?.copyWith(
// // // //             //   fontWeight: FontWeight.w500,
// // // //             // ),
// // // //             onChanged: (val) {},
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }

// // // //   Widget _buildActionButtons(BuildContext context) {
// // // //     return Row(
// // // //       children: [
// // // //         // Cancel Button
// // // //         Expanded(
// // // //           child: CustomButton(
// // // //             onPressed: () {
// // // //               Navigator.of(context).pop();
// // // //             },
// // // //             text: "إلغاء",
// // // //             // variant: ButtonVariant.outlined,
// // // //             backgroundColor: Colors.transparent,
// // // //             textColor: context.textSecondary,
// // // //             borderColor: context.outlineColor,
// // // //           ),
// // // //         ),

// // // //         const SizedBox(width: 12),

// // // //         // Save Button
// // // //         Expanded(
// // // //           child: CustomButton(
// // // //             onPressed: () {},
// // // //             text: "حفظ الموديل",
// // // //             backgroundColor: context.primaryColor,
// // // //             textColor: Colors.white,
// // // //             icon: Icons.save_outlined,
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }
// // // // }

// // // import 'package:flutter/material.dart';
// // // import 'package:tailoring/src/core/enums/input_type.dart';
// // // import 'package:tailoring/src/core/enums/input_variant.dart';
// // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';

// // // class AddModelWidget extends StatelessWidget {
// // //   const AddModelWidget({super.key});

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
// // //             _buildImageUploadSection(context),

// // //             CustomDropdown<String>(
// // //               items: ['Option 1', 'Option 2', 'Option 3'],
// // //               value: "Option 1",
// // //               onChanged: (value) {},
// // //               itemBuilder: (item) => item,
// // //               // variant:
// // //               //     DSInputVariant.filled, // أو outlined, underlined, transparent
// // //               title: 'اختر الخيار',
// // //               hint: 'اختر من القائمة',
// // //               prefixIcon: Container(
// // //                 padding: const EdgeInsets.all(12),
// // //                 child: Icon(
// // //                   Icons.category_outlined,
// // //                   size: 20,
// // //                   color: context.textSecondary,
// // //                 ),
// // //               ),
// // //             ),

// // //             DSInputField(
// // //               title: 'اسم التصنيف',
// // //               hint: 'أدخل اسم التصنيف',
// // //               prefixIcon: Icons.flag_outlined,
// // //             ),
// // //             DSInputField(
// // //               title: 'ترتيب العرض',
// // //               hint: 'أدخل ترتيب العرض',
// // //               prefixIcon: Icons.sort_outlined,
// // //               type: DSInputType.number,
// // //             ),
// // //             DSInputField(title: 'ملاحظات', hint: "", maxLines: 2),

// // //             SizedBox(height: 16),
// // //             // Status Checkbox
// // //             Container(
// // //               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// // //               decoration: BoxDecoration(
// // //                 // color: context.surfaceColor,
// // //                 borderRadius: BorderRadius.circular(12),
// // //                 border: Border.all(
// // //                   color: context.outlineColor.withOpacity(0.2),
// // //                 ),
// // //               ),
// // //               child: LabeledCheckbox(
// // //                 value: true,
// // //                 label: 'تفعيل الموديل',
// // //                 // labelStyle: context.titleMedium?.copyWith(
// // //                 //   fontWeight: FontWeight.w500,
// // //                 // ),
// // //                 onChanged: (val) {},
// // //               ),
// // //             ),
// // //             //  LabeledCheckbox(
// // //             //               value: false,
// // //             //               label: 'الحالة',
// // //             //               onChanged: (val) {},
// // //             //               // marginTop: 16,
// // //             //             ),
// // //             SizedBox(height: 16),
// // //             CustomButton(onPressed: () {}, text: "حفظ"),
// // //             SizedBox(height: 24),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildImageUploadSection(BuildContext context) {
// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Container(
// // //           height: 140,
// // //           decoration: BoxDecoration(
// // //             borderRadius: BorderRadius.circular(16),
// // //             border: Border.all(
// // //               color: context.outlineColor.withOpacity(0.3),
// // //               width: 1.5,
// // //             ),
// // //             // color: context.surfaceColor.withOpacity(0.5),
// // //           ),
// // //           child: Stack(
// // //             children: [
// // //               // Upload Area
// // //               Positioned.fill(
// // //                 child: Column(
// // //                   mainAxisAlignment: MainAxisAlignment.center,
// // //                   children: [
// // //                     Container(
// // //                       padding: const EdgeInsets.all(12),
// // //                       decoration: BoxDecoration(
// // //                         color: context.primaryColor.withOpacity(0.1),
// // //                         shape: BoxShape.circle,
// // //                       ),
// // //                       child: Icon(
// // //                         Icons.camera_alt_outlined,
// // //                         color: context.primaryColor,
// // //                         size: 28,
// // //                       ),
// // //                     ),
// // //                     const SizedBox(height: 8),
// // //                     Text(
// // //                       'انقر لرفع صورة',
// // //                       style: context.bodyMedium?.copyWith(
// // //                         color: context.textSecondary,
// // //                       ),
// // //                     ),
// // //                     Text(
// // //                       'الحجم المقترح: 800x600 بكسل',
// // //                       style: context.bodySmall?.copyWith(
// // //                         color: context.textDisabledColor,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),

// // //               // Remove Button (if image exists)
// // //               Positioned(
// // //                 top: 8,
// // //                 left: 8,
// // //                 child: Container(
// // //                   padding: const EdgeInsets.all(4),
// // //                   decoration: BoxDecoration(
// // //                     color: context.errorColor.withOpacity(0.9),
// // //                     shape: BoxShape.circle,
// // //                   ),
// // //                   child: Icon(Icons.close, color: Colors.white, size: 16),
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),

// // //         // Image Preview Grid (if multiple images)
// // //         _buildImagePreviewGrid(context),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildImagePreviewGrid(BuildContext context) {
// // //     // Simulate uploaded images
// // //     final hasImages = false; // Change to true to see preview

// // //     if (!hasImages) return const SizedBox();

// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Text(
// // //           'الصور المرفوعة',
// // //           style: context.bodyMedium?.copyWith(
// // //             fontWeight: FontWeight.w500,
// // //             color: context.textSecondary,
// // //           ),
// // //         ),
// // //         const SizedBox(height: 8),
// // //         SizedBox(
// // //           height: 80,
// // //           child: ListView(
// // //             scrollDirection: Axis.horizontal,
// // //             children: List.generate(
// // //               3,
// // //               (index) => _buildImagePreviewItem(context, index),
// // //             ),
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildImagePreviewItem(BuildContext context, int index) {
// // //     return Container(
// // //       width: 80,
// // //       height: 80,
// // //       margin: const EdgeInsets.only(left: 8),
// // //       decoration: BoxDecoration(
// // //         borderRadius: BorderRadius.circular(12),
// // //         image: DecorationImage(
// // //           image: NetworkImage('https://picsum.photos/200/300?random=$index'),
// // //           fit: BoxFit.cover,
// // //         ),
// // //         border: Border.all(
// // //           color: context.outlineColor.withOpacity(0.3),
// // //           width: 1,
// // //         ),
// // //       ),
// // //       child: Stack(
// // //         children: [
// // //           Positioned(
// // //             top: 4,
// // //             left: 4,
// // //             child: Container(
// // //               padding: const EdgeInsets.all(2),
// // //               decoration: BoxDecoration(
// // //                 color: Colors.black.withOpacity(0.6),
// // //                 shape: BoxShape.circle,
// // //               ),
// // //               child: Icon(Icons.close, color: Colors.white, size: 12),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
