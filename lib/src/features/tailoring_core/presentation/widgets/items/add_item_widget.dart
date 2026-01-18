import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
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
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_with_units_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_type/item_type_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_unit/item_unit_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/items/add_item_units_widget.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/items/item_units_expanded_section_widget.dart';

class AddItemWithUnitsWidget extends StatefulWidget {
  final ItemEntity? item;
  final bool isEditing;
  final List<ItemUnitEntity>? initialUnits;

  const AddItemWithUnitsWidget({
    super.key,
    this.item,
    this.isEditing = false,
    this.initialUnits,
  });

  @override
  State<AddItemWithUnitsWidget> createState() => _AddItemWithUnitsWidgetState();
}

class _AddItemWithUnitsWidgetState extends State<AddItemWithUnitsWidget> {
  final ItemController _itemsController = Get.find<ItemController>();
  final ItemUnitController _itemUnitController = Get.find<ItemUnitController>();
  final ItemGroupController _itemGroupsController =
      Get.find<ItemGroupController>();
  final UnitGuidesController _unitGuidesController =
      Get.find<UnitGuidesController>();
  final ImagePicker _picker = ImagePicker();
  final PageController _pageController = PageController();

  // بيانات الخطوة الأولى (الصنف)
  File? _selectedImage;
  String _name = '';
  String _enName = '';
  TextEditingController _itemCodeController = TextEditingController();
  String _description = '';
  String _barcode = '';
  String _taxRate = '0.0';
  String _selectedGroupName = '';
  String _selectedTypeName = '';

  int? _selectedType;
  bool _hasTax = false;
  bool _isStopped = false;

  // بيانات الخطوة الثانية (الوحدات)
  final List<ItemUnitEntity> _units = [];

  int _currentStep = 0;
  ItemTypeController _itemTypeController = Get.find<ItemTypeController>();

  @override
  void initState() {
    super.initState();
    _initializeForm();
  }

  void _initializeForm() {
    if (widget.item != null) {
      _name = widget.item!.name;
      _enName = widget.item!.enName ?? '';
      _itemCodeController.text = widget.item!.itemCode.toString();
      _description = widget.item!.itemDescription ?? '';
      _barcode = widget.item!.itemBarcode ?? '';
      _taxRate = widget.item!.taxRate?.toString() ?? '0.0';
      _selectedType = widget.item!.type;
      _hasTax = widget.item!.hasTax ?? false;
      _isStopped = widget.item!.isStopped ?? false;

      if (widget.item!.itemGroupId != 0) {
        final group = _itemGroupsController.findById(widget.item!.itemGroupId);
        _selectedGroupName = group?.name ?? '';
      }
    }

    // تحميل الوحدات المسبقة إذا كانت موجودة
    if (widget.initialUnits != null && widget.initialUnits!.isNotEmpty) {
      _units.addAll(widget.initialUnits!);
    }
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

  void _openAddUnitDialog() async {
    final result = await Get.bottomSheet<ItemUnitEntity>(
      AddItemUnitsWidget(item: _createItemEntity(), existingUnits: _units),
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
    );

    if (result != null) {
      setState(() {
        _units.add(result);
      });
    }
  }

  ItemEntity _createItemEntity() {
    return ItemEntity(
      id: widget.isEditing ? widget.item!.id : null,
      name: _name.trim(),
      enName: _enName.trim().isEmpty ? null : _enName.trim(),
      itemCode: int.tryParse(_itemCodeController.text) ?? 0,
      itemGroupId: _itemGroupsController.findByName(_selectedGroupName).id ?? 0,
      type: _selectedType ?? 0,
      itemImage: widget.item?.itemImage,
      hasTax: _hasTax,
      taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
      isStopped: _isStopped,
      stopDate: _isStopped ? DateTime.now().toString() : null,
      itemDescription: _description.trim().isEmpty ? null : _description.trim(),
      itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
      createdAt:
          widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
      createdBy: 1,
      updatedAt: widget.isEditing ? DateTime.now().toString() : "",
    );
  }

  void _removeUnit(int index) {
    setState(() {
      _units.removeAt(index);
    });
  }

  void _updateUnit(int index, ItemUnitEntity updatedUnit) {
    setState(() {
      _units[index] = updatedUnit;
    });
  }

  void _nextStep() {
    if (_currentStep == 0 && _validateStep1()) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {
        _currentStep = 1;
      });
    }
  }

  void _previousStep() {
    if (_currentStep == 1) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {
        _currentStep = 0;
      });
    }
  }

  bool _validateStep1() {
    if (_name.trim().isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إدخال اسم الصنف',
      );
      return false;
    }

    if (_itemCodeController.text.trim().isEmpty) {
      print(_itemCodeController.text);
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إدخال كود الصنف',
      );
      return false;
    }

    if (_selectedGroupName.isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى اختيار مجموعة الصنف',
      );
      return false;
    }

    return true;
  }

  bool _validateStep2() {
    if (_units.isEmpty) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'يرجى إضافة وحدة واحدة على الأقل',
      );
      return false;
    }

    for (int i = 0; i < _units.length; i++) {
      final unit = _units[i];
      if (unit.retailPrice <= 0) {
        MessageServiceProvider.snackBar(
          toastType: ToastType.error,
          message: 'يرجى إدخال سعر البيع للوحدة ${i + 1}',
        );
        return false;
      }
      if (unit.wholeordersprice <= 0) {
        MessageServiceProvider.snackBar(
          toastType: ToastType.error,
          message: 'يرجى إدخال سعر الجملة للوحدة ${i + 1}',
        );
        return false;
      }
    }
    return true;
  }

  Future<void> _saveAll() async {
    if (!_validateStep2()) return;

    final group = _itemGroupsController.findByName(_selectedGroupName);
    if (group.id == null) {
      MessageServiceProvider.snackBar(
        toastType: ToastType.error,
        message: 'مجموعة الصنف غير صحيحة',
      );
      return;
    }

    Uint8List? imageBytes;
    if (_selectedImage != null) {
      imageBytes = await _selectedImage!.readAsBytes();
    }

    final itemEntity = ItemEntity(
      id: widget.isEditing ? widget.item!.id : null,
      name: _name.trim(),
      enName: _enName.trim().isEmpty ? null : _enName.trim(),
      // itemCode: int.tryParse(_itemCode) ?? 0,
      itemCode: int.tryParse(_itemCodeController.text) ?? 0,
      itemGroupId: group.id!,
      type: _selectedType ?? 0,
      itemImage: imageBytes ?? widget.item?.itemImage,
      hasTax: _hasTax,
      taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
      isStopped: _isStopped,
      stopDate: _isStopped ? DateTime.now().toString() : null,
      itemDescription: _description.trim().isEmpty ? null : _description.trim(),
      itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
      createdAt:
          widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
      createdBy: 1,
      updatedAt: widget.isEditing ? DateTime.now().toString() : "",
    );

    final itemWithUnits = ItemWithUnits(item: itemEntity, units: _units);

    final success = await _itemsController.addOrUpdateItem(
      isEditing: widget.isEditing,
      itemWithUnits: itemWithUnits,
    );

    if (success) {
      Get.back();
      MessageServiceProvider.snackBar(
        toastType: ToastType.success,
        message: 'تم حفظ الصنف والوحدات بنجاح',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        color: context.background,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(context),
            Expanded(child: _buildContent()),
            _buildNavigationButtons(),
            const SizedBox(height: 16),
          ],
        ),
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
        Row(
          children: [
            Text(
              _currentStep == 0
                  ? widget.isEditing
                      ? "تعديل الصنف"
                      : "إضافة صنف جديد"
                  : "إضافة وحدات الصنف",
              style: context.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildContent() {
    return PageView(
      controller: _pageController,
      physics: const NeverScrollableScrollPhysics(),
      children: [_buildStep1(), _buildStep2()],
    );
  }

  Widget _buildStep1() {
    // final groupNames = _getGroupNames();
    // final typeNames = _getItemTypesNames();

    return SingleChildScrollView(
      child: Column(
        children: [
          // التصنيف والكود
          Row(
            children: [
              Expanded(
                flex: 2,
                child: CustomDropdown<String>(
                  items: _itemGroupsController.groupNames,
                  value: _selectedGroupName,
                  onChanged: (value) async {
                    final group = _itemGroupsController.findByName(value ?? "");
                    final itemCode = await _itemsController.fetchItemCode(
                      group.id ?? 0,
                    );
                    setState(() {
                      _selectedGroupName = value!;

                      _itemCodeController.text = itemCode.toString();
                    });
                  },
                  itemBuilder: (item) => item,
                  title: 'التصنيف *',
                  hint:
                      _itemGroupsController.groupNames.isEmpty
                          ? 'لا توجد تصنيفات'
                          : 'اختر التصنيف',
                  enabled: _itemGroupsController.groupNames.isNotEmpty,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DSInputField(
                  title: 'كود الصنف *',
                  enabled: false,
                  hint: 'الكود',
                  controller: _itemCodeController,
                  onChanged:
                      (value) =>
                          setState(() => _itemCodeController.text = value),
                  type: DSInputType.number,
                ),
              ),
            ],
          ),

          // اسم الصنف
          DSInputField(
            title: 'اسم الصنف *',
            hint: 'أدخل اسم الصنف',
            initialValue: _name,
            onChanged: (value) => setState(() => _name = value),
          ),

          // الاسم الإنجليزي
          DSInputField(
            title: 'اسم الصنف (إنجليزي)',
            hint: 'أدخل الاسم بالإنجليزية',
            initialValue: _enName,
            onChanged: (value) => setState(() => _enName = value),
          ),
          const SizedBox(height: 10),

          // صف الصورة والنوع والباركود
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // الصورة
              _buildImageSection(),
              const SizedBox(width: 14),
              // النوع والباركود
              Expanded(
                child: Column(
                  children: [
                    Obx(
                      () => CustomDropdown<String>(
                        marginTop: 0,
                        items: _itemTypeController.typeNames,
                        value: _selectedTypeName,
                        onChanged: (value) {
                          _selectedType =
                              _itemTypeController.findByName(value ?? "").id;
                          setState(() {
                            _selectedTypeName = value ?? "";
                          });
                        },
                        itemBuilder: (item) => item,
                        title: 'نوع الصنف',
                        hint: 'اختر نوع الصنف',
                      ),
                    ),
                    DSInputField(
                      title: 'الباركود',
                      hint: 'أدخل الباركود',
                      initialValue: _barcode,
                      onChanged: (value) => setState(() => _barcode = value),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // الضريبة
          Row(
            children: [
              Expanded(
                child: LabeledCheckbox(
                  value: _hasTax,
                  hasBorder: false,
                  label: 'خاضع للضريبة',
                  onChanged: (val) => setState(() => _hasTax = val ?? false),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DSInputField(
                  hint: '0.0',
                  enabled: _hasTax,
                  initialValue: _taxRate,
                  onChanged: (value) => setState(() => _taxRate = value),
                  type: DSInputType.number,
                ),
              ),
            ],
          ),

          // الوصف
          DSInputField(
            title: 'وصف الصنف',
            hint: 'اكتب وصفاً للصنف...',
            initialValue: _description,
            onChanged: (value) => setState(() => _description = value),
            maxLines: 3,
          ),

          // إيقاف الصنف
          LabeledCheckbox(
            marginTop: 8,
            value: _isStopped,
            label: 'إيقاف الصنف',
            onChanged: (val) => setState(() => _isStopped = val ?? false),
          ),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Text(
          //   "إضافة وحدات للصنف",
          //   style: context.titleMedium?.copyWith(
          //     fontWeight: FontWeight.bold,
          //     color: context.primaryColor,
          //   ),
          // ),
          // const SizedBox(height: 8),
          // Text(
          //   "أضف أسعار وخصائص كل وحدة للصنف",
          //   style: context.bodyMedium?.copyWith(color: context.textSecondary),
          //   textAlign: TextAlign.center,
          // ),
          // const SizedBox(height: 20),

          // // عرض الوحدات المضافة
          // if (_units.isNotEmpty) ...[
          //   ..._units.asMap().entries.map((entry) {
          //     final index = entry.key;
          //     final unit = entry.value;
          //     return _buildUnitCard(index, unit);
          //   }),
          //   const SizedBox(height: 16),
          // ],
          ItemUnitsExpandedSection(
            units: _units,
            onRemoveUnit: (index) {
              // معالجة حذف الوحدة
              _removeUnit(index);
            },
            onUpdateUnit: (index, updatedUnit) {
              // معالجة تحديث الوحدة
              _updateUnit(index, updatedUnit);
            },
            onAddUnit: _openAddUnitDialog, // تمرير دالة إضافة الوحدة
          ),

          // رسالة إذا لم تكن هناك وحدات
          if (_units.isEmpty) ...[
            const SizedBox(height: 40),
            Icon(
              Icons.inventory_2_outlined,
              size: 64,
              color: context.textDisabledColor,
            ),
            const SizedBox(height: 16),
            Text(
              "لم يتم إضافة أي وحدات بعد",
              style: context.bodyLarge?.copyWith(color: context.textSecondary),
            ),
            const SizedBox(height: 8),
            Text(
              "انقر على زر 'إضافة وحدة جديدة' لبدء إضافة الوحدات",
              style: context.bodySmall?.copyWith(
                color: context.textDisabledColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            // زر إضافة وحدة جديدة
            DSButton(
              variant: DSButtonVariant.outlined,
              onPressed: _openAddUnitDialog,
              label: "إضافة وحدة جديدة",
              icon: Icons.add,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      children: [
        Expanded(
          flex: _currentStep == 0 ? 2 : 1,
          child: DSButton(
            variant: DSButtonVariant.secondary,
            onPressed: () {
              if (_currentStep == 0) {
                Get.back();
              } else if (_currentStep == 1) {
                _previousStep();
              }
            },
            label: _currentStep == 0 ? "إلغاء" : "رجوع",
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: _currentStep == 0 ? 2 : 1,
          child: DSButton(
            onPressed: () {
              if (_currentStep == 0) {
                _nextStep();
              } else if (_currentStep == 1) {
                _saveAll();
              }
            },
            label: _currentStep == 0 ? "التالي" : "حفظ الكل",
          ),
        ),
      ],
    );
  }

  Widget _buildImageSection() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 120,
        width: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: context.outlineColor.withOpacity(0.4),
            width: 1.5,
          ),
          color: context.primaryContainer.withOpacity(0.3),
          image:
              _selectedImage != null
                  ? DecorationImage(
                    image: FileImage(_selectedImage!),
                    fit: BoxFit.cover,
                  )
                  : widget.item?.itemImage != null
                  ? DecorationImage(
                    image: MemoryImage(widget.item!.itemImage!),
                    fit: BoxFit.cover,
                  )
                  : null,
        ),
        child:
            _selectedImage == null && widget.item?.itemImage == null
                ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate_outlined,
                      color: context.primaryColor,
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "إضافة صورة",
                      style: context.bodySmall?.copyWith(
                        color: context.textSecondary,
                      ),
                    ),
                  ],
                )
                : Stack(
                  children: [
                    Positioned(
                      top: 4,
                      right: 4,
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
    );
  }

  Widget _buildUnitCard(int index, ItemUnitEntity unit) {
    final unitInfo = _unitGuidesController.unitGuides.firstWhere(
      (opt) => opt.id == unit.itemUnitId,
      orElse: () => UnitGuideEntity.empty(),
    );

    int _selectedPriceType = 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "الوحدة ${index + 1} - ${unitInfo.unitName}",
              style: context.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: () => _removeUnit(index),
              icon: Icon(
                Icons.delete_outline,
                color: context.errorColor,
                size: 20,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // الأزرار المرقمة للأسعار
        Row(
          children: [
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    child: _buildPriceTypeButton(
                      number: 1,
                      title: 'سعر البيع',
                      isSelected: _selectedPriceType == 1,
                      onTap: () {
                        setState(() {
                          _selectedPriceType = 1;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _buildPriceTypeButton(
                      number: 2,
                      title: 'سعر الجملة',
                      isSelected: _selectedPriceType == 2,
                      onTap: () {
                        setState(() {
                          _selectedPriceType = 2;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _buildPriceTypeButton(
                      number: 3,
                      title: 'سعر خاص',
                      isSelected: _selectedPriceType == 3,
                      onTap: () {
                        setState(() {
                          _selectedPriceType = 3;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 1,
              child: GestureDetector(
                onTap: () {
                  _showPriceDialog(
                    _selectedPriceType,
                    _getPriceTitle(_selectedPriceType),
                    _getPriceValue(unit, _selectedPriceType).toString(),
                    (value) {
                      _updatePrice(unit, index, _selectedPriceType, value);
                    },
                  );
                },
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: context.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: context.primaryColor.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _getPriceValue(unit, _selectedPriceType).toString(),
                          style: context.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: context.primaryColor,
                          ),
                        ),
                        Text(
                          'ريال',
                          style: context.bodySmall?.copyWith(
                            color: context.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // معلومات إضافية
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'عامل التحويل: ${unit.unitFactor ?? 1}',
                    style: context.bodySmall?.copyWith(
                      color: context.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'التكلفة: ${unit.intialCost}',
                    style: context.bodySmall?.copyWith(
                      color: context.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Icon(
                      unit.unitBuy == true ? Icons.check_circle : Icons.cancel,
                      size: 16,
                      color:
                          unit.unitBuy == true
                              ? context.successColor
                              : context.errorColor,
                    ),
                    const SizedBox(width: 4),
                    Text('شراء', style: context.bodySmall),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      unit.unitorders == true
                          ? Icons.check_circle
                          : Icons.cancel,
                      size: 16,
                      color:
                          unit.unitorders == true
                              ? context.successColor
                              : context.errorColor,
                    ),
                    const SizedBox(width: 4),
                    Text('بيع', style: context.bodySmall),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPriceTypeButton({
    required int number,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: isSelected ? context.primaryColor : context.onBackground,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color:
                isSelected
                    ? context.primaryColor
                    : context.outlineColor.withOpacity(0.3),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$number',
              style: context.bodySmall?.copyWith(
                color: isSelected ? Colors.white : context.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: context.bodySmall?.copyWith(
                color: isSelected ? Colors.white : context.textSecondary,
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  String _getPriceTitle(int priceType) {
    switch (priceType) {
      case 1:
        return 'سعر البيع';
      case 2:
        return 'سعر الجملة';
      case 3:
        return 'سعر خاص';
      default:
        return 'سعر البيع';
    }
  }

  int _getPriceValue(ItemUnitEntity unit, int priceType) {
    switch (priceType) {
      case 1:
        return unit.retailPrice;
      case 2:
        return unit.wholeordersprice;
      case 3:
        return unit.spacialPrice ?? 0;
      default:
        return unit.retailPrice;
    }
  }

  void _updatePrice(
    ItemUnitEntity unit,
    int index,
    int priceType,
    String value,
  ) {
    final intValue = int.tryParse(value) ?? 0;
    ItemUnitEntity updatedUnit;

    switch (priceType) {
      case 1:
        updatedUnit = unit.copyWith(retailPrice: intValue);
        break;
      case 2:
        updatedUnit = unit.copyWith(wholeordersprice: intValue);
        break;
      case 3:
        updatedUnit = unit.copyWith(spacialPrice: intValue);
        break;
      default:
        updatedUnit = unit.copyWith(retailPrice: intValue);
    }

    _updateUnit(index, updatedUnit);
  }

  void _showPriceDialog(
    int number,
    String title,
    String currentValue,
    Function(String) onChanged,
  ) {
    TextEditingController controller = TextEditingController(
      text: currentValue,
    );

    Get.dialog(
      AlertDialog(
        title: Text('$number - $title'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: 'أدخل السعر',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('إلغاء')),
          TextButton(
            onPressed: () {
              onChanged(controller.text);
              Get.back();
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
}
