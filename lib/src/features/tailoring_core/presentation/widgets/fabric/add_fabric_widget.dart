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
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabric_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabrics_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabrics_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabric_category_controller.dart';

class AddFabricWidget extends StatelessWidget {
  final FabricsEntity? fabric;
  final bool isEditing;

  const AddFabricWidget({super.key, this.fabric, this.isEditing = false});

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
                isEditing ? "تعديل القماش" : "إضافة قماش جديد",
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
          child: _BuildForm(isEditing: isEditing, fabric: fabric),
        ),
      ),
    );
  }
}

class _BuildForm extends StatefulWidget {
  final bool isEditing;
  final FabricsEntity? fabric;

  const _BuildForm({required this.isEditing, this.fabric});

  @override
  State<_BuildForm> createState() => _BuildFormState();
}

class _BuildFormState extends State<_BuildForm> {
  final FabricsController _fabricsController = Get.find<FabricsController>();
  final FabricCategoryController _categoriesController =
      Get.find<FabricCategoryController>();
  final ImagePicker _picker = ImagePicker();

  File? _selectedImage;
  String _fabricCode = '';
  String _fabricName = '';
  String _selectedCategoryName = '';
  List<Color> _selectedColors = [];
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    _initializeForm();
    _loadAvailableColors();
  }

  void _initializeForm() {
    _fabricCode = widget.fabric?.fabricCode ?? '';
    _fabricName = widget.fabric?.fabricName ?? '';
    _isActive = widget.fabric?.isDeleted != true;
    _selectedColors = widget.fabric?.colors ?? [];

    // تحديد الفئة الحالية
    if (widget.fabric?.fabricCategoryId != null) {
      final category = _categoriesController.findById(
        widget.fabric!.fabricCategoryId,
      );
      _selectedCategoryName = category.name;
    }
  }

  void _loadAvailableColors() async {
    // await _fabricsController.getAvailableColors();
  }

  List<String> _getCategoryNames() {
    return _categoriesController
        .getActiveFabricCategories()
        .map((cat) => cat.name)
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

  void _openColorPicker() async {
    final result = await Get.dialog(
      _ColorPickerDialog(
        initialColors: _selectedColors,
        availableColors: _fabricsController.availableColors,
      ),
    );

    if (result != null && result is List<Color>) {
      setState(() {
        _selectedColors = result;
      });
    }
  }

  bool _validateForm() {
    if (_fabricCode.trim().isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إدخال كود القماش',
      );
      return false;
    }

    if (_fabricName.trim().isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إدخال اسم القماش',
      );
      return false;
    }

    if (_selectedCategoryName.isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى اختيار فئة القماش',
      );
      return false;
    }

    return true;
  }

  Future<void> _saveFabric() async {
    if (!_validateForm()) return;

    // التحقق من عدم تكرار كود القماش
    final exists = await _fabricsController.checkFabricCodeExists(
      _fabricCode.trim(),
      excludeId: widget.isEditing ? widget.fabric?.id : null,
    );

    if (exists) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'كود القماش موجود مسبقاً',
      );
      return;
    }

    final category = _categoriesController.findByName(_selectedCategoryName);
    if (category == null) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'فئة القماش غير صحيحة',
      );
      return;
    }

    // تحويل الصورة إلى Uint8List إذا كانت موجودة
    Uint8List? imageBytes;
    if (_selectedImage != null) {
      imageBytes = await _selectedImage!.readAsBytes();
    }

    final fabricEntity = FabricsEntity(
      id: widget.isEditing ? widget.fabric!.id : null,
      fabricCode: _fabricCode.trim(),
      fabricName: _fabricName.trim(),
      image: imageBytes ?? widget.fabric?.image,
      fabricCategoryId: category.id!,
      colors: _selectedColors,
      createdAt:
          widget.isEditing
              ? widget.fabric!.createdAt
              : DateTime.now().toString(),
      createdBy:
          widget.isEditing
              ? widget.fabric!.createdBy
              : 1, // استبدل بـ user id حقيقي
      updatedAt: widget.isEditing ? DateTime.now().toString() : null,
      updatedBy: widget.isEditing ? 1 : null, // استبدل بـ user id حقيقي
      deletedAt: _isActive ? null : DateTime.now().toString(),
      isDeleted: !_isActive,
    );

    final success = await _fabricsController.addOrUpdateFabric(
      isEditing: widget.isEditing,
      fabric: fabricEntity,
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
                      : widget.fabric?.image != null
                      ? DecorationImage(
                        image: MemoryImage(widget.fabric!.image!),
                        fit: BoxFit.cover,
                      )
                      : null,
            ),
            child:
                _selectedImage == null && widget.fabric?.image == null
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
                          "انقر لاختيار صورة القماش",
                          style: context.bodyMedium?.copyWith(
                            color: context.textSecondary,
                            fontWeight: FontWeight.w500,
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
        const SizedBox(height: 16),

        // كود القماش
        DSInputField(
          title: 'كود القماش *',
          hint: 'أدخل كود القماش',
          initialValue: _fabricCode,
          onChanged: (value) => setState(() => _fabricCode = value),
        ),

        const SizedBox(height: 12),

        // اسم القماش
        DSInputField(
          title: 'اسم القماش *',
          hint: 'أدخل اسم القماش',
          initialValue: _fabricName,
          onChanged: (value) => setState(() => _fabricName = value),
        ),

        const SizedBox(height: 12),

        // فئة القماش
        CustomDropdown<String>(
          items: categoryNames,
          value: _selectedCategoryName,
          onChanged: (value) {
            setState(() {
              _selectedCategoryName = value!;
            });
          },
          itemBuilder: (item) => item,
          title: 'فئة القماش *',
          hint: categoryNames.isEmpty ? 'لا توجد فئات' : 'اختر فئة القماش',
          enabled: categoryNames.isNotEmpty,
        ),

        const SizedBox(height: 12),

        // الألوان
        GestureDetector(
          onTap: _openColorPicker,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: context.outlineColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'الألوان',
                      style: context.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    if (_selectedColors.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: context.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${_selectedColors.length}',
                          style: context.xsSubLabelSmall.copyWith(
                            color: context.primaryColor,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_selectedColors.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        _selectedColors.map((color) {
                          return Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                          );
                        }).toList(),
                  )
                else
                  Row(
                    children: [
                      Icon(
                        Icons.color_lens_outlined,
                        color: context.textSecondary,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'انقر لاختيار الألوان',
                        style: context.bodyMedium?.copyWith(
                          color: context.textSecondary,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // الحالة
        LabeledCheckbox(
          value: _isActive,
          label: 'مفعل',
          onChanged: (val) => setState(() => _isActive = val ?? false),
        ),
        const SizedBox(height: 16),

        // أزرار الحفظ والإلغاء
        Row(
          children: [
            Expanded(
              flex: 2,
              child: DSButton(
                onPressed: categoryNames.isNotEmpty ? _saveFabric : () {},
                label: widget.isEditing ? "تحديث" : "حفظ القماش",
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

class _ColorPickerDialog extends StatefulWidget {
  final List<Color> initialColors;
  final List<Color> availableColors;

  const _ColorPickerDialog({
    required this.initialColors,
    required this.availableColors,
  });

  @override
  State<_ColorPickerDialog> createState() => _ColorPickerDialogState();
}

class _ColorPickerDialogState extends State<_ColorPickerDialog> {
  List<Color> _selectedColors = [];

  @override
  void initState() {
    super.initState();
    _selectedColors = List.from(widget.initialColors);
  }

  void _toggleColor(Color color) {
    setState(() {
      if (_selectedColors.contains(color)) {
        _selectedColors.remove(color);
      } else {
        _selectedColors.add(color);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('اختر الألوان'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // الألوان المتاحة
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children:
                  widget.availableColors.map((color) {
                    final isSelected = _selectedColors.contains(color);
                    return GestureDetector(
                      onTap: () => _toggleColor(color),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color:
                                isSelected ? Colors.blue : Colors.grey.shade300,
                            width: isSelected ? 3 : 1,
                          ),
                        ),
                        child:
                            isSelected
                                ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 20,
                                )
                                : null,
                      ),
                    );
                  }).toList(),
            ),

            const SizedBox(height: 16),

            // ألوان مخصصة
            GestureDetector(
              onTap: () {
                // يمكن إضافة color picker مخصص هنا
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: context.primaryColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: context.primaryColor),
                    const SizedBox(width: 8),
                    Text(
                      'إضافة لون مخصص',
                      style: TextStyle(color: context.primaryColor),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('إلغاء')),
        TextButton(
          onPressed: () => Get.back(result: _selectedColors),
          child: const Text('تأكيد'),
        ),
      ],
    );
  }
}
