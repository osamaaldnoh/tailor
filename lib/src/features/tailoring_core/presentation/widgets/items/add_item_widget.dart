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
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_unit/item_unit_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/items/add_item_units_widget.dart';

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
  String _itemCode = '';
  String _description = '';
  String _barcode = '';
  String _taxRate = '0.0';
  String _selectedGroupName = '';
  int? _selectedType;
  bool _hasTax = false;
  bool _isStopped = false;

  // بيانات الخطوة الثانية (الوحدات)
  final List<ItemUnitEntity> _units = [];

  int _currentStep = 0;
  final List<Map<String, dynamic>> _typeOptions = [
    {'value': 0, 'label': 'عادي'},
    {'value': 1, 'label': 'إلكتروني'},
    {'value': 2, 'label': 'خدمي'},
  ];

  @override
  void initState() {
    super.initState();
    _initializeForm();
  }

  void _initializeForm() {
    if (widget.item != null) {
      _name = widget.item!.name;
      _enName = widget.item!.enName ?? '';
      _itemCode = widget.item!.itemCode.toString();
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

  List<String> _getGroupNames() {
    return _itemGroupsController.itemGroups
        .where((group) => group.status == true)
        .map((group) => group.name)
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
      itemCode: int.tryParse(_itemCode) ?? 0,
      itemGroupId: 1,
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

    if (_itemCode.trim().isEmpty) {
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
      if (unit.wholeSaleprice <= 0) {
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
      itemCode: int.tryParse(_itemCode) ?? 0,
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
    final groupNames = _getGroupNames();

    return SingleChildScrollView(
      child: Column(
        children: [
          // التصنيف والكود
          Row(
            children: [
              Expanded(
                flex: 2,
                child: CustomDropdown<String>(
                  items: groupNames,
                  value: _selectedGroupName,
                  onChanged: (value) async {
                    final group = _itemGroupsController.findByName(
                      _selectedGroupName,
                    );
                    final itemCode = await _itemsController.fetchItemCode(
                      group.id ?? 0,
                    );
                    setState(() {
                      _selectedGroupName = value!;

                      _itemCode = itemCode.toString();
                      print(_itemCode);
                    });
                  },
                  itemBuilder: (item) => item,
                  title: 'التصنيف *',
                  hint: groupNames.isEmpty ? 'لا توجد تصنيفات' : 'اختر التصنيف',
                  enabled: groupNames.isNotEmpty,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DSInputField(
                  title: 'كود الصنف *',
                  enabled: false,
                  hint: 'الكود',
                  initialValue: _itemCode,
                  onChanged: (value) => setState(() => _itemCode = value),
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
                    CustomDropdown<int?>(
                      marginTop: 0,
                      items:
                          _typeOptions
                              .map((option) => option['value'] as int?)
                              .toList(),
                      value: _selectedType,
                      onChanged: (value) {
                        setState(() {
                          _selectedType = value;
                        });
                      },
                      itemBuilder: (item) {
                        final option = _typeOptions.firstWhere(
                          (opt) => opt['value'] == item,
                          orElse: () => {'value': 0, 'label': 'عادي'},
                        );
                        return option['label'] as String;
                      },
                      title: 'نوع الصنف',
                      hint: 'اختر نوع الصنف',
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
          Text(
            "إضافة وحدات للصنف",
            style: context.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: context.primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "أضف أسعار وخصائص كل وحدة للصنف",
            style: context.bodyMedium?.copyWith(color: context.textSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),

          // عرض الوحدات المضافة
          if (_units.isNotEmpty) ...[
            ..._units.asMap().entries.map((entry) {
              final index = entry.key;
              final unit = entry.value;
              return _buildUnitCard(index, unit);
            }),
            const SizedBox(height: 16),
          ],

          // زر إضافة وحدة جديدة
          DSButton(
            variant: DSButtonVariant.outlined,
            onPressed: _openAddUnitDialog,
            label: "إضافة وحدة جديدة",
            icon: Icons.add,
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
                      unit.unitSale == true ? Icons.check_circle : Icons.cancel,
                      size: 16,
                      color:
                          unit.unitSale == true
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
        return unit.wholeSaleprice;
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
        updatedUnit = unit.copyWith(wholeSaleprice: intValue);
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
// import 'dart:io';
// import 'dart:typed_data';

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:tailoring/src/core/constants/constants.dart';
// import 'package:tailoring/src/core/enums/button_variant.dart';
// import 'package:tailoring/src/core/enums/input_type.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_with_units_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_unit/item_unit_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/widgets/items/add_item_units_widget.dart';

// class AddItemWithUnitsWidget extends StatefulWidget {
//   final ItemEntity? item;
//   final bool isEditing;
//   final List<ItemUnitEntity>? initialUnits;

//   const AddItemWithUnitsWidget({
//     super.key,
//     this.item,
//     this.isEditing = false,
//     this.initialUnits,
//   });

//   @override
//   State<AddItemWithUnitsWidget> createState() => _AddItemWithUnitsWidgetState();
// }

// class _AddItemWithUnitsWidgetState extends State<AddItemWithUnitsWidget> {
//   final ItemController _itemsController = Get.find<ItemController>();
//   final ItemGroupController _itemGroupsController =
//       Get.find<ItemGroupController>();
//   final ImagePicker _picker = ImagePicker();
//   final PageController _pageController = PageController();

//   // بيانات الخطوة الأولى (الصنف)
//   File? _selectedImage;
//   String _name = '';
//   String _enName = '';
//   String _itemCode = '';
//   String _description = '';
//   String _barcode = '';
//   String _taxRate = '0.0';
//   String _selectedGroupName = '';
//   int? _selectedType;
//   bool _hasTax = false;
//   bool _isStopped = false;

//   // بيانات الخطوة الثانية (الوحدات)
//   final List<ItemUnitEntity> _units = [];

//   int _currentStep = 0;
//   final List<Map<String, dynamic>> _typeOptions = [
//     {'value': 0, 'label': 'عادي'},
//     {'value': 1, 'label': 'إلكتروني'},
//     {'value': 2, 'label': 'خدمي'},
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _initializeForm();
//   }

//   void _initializeForm() {
//     if (widget.item != null) {
//       _name = widget.item!.name;
//       _enName = widget.item!.enName ?? '';
//       _itemCode = widget.item!.itemCode.toString();
//       _description = widget.item!.itemDescription ?? '';
//       _barcode = widget.item!.itemBarcode ?? '';
//       _taxRate = widget.item!.taxRate?.toString() ?? '0.0';
//       _selectedType = widget.item!.type;
//       _hasTax = widget.item!.hasTax ?? false;
//       _isStopped = widget.item!.isStopped ?? false;

//       if (widget.item!.itemGroupId != 0) {
//         final group = _itemGroupsController.findById(widget.item!.itemGroupId);
//         _selectedGroupName = group?.name ?? '';
//       }
//     }

//     // تحميل الوحدات المسبقة إذا كانت موجودة
//     if (widget.initialUnits != null && widget.initialUnits!.isNotEmpty) {
//       _units.addAll(widget.initialUnits!);
//     }
//   }

//   List<String> _getGroupNames() {
//     return _itemGroupsController.itemGroups
//         .where((group) => group.status == true)
//         .map((group) => group.name)
//         .toList();
//   }

//   Future<void> _pickImage() async {
//     final picked = await _picker.pickImage(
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

//   void _openAddUnitDialog() async {
//     final result = await Get.bottomSheet<ItemUnitEntity>(
//       AddItemUnitsWidget(item: _createItemEntity()),
//       isScrollControlled: true,
//     );

//     if (result != null) {
//       setState(() {
//         _units.add(result);
//       });
//     }
//   }

//   ItemEntity _createItemEntity() {
//     return ItemEntity(
//       id: widget.isEditing ? widget.item!.id : null,
//       name: _name.trim(),
//       enName: _enName.trim().isEmpty ? null : _enName.trim(),
//       itemCode: int.tryParse(_itemCode) ?? 0,
//       itemGroupId: _getSelectedGroupId(),
//       type: _selectedType ?? 0,
//       itemImage: widget.item?.itemImage,
//       hasTax: _hasTax,
//       taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
//       isStopped: _isStopped,
//       stopDate: _isStopped ? DateTime.now().toString() : null,
//       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
//       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
//       createdAt:
//           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
//       createdBy: 1,
//       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
//     );
//   }

//   int _getSelectedGroupId() {
//     final group = _itemGroupsController.findByName(_selectedGroupName);
//     return group.id ?? 0;
//   }

//   void _removeUnit(int index) {
//     setState(() {
//       _units.removeAt(index);
//     });
//   }

//   void _updateUnit(int index, ItemUnitEntity updatedUnit) {
//     setState(() {
//       _units[index] = updatedUnit;
//     });
//   }

//   void _nextStep() {
//     if (_currentStep == 0 && _validateStep1()) {
//       _pageController.nextPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//       setState(() {
//         _currentStep = 1;
//       });
//     }
//   }

//   void _previousStep() {
//     if (_currentStep == 1) {
//       _pageController.previousPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//       setState(() {
//         _currentStep = 0;
//       });
//     }
//   }

//   bool _validateStep1() {
//     if (_name.isEmpty) {
//       Get.snackbar('خطأ', 'يرجى إدخال اسم الصنف');
//       return false;
//     }
//     if (_itemCode.isEmpty) {
//       Get.snackbar('خطأ', 'يرجى إدخال كود الصنف');
//       return false;
//     }
//     if (_selectedGroupName.isEmpty) {
//       Get.snackbar('خطأ', 'يرجى اختيار التصنيف');
//       return false;
//     }
//     return true;
//   }

//   bool _validateStep2() {
//     if (_units.isEmpty) {
//       Get.snackbar('خطأ', 'يرجى إضافة وحدة واحدة على الأقل');
//       return false;
//     }

//     for (int i = 0; i < _units.length; i++) {
//       final unit = _units[i];
//       if (unit.retailPrice <= 0) {
//         Get.snackbar('خطأ', 'يرجى إدخال سعر البيع للوحدة ${i + 1}');
//         return false;
//       }
//       if (unit.wholeSaleprice <= 0) {
//         Get.snackbar('خطأ', 'يرجى إدخال سعر الجملة للوحدة ${i + 1}');
//         return false;
//       }
//     }
//     return true;
//   }

//   Future<void> _saveAll() async {
//     if (!_validateStep2()) return;

//     final group = _itemGroupsController.findByName(_selectedGroupName);
//     if (group.id == null) {
//       Get.snackbar('خطأ', 'مجموعة الصنف غير صحيحة');
//       return;
//     }

//     Uint8List? imageBytes;
//     if (_selectedImage != null) {
//       imageBytes = await _selectedImage!.readAsBytes();
//     }

//     final itemEntity = ItemEntity(
//       id: widget.isEditing ? widget.item!.id : null,
//       name: _name.trim(),
//       enName: _enName.trim().isEmpty ? null : _enName.trim(),
//       itemCode: int.tryParse(_itemCode) ?? 0,
//       itemGroupId: group.id!,
//       type: _selectedType ?? 0,
//       itemImage: imageBytes ?? widget.item?.itemImage,
//       hasTax: _hasTax,
//       taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
//       isStopped: _isStopped,
//       stopDate: _isStopped ? DateTime.now().toString() : null,
//       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
//       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
//       createdAt:
//           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
//       createdBy: 1,
//       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
//     );

//     // حفظ الصنف والوحدات
//     final success = await _itemsController.addOrUpdateItem(
//       isEditing: widget.isEditing,
//       itemWithUnits: ItemWithUnits(item: itemEntity, units: _units),
//     );

//     if (success) {
//       Get.back();
//       Get.snackbar('نجاح', 'تم حفظ الصنف والوحدات بنجاح');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.85,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(20),
//           topRight: Radius.circular(20),
//         ),
//         color: context.background,
//       ),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             _buildHeader(context),
//             Expanded(child: _buildContent()),
//             _buildNavigationButtons(),
//             const SizedBox(height: 16),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader(BuildContext context) {
//     return Column(
//       children: [
//         const SizedBox(height: 12),
//         Container(
//           width: 40,
//           height: 4,
//           decoration: BoxDecoration(
//             color: context.outlineColor.withOpacity(0.4),
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         const SizedBox(height: 16),
//         Row(
//           children: [
//             Text(
//               _currentStep == 0
//                   ? widget.isEditing
//                       ? "تعديل الصنف"
//                       : "إضافة صنف جديد"
//                   : "إضافة وحدات الصنف",
//               style: context.titleMedium?.copyWith(fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//       ],
//     );
//   }

//   Widget _buildContent() {
//     return PageView(
//       controller: _pageController,
//       physics: const NeverScrollableScrollPhysics(),
//       children: [_buildStep1(), _buildStep2()],
//     );
//   }

//   Widget _buildStep1() {
//     final groupNames = _getGroupNames();

//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           // التصنيف والكود
//           Row(
//             children: [
//               Expanded(
//                 flex: 2,
//                 child: CustomDropdown<String>(
//                   items: groupNames,
//                   value: _selectedGroupName,
//                   onChanged: (value) {
//                     setState(() {
//                       _selectedGroupName = value!;
//                     });
//                   },
//                   itemBuilder: (item) => item,
//                   title: 'التصنيف *',
//                   hint: groupNames.isEmpty ? 'لا توجد تصنيفات' : 'اختر التصنيف',
//                   enabled: groupNames.isNotEmpty,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: DSInputField(
//                   title: 'كود الصنف *',
//                   hint: 'الكود',
//                   initialValue: _itemCode,
//                   onChanged: (value) => setState(() => _itemCode = value),
//                   type: DSInputType.number,
//                 ),
//               ),
//             ],
//           ),

//           // اسم الصنف
//           DSInputField(
//             title: 'اسم الصنف *',
//             hint: 'أدخل اسم الصنف',
//             initialValue: _name,
//             onChanged: (value) => setState(() => _name = value),
//           ),

//           // الاسم الإنجليزي
//           DSInputField(
//             title: 'اسم الصنف (إنجليزي)',
//             hint: 'أدخل الاسم بالإنجليزية',
//             initialValue: _enName,
//             onChanged: (value) => setState(() => _enName = value),
//           ),
//           const SizedBox(height: 10),

//           // صف الصورة والنوع والباركود
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               // الصورة
//               _buildImageSection(),
//               const SizedBox(width: 14),
//               // النوع والباركود
//               Expanded(
//                 child: Column(
//                   children: [
//                     CustomDropdown<int?>(
//                       marginTop: 0,
//                       items:
//                           _typeOptions
//                               .map((option) => option['value'] as int?)
//                               .toList(),
//                       value: _selectedType,
//                       onChanged: (value) {
//                         setState(() {
//                           _selectedType = value;
//                         });
//                       },
//                       itemBuilder: (item) {
//                         final option = _typeOptions.firstWhere(
//                           (opt) => opt['value'] == item,
//                           orElse: () => {'value': 0, 'label': 'عادي'},
//                         );
//                         return option['label'] as String;
//                       },
//                       title: 'نوع الصنف',
//                       hint: 'اختر نوع الصنف',
//                     ),
//                     DSInputField(
//                       title: 'الباركود',
//                       hint: 'أدخل الباركود',
//                       initialValue: _barcode,
//                       onChanged: (value) => setState(() => _barcode = value),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),

//           // الضريبة
//           Row(
//             children: [
//               Expanded(
//                 child: LabeledCheckbox(
//                   value: _hasTax,
//                   hasBorder: false,
//                   label: 'خاضع للضريبة',
//                   onChanged: (val) => setState(() => _hasTax = val ?? false),
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: DSInputField(
//                   hint: '0.0',
//                   enabled: _hasTax,
//                   initialValue: _taxRate,
//                   onChanged: (value) => setState(() => _taxRate = value),
//                   type: DSInputType.number,
//                 ),
//               ),
//             ],
//           ),

//           // الوصف
//           DSInputField(
//             title: 'وصف الصنف',
//             hint: 'اكتب وصفاً للصنف...',
//             initialValue: _description,
//             onChanged: (value) => setState(() => _description = value),
//             maxLines: 3,
//           ),

//           // إيقاف الصنف
//           LabeledCheckbox(
//             marginTop: 8,
//             value: _isStopped,
//             label: 'إيقاف الصنف',
//             onChanged: (val) => setState(() => _isStopped = val ?? false),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStep2() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           Text(
//             "إضافة وحدات للصنف",
//             style: context.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//               color: context.primaryColor,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             "أضف أسعار وخصائص كل وحدة للصنف",
//             style: context.bodyMedium?.copyWith(color: context.textSecondary),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 20),

//           // عرض الوحدات المضافة
//           if (_units.isNotEmpty) ...[
//             ..._units.asMap().entries.map((entry) {
//               final index = entry.key;
//               final unit = entry.value;
//               return _buildUnitCard(index, unit);
//             }),
//             const SizedBox(height: 16),
//           ],

//           // زر إضافة وحدة جديدة
//           DSButton(
//             variant: DSButtonVariant.outlined,
//             onPressed: _openAddUnitDialog,
//             label: "إضافة وحدة جديدة",
//             icon: Icons.add,
//           ),

//           // رسالة إذا لم تكن هناك وحدات
//           if (_units.isEmpty) ...[
//             const SizedBox(height: 40),
//             Icon(
//               Icons.inventory_2_outlined,
//               size: 64,
//               color: context.textDisabledColor,
//             ),
//             const SizedBox(height: 16),
//             Text(
//               "لم يتم إضافة أي وحدات بعد",
//               style: context.bodyLarge?.copyWith(color: context.textSecondary),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "انقر على زر 'إضافة وحدة جديدة' لبدء إضافة الوحدات",
//               style: context.bodySmall?.copyWith(
//                 color: context.textDisabledColor,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildNavigationButtons() {
//     return Row(
//       children: [
//         Expanded(
//           flex: _currentStep == 0 ? 2 : 1,
//           child: DSButton(
//             variant: DSButtonVariant.secondary,
//             onPressed: () {
//               if (_currentStep == 0) {
//                 Get.back();
//               } else if (_currentStep == 1) {
//                 _previousStep();
//               }
//             },
//             label: _currentStep == 0 ? "إلغاء" : "رجوع",
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           flex: _currentStep == 0 ? 2 : 1,
//           child: DSButton(
//             onPressed: () {
//               if (_currentStep == 0) {
//                 _nextStep();
//               } else if (_currentStep == 1) {
//                 _saveAll();
//               }
//             },
//             label: _currentStep == 0 ? "التالي" : "حفظ الكل",
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildImageSection() {
//     return GestureDetector(
//       onTap: _pickImage,
//       child: Container(
//         height: 120,
//         width: 120,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: context.outlineColor.withOpacity(0.4),
//             width: 1.5,
//           ),
//           color: context.primaryContainer.withOpacity(0.3),
//           image:
//               _selectedImage != null
//                   ? DecorationImage(
//                     image: FileImage(_selectedImage!),
//                     fit: BoxFit.cover,
//                   )
//                   : widget.item?.itemImage != null
//                   ? DecorationImage(
//                     image: MemoryImage(widget.item!.itemImage!),
//                     fit: BoxFit.cover,
//                   )
//                   : null,
//         ),
//         child:
//             _selectedImage == null && widget.item?.itemImage == null
//                 ? Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.add_photo_alternate_outlined,
//                       color: context.primaryColor,
//                       size: 32,
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       "إضافة صورة",
//                       style: context.bodySmall?.copyWith(
//                         color: context.textSecondary,
//                       ),
//                     ),
//                   ],
//                 )
//                 : Stack(
//                   children: [
//                     Positioned(
//                       top: 4,
//                       right: 4,
//                       child: GestureDetector(
//                         onTap: _removeImage,
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.6),
//                             shape: BoxShape.circle,
//                           ),
//                           padding: const EdgeInsets.all(4),
//                           child: const Icon(
//                             Icons.close,
//                             color: Colors.white,
//                             size: 16,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//       ),
//     );
//   }

//   Widget _buildUnitCard(int index, ItemUnitEntity unit) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: context.outlineColor.withOpacity(0.3)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "الوحدة ${index + 1}",
//                 style: context.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
//               ),
//               IconButton(
//                 onPressed: () => _removeUnit(index),
//                 icon: Icon(
//                   Icons.delete_outline,
//                   color: context.errorColor,
//                   size: 20,
//                 ),
//                 padding: EdgeInsets.zero,
//                 constraints: const BoxConstraints(),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Row(
//             children: [
//               Expanded(child: Text('سعر البيع: ${unit.retailPrice}')),
//               Expanded(child: Text('سعر الجملة: ${unit.wholeSaleprice}')),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Row(
//             children: [
//               Expanded(child: Text('التكلفة: ${unit.intialCost}')),
//               Expanded(child: Text('الخصم: ${unit.itemDiscount}%')),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// // import 'dart:io';
// // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:tailoring/src/core/constants/constants.dart';
// // import 'package:tailoring/src/core/enums/button_variant.dart';
// // import 'package:tailoring/src/core/enums/input_type.dart';
// // import 'package:tailoring/src/core/enums/status.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/extensions/style_context.dart';
// // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/widgets/items/add_item_units_widget.dart';

// // class AddItemWithUnitsWidget extends StatefulWidget {
// //   final ItemEntity? item;
// //   final bool isEditing;
// //   final List<ItemUnitEntity>? initialUnits;

// //   const AddItemWithUnitsWidget({
// //     super.key,
// //     this.item,
// //     this.isEditing = false,
// //     this.initialUnits,
// //   });

// //   @override
// //   State<AddItemWithUnitsWidget> createState() => _AddItemWithUnitsWidgetState();
// // }

// // class _AddItemWithUnitsWidgetState extends State<AddItemWithUnitsWidget> {
// //   final ItemController _itemsController = Get.find<ItemController>();
// //   final ItemGroupController _itemGroupsController =
// //       Get.find<ItemGroupController>();
// //   final ImagePicker _picker = ImagePicker();
// //   final PageController _pageController = PageController();

// //   // بيانات الخطوة الأولى (الصنف)
// //   File? _selectedImage;
// //   String _name = '';
// //   String _enName = '';
// //   String _itemCode = '';
// //   String _description = '';
// //   String _barcode = '';
// //   String _taxRate = '0.0';
// //   String _selectedGroupName = '';
// //   int? _selectedType;
// //   bool _hasTax = false;
// //   bool _isStopped = false;

// //   // بيانات الخطوة الثانية (الوحدات)
// //   final List<ItemUnitEntity> _units = [];
// //   final List<Map<String, dynamic>> _unitOptions = [
// //     {'id': 1, 'name': 'قطعة', 'factor': 1},
// //     {'id': 2, 'name': 'كرتون', 'factor': 24},
// //     {'id': 3, 'name': 'علبة', 'factor': 12},
// //     {'id': 4, 'name': 'زوج', 'factor': 1},
// //     {'id': 5, 'name': 'متر', 'factor': 1},
// //   ];

// //   int _currentStep = 0;
// //   final List<Map<String, dynamic>> _typeOptions = [
// //     {'value': 0, 'label': 'عادي'},
// //     {'value': 1, 'label': 'إلكتروني'},
// //     {'value': 2, 'label': 'خدمي'},
// //   ];

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeForm();
// //   }

// //   void _initializeForm() {
// //     if (widget.item != null) {
// //       _name = widget.item!.name;
// //       _enName = widget.item!.enName ?? '';
// //       _itemCode = widget.item!.itemCode.toString();
// //       _description = widget.item!.itemDescription ?? '';
// //       _barcode = widget.item!.itemBarcode ?? '';
// //       _taxRate = widget.item!.taxRate?.toString() ?? '0.0';
// //       _selectedType = widget.item!.type;
// //       _hasTax = widget.item!.hasTax ?? false;
// //       _isStopped = widget.item!.isStopped ?? false;

// //       if (widget.item!.itemGroupId != 0) {
// //         final group = _itemGroupsController.findById(widget.item!.itemGroupId);
// //         _selectedGroupName = group?.name ?? '';
// //       }
// //     }

// //     // تحميل الوحدات المسبقة إذا كانت موجودة
// //     if (widget.initialUnits != null && widget.initialUnits!.isNotEmpty) {
// //       _units.addAll(widget.initialUnits!);
// //     }
// //   }

// //   List<String> _getGroupNames() {
// //     return _itemGroupsController.itemGroups
// //         .where((group) => group.status == true)
// //         .map((group) => group.name)
// //         .toList();
// //   }

// //   Future<void> _pickImage() async {
// //     final picked = await _picker.pickImage(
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

// //   void _openAddUnitDialog() async {
// //     Uint8List? imageBytes;
// //     if (_selectedImage != null) {
// //       imageBytes = await _selectedImage!.readAsBytes();
// //     }

// //     final itemEntity = ItemEntity(
// //       id: widget.isEditing ? widget.item!.id : null,
// //       name: _name.trim(),
// //       enName: _enName.trim().isEmpty ? null : _enName.trim(),
// //       itemCode: int.tryParse(_itemCode) ?? 0,
// //       itemGroupId: 1,
// //       type: _selectedType ?? 0,
// //       itemImage: imageBytes ?? widget.item?.itemImage,
// //       hasTax: _hasTax,
// //       taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
// //       isStopped: _isStopped,
// //       stopDate: _isStopped ? DateTime.now().toString() : null,
// //       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
// //       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
// //       createdAt:
// //           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
// //       createdBy: 1,
// //       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
// //     );

// //     Get.bottomSheet(
// //       AddItemUnitsWidget(item: itemEntity),
// //       isScrollControlled: true,
// //     );
// //   }

// //   void _removeUnit(int index) {
// //     setState(() {
// //       _units.removeAt(index);
// //     });
// //   }

// //   void _updateUnit(int index, ItemUnitEntity updatedUnit) {
// //     setState(() {
// //       _units[index] = updatedUnit;
// //     });
// //   }

// //   void _nextStep() {
// //     if (_currentStep == 0 && _validateStep1()) {
// //       _pageController.nextPage(
// //         duration: const Duration(milliseconds: 300),
// //         curve: Curves.easeInOut,
// //       );
// //       setState(() {
// //         _currentStep = 1;
// //       });
// //     }
// //   }

// //   void _previousStep() {
// //     if (_currentStep == 1) {
// //       _pageController.previousPage(
// //         duration: const Duration(milliseconds: 300),
// //         curve: Curves.easeInOut,
// //       );
// //       setState(() {
// //         _currentStep = 0;
// //       });
// //     }
// //   }

// //   bool _validateStep1() {
// //     return true;
// //   }

// //   bool _validateStep2() {
// //     for (int i = 0; i < _units.length; i++) {
// //       final unit = _units[i];
// //       if (unit.retailPrice <= 0) {
// //         MessageServiceProvider.snackBar(
// //           toastType: ToastType.error,
// //           message: 'يرجى إدخال سعر البيع للوحدة ${i + 1}',
// //         );
// //         return false;
// //       }
// //       if (unit.wholeSaleprice <= 0) {
// //         MessageServiceProvider.snackBar(
// //           toastType: ToastType.error,
// //           message: 'يرجى إدخال سعر الجملة للوحدة ${i + 1}',
// //         );
// //         return false;
// //       }
// //     }
// //     return true;
// //   }

// //   Future<void> _saveAll() async {
// //     if (!_validateStep2()) return;

// //     final group = _itemGroupsController.findByName(_selectedGroupName);
// //     if (group.id == null) {
// //       MessageServiceProvider.snackBar(
// //         toastType: ToastType.error,
// //         message: 'مجموعة الصنف غير صحيحة',
// //       );
// //       return;
// //     }

// //     Uint8List? imageBytes;
// //     if (_selectedImage != null) {
// //       imageBytes = await _selectedImage!.readAsBytes();
// //     }

// //     final itemEntity = ItemEntity(
// //       id: widget.isEditing ? widget.item!.id : null,
// //       name: _name.trim(),
// //       enName: _enName.trim().isEmpty ? null : _enName.trim(),
// //       itemCode: int.tryParse(_itemCode) ?? 0,
// //       itemGroupId: group.id!,
// //       type: _selectedType ?? 0,
// //       itemImage: imageBytes ?? widget.item?.itemImage,
// //       hasTax: _hasTax,
// //       taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
// //       isStopped: _isStopped,
// //       stopDate: _isStopped ? DateTime.now().toString() : null,
// //       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
// //       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
// //       createdAt:
// //           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
// //       createdBy: 1,
// //       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
// //     );

// //     Get.back();
// //     MessageServiceProvider.snackBar(
// //       toastType: ToastType.success,
// //       message: 'تم حفظ الصنف والوحدات بنجاح',
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       constraints: BoxConstraints(
// //         maxHeight: MediaQuery.of(context).size.height * 0.85,
// //       ),
// //       decoration: BoxDecoration(
// //         borderRadius: const BorderRadius.only(
// //           topLeft: Radius.circular(20),
// //           topRight: Radius.circular(20),
// //         ),
// //         color: context.background,
// //       ),
// //       child: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             _buildHeader(context),
// //             Expanded(child: _buildContent()),
// //             _buildNavigationButtons(),
// //             SizedBox(height: 16),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildHeader(BuildContext context) {
// //     return Column(
// //       children: [
// //         const SizedBox(height: 12),
// //         Container(
// //           width: 40,
// //           height: 4,
// //           decoration: BoxDecoration(
// //             color: context.outlineColor.withOpacity(0.4),
// //             borderRadius: BorderRadius.circular(2),
// //           ),
// //         ),
// //         const SizedBox(height: 16),
// //         Row(
// //           children: [
// //             Text(
// //               _currentStep == 0
// //                   ? widget.isEditing
// //                       ? "تعديل الصنف"
// //                       : "إضافة صنف جديد"
// //                   : "إضافة وحدات الصنف",
// //               style: context.titleMedium?.copyWith(fontWeight: FontWeight.bold),
// //             ),
// //           ],
// //         ),
// //         const SizedBox(height: 8),
// //       ],
// //     );
// //   }

// //   Widget _buildContent() {
// //     return PageView(
// //       controller: _pageController,
// //       physics: const NeverScrollableScrollPhysics(),
// //       children: [_buildStep1(), _buildStep2()],
// //     );
// //   }

// //   Widget _buildStep1() {
// //     final groupNames = _getGroupNames();

// //     return SingleChildScrollView(
// //       child: Column(
// //         children: [
// //           // التصنيف والكود
// //           Row(
// //             children: [
// //               Expanded(
// //                 flex: 2,
// //                 child: CustomDropdown<String>(
// //                   items: groupNames,
// //                   value: _selectedGroupName,
// //                   onChanged: (value) {
// //                     setState(() {
// //                       _selectedGroupName = value!;
// //                     });
// //                   },
// //                   itemBuilder: (item) => item,
// //                   title: 'التصنيف *',
// //                   hint: groupNames.isEmpty ? 'لا توجد تصنيفات' : 'اختر التصنيف',
// //                   enabled: groupNames.isNotEmpty,
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: DSInputField(
// //                   title: 'كود الصنف *',
// //                   hint: 'الكود',
// //                   initialValue: _itemCode,
// //                   onChanged: (value) => setState(() => _itemCode = value),
// //                   type: DSInputType.number,
// //                 ),
// //               ),
// //             ],
// //           ),

// //           // اسم الصنف
// //           DSInputField(
// //             title: 'اسم الصنف *',
// //             hint: 'أدخل اسم الصنف',
// //             initialValue: _name,
// //             onChanged: (value) => setState(() => _name = value),
// //           ),

// //           // الاسم الإنجليزي
// //           DSInputField(
// //             title: 'اسم الصنف (إنجليزي)',
// //             hint: 'أدخل الاسم بالإنجليزية',
// //             initialValue: _enName,
// //             onChanged: (value) => setState(() => _enName = value),
// //           ),
// //           const SizedBox(height: 10),

// //           // صف الصورة والنوع والباركود
// //           Row(
// //             crossAxisAlignment: CrossAxisAlignment.center,
// //             children: [
// //               // الصورة
// //               _buildImageSection(),
// //               const SizedBox(width: 14),
// //               // النوع والباركود
// //               Expanded(
// //                 child: Column(
// //                   children: [
// //                     CustomDropdown<int?>(
// //                       marginTop: 0,
// //                       items:
// //                           _typeOptions
// //                               .map((option) => option['value'] as int?)
// //                               .toList(),
// //                       value: _selectedType,
// //                       onChanged: (value) {
// //                         setState(() {
// //                           _selectedType = value;
// //                         });
// //                       },
// //                       itemBuilder: (item) {
// //                         final option = _typeOptions.firstWhere(
// //                           (opt) => opt['value'] == item,
// //                           orElse: () => {'value': 0, 'label': 'عادي'},
// //                         );
// //                         return option['label'] as String;
// //                       },
// //                       title: 'نوع الصنف',
// //                       hint: 'اختر نوع الصنف',
// //                     ),
// //                     DSInputField(
// //                       title: 'الباركود',
// //                       hint: 'أدخل الباركود',
// //                       initialValue: _barcode,
// //                       onChanged: (value) => setState(() => _barcode = value),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),

// //           // الضريبة
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: LabeledCheckbox(
// //                   value: _hasTax,
// //                   hasBorder: false,
// //                   label: 'خاضع للضريبة',
// //                   onChanged: (val) => setState(() => _hasTax = val ?? false),
// //                 ),
// //               ),
// //               const SizedBox(width: 16),
// //               Expanded(
// //                 child: DSInputField(
// //                   hint: '0.0',
// //                   enabled: _hasTax,
// //                   initialValue: _taxRate,
// //                   onChanged: (value) => setState(() => _taxRate = value),
// //                   type: DSInputType.number,
// //                 ),
// //               ),
// //             ],
// //           ),

// //           // الوصف
// //           DSInputField(
// //             title: 'وصف الصنف',
// //             hint: 'اكتب وصفاً للصنف...',
// //             initialValue: _description,
// //             onChanged: (value) => setState(() => _description = value),
// //             maxLines: 3,
// //           ),

// //           // إيقاف الصنف
// //           LabeledCheckbox(
// //             marginTop: 8,
// //             value: _isStopped,
// //             label: 'إيقاف الصنف',
// //             onChanged: (val) => setState(() => _isStopped = val ?? false),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildStep2() {
// //     return SingleChildScrollView(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         children: [
// //           Text(
// //             "إضافة وحدات للصنف",
// //             style: context.titleMedium?.copyWith(
// //               fontWeight: FontWeight.bold,
// //               color: context.primaryColor,
// //             ),
// //           ),
// //           const SizedBox(height: 8),
// //           Text(
// //             "أضف أسعار وخصائص كل وحدة للصنف",
// //             style: context.bodyMedium?.copyWith(color: context.textSecondary),
// //             textAlign: TextAlign.center,
// //           ),
// //           const SizedBox(height: 20),

// //           // عرض الوحدات المضافة
// //           if (_units.isNotEmpty) ...[
// //             ..._units.asMap().entries.map((entry) {
// //               final index = entry.key;
// //               final unit = entry.value;
// //               return _buildUnitCard(index, unit);
// //             }),
// //             const SizedBox(height: 16),
// //           ],

// //           // زر إضافة وحدة جديدة
// //           DSButton(
// //             variant: DSButtonVariant.outlined,
// //             onPressed: _openAddUnitDialog,
// //             label: "إضافة وحدة جديدة",
// //             icon: Icons.add,
// //           ),

// //           // رسالة إذا لم تكن هناك وحدات
// //           if (_units.isEmpty) ...[
// //             const SizedBox(height: 40),
// //             Icon(
// //               Icons.inventory_2_outlined,
// //               size: 64,
// //               color: context.textDisabledColor,
// //             ),
// //             const SizedBox(height: 16),
// //             Text(
// //               "لم يتم إضافة أي وحدات بعد",
// //               style: context.bodyLarge?.copyWith(color: context.textSecondary),
// //             ),
// //             const SizedBox(height: 8),
// //             Text(
// //               "انقر على زر 'إضافة وحدة جديدة' لبدء إضافة الوحدات",
// //               style: context.bodySmall?.copyWith(
// //                 color: context.textDisabledColor,
// //               ),
// //               textAlign: TextAlign.center,
// //             ),
// //           ],
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildNavigationButtons() {
// //     return Row(
// //       children: [
// //         Expanded(
// //           flex: _currentStep == 0 ? 2 : 1,
// //           child: DSButton(
// //             variant: DSButtonVariant.secondary,
// //             onPressed: () {
// //               if (_currentStep == 0) {
// //                 Get.back();
// //               } else if (_currentStep == 1) {
// //                 _previousStep();
// //               }
// //             },
// //             label: _currentStep == 0 ? "إلغاء" : "رجوع",
// //             // icon: Icons.arrow_back,
// //           ),
// //         ),
// //         const SizedBox(width: 12),
// //         Expanded(
// //           flex: _currentStep == 0 ? 2 : 1,
// //           child: DSButton(
// //             onPressed: () {
// //               if (_currentStep == 0) {
// //                 _nextStep();
// //               } else if (_currentStep == 1) {
// //                 _saveAll();
// //               }
// //             },
// //             label: _currentStep == 0 ? "التالي" : "حفظ الكل",
// //             // icon: _currentStep == 0 ? Icons.arrow_forward : Icons.save,
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildImageSection() {
// //     return GestureDetector(
// //       onTap: _pickImage,
// //       child: Container(
// //         height: 120,
// //         width: 120,
// //         decoration: BoxDecoration(
// //           borderRadius: BorderRadius.circular(12),
// //           border: Border.all(
// //             color: context.outlineColor.withOpacity(0.4),
// //             width: 1.5,
// //           ),
// //           color: context.primaryContainer.withOpacity(0.3),
// //           image:
// //               _selectedImage != null
// //                   ? DecorationImage(
// //                     image: FileImage(_selectedImage!),
// //                     fit: BoxFit.cover,
// //                   )
// //                   : widget.item?.itemImage != null
// //                   ? DecorationImage(
// //                     image: MemoryImage(widget.item!.itemImage!),
// //                     fit: BoxFit.cover,
// //                   )
// //                   : null,
// //         ),
// //         child:
// //             _selectedImage == null && widget.item?.itemImage == null
// //                 ? Column(
// //                   mainAxisAlignment: MainAxisAlignment.center,
// //                   children: [
// //                     Icon(
// //                       Icons.add_photo_alternate_outlined,
// //                       color: context.primaryColor,
// //                       size: 32,
// //                     ),
// //                     const SizedBox(height: 8),
// //                     Text(
// //                       "إضافة صورة",
// //                       style: context.bodySmall?.copyWith(
// //                         color: context.textSecondary,
// //                       ),
// //                     ),
// //                   ],
// //                 )
// //                 : Stack(
// //                   children: [
// //                     Positioned(
// //                       top: 4,
// //                       right: 4,
// //                       child: GestureDetector(
// //                         onTap: _removeImage,
// //                         child: Container(
// //                           decoration: BoxDecoration(
// //                             color: Colors.black.withOpacity(0.6),
// //                             shape: BoxShape.circle,
// //                           ),
// //                           padding: const EdgeInsets.all(4),
// //                           child: Icon(
// //                             Icons.close,
// //                             color: Colors.white,
// //                             size: 16,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //       ),
// //     );
// //   }

// //   Widget _buildUnitCard(int index, ItemUnitEntity unit) {
// //     final unitInfo = _unitOptions.firstWhere(
// //       (opt) => opt['id'] == unit.itemUnitId,
// //       orElse: () => _unitOptions.first,
// //     );

// //     int _selectedPriceType = 1; // 1: سعر البيع, 2: سعر الجملة, 3: سعر خاص

// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         // الصف الأول: اسم الوحدة وزر الحذف
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             Text(
// //               "الوحدة ${index + 1} - ${unitInfo['name']}",
// //               style: context.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
// //             ),
// //             IconButton(
// //               onPressed: () => _removeUnit(index),
// //               icon: Icon(
// //                 Icons.delete_outline,
// //                 color: context.errorColor,
// //                 size: 20,
// //               ),
// //               padding: EdgeInsets.zero,
// //               constraints: const BoxConstraints(),
// //             ),
// //           ],
// //         ),
// //         const SizedBox(height: 16),

// //         // الصف الثاني: الأزرار المرقمة 1، 2، 3 مع السعر المختار
// //         Row(
// //           children: [
// //             // الأزرار المرقمة
// //             Expanded(
// //               flex: 2,
// //               child: Row(
// //                 children: [
// //                   // زر 1 - سعر البيع
// //                   Expanded(
// //                     child: _buildPriceTypeButton(
// //                       number: 1,
// //                       title: 'سعر البيع',
// //                       isSelected: _selectedPriceType == 1,
// //                       onTap: () {
// //                         setState(() {
// //                           _selectedPriceType = 1;
// //                         });
// //                       },
// //                     ),
// //                   ),
// //                   const SizedBox(width: 4),

// //                   // زر 2 - سعر الجملة
// //                   Expanded(
// //                     child: _buildPriceTypeButton(
// //                       number: 2,
// //                       title: 'سعر الجملة',
// //                       isSelected: _selectedPriceType == 2,
// //                       onTap: () {
// //                         setState(() {
// //                           _selectedPriceType = 2;
// //                         });
// //                       },
// //                     ),
// //                   ),
// //                   const SizedBox(width: 4),

// //                   // زر 3 - سعر خاص
// //                   Expanded(
// //                     child: _buildPriceTypeButton(
// //                       number: 3,
// //                       title: 'سعر خاص',
// //                       isSelected: _selectedPriceType == 3,
// //                       onTap: () {
// //                         setState(() {
// //                           _selectedPriceType = 3;
// //                         });
// //                       },
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(width: 12),

// //             // السعر المختار
// //             Expanded(
// //               flex: 1,
// //               child: GestureDetector(
// //                 onTap: () {
// //                   _showPriceDialog(
// //                     _selectedPriceType,
// //                     _getPriceTitle(_selectedPriceType),
// //                     _getPriceValue(unit, _selectedPriceType).toString(),
// //                     (value) {
// //                       _updatePrice(unit, index, _selectedPriceType, value);
// //                     },
// //                   );
// //                 },
// //                 child: Container(
// //                   height: 60,
// //                   decoration: BoxDecoration(
// //                     color: context.primaryColor.withOpacity(0.1),
// //                     borderRadius: BorderRadius.circular(8),
// //                     border: Border.all(
// //                       color: context.primaryColor.withOpacity(0.3),
// //                       width: 2,
// //                     ),
// //                   ),
// //                   child: Center(
// //                     child: Column(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       children: [
// //                         Text(
// //                           _getPriceValue(unit, _selectedPriceType).toString(),
// //                           style: context.titleMedium?.copyWith(
// //                             fontWeight: FontWeight.bold,
// //                             color: context.primaryColor,
// //                           ),
// //                         ),
// //                         Text(
// //                           'ريال',
// //                           style: context.bodySmall?.copyWith(
// //                             color: context.primaryColor,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //         const SizedBox(height: 12),

// //         // معلومات إضافية
// //         Row(
// //           children: [
// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     'عامل التحويل: ${unit.unitFactor ?? 1}',
// //                     style: context.bodySmall?.copyWith(
// //                       color: context.textSecondary,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 4),
// //                   Text(
// //                     'التكلفة: ${unit.intialCost}',
// //                     style: context.bodySmall?.copyWith(
// //                       color: context.textSecondary,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             Column(
// //               crossAxisAlignment: CrossAxisAlignment.end,
// //               children: [
// //                 Row(
// //                   children: [
// //                     Icon(
// //                       unit.unitBuy == true ? Icons.check_circle : Icons.cancel,
// //                       size: 16,
// //                       color:
// //                           unit.unitBuy == true
// //                               ? context.successColor
// //                               : context.errorColor,
// //                     ),
// //                     const SizedBox(width: 4),
// //                     Text('شراء', style: context.bodySmall),
// //                   ],
// //                 ),
// //                 const SizedBox(height: 4),
// //                 Row(
// //                   children: [
// //                     Icon(
// //                       unit.unitSale == true ? Icons.check_circle : Icons.cancel,
// //                       size: 16,
// //                       color:
// //                           unit.unitSale == true
// //                               ? context.successColor
// //                               : context.errorColor,
// //                     ),
// //                     const SizedBox(width: 4),
// //                     Text('بيع', style: context.bodySmall),
// //                   ],
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildPriceTypeButton({
// //     required int number,
// //     required String title,
// //     required bool isSelected,
// //     required VoidCallback onTap,
// //   }) {
// //     return GestureDetector(
// //       onTap: onTap,
// //       child: Container(
// //         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
// //         decoration: BoxDecoration(
// //           color: isSelected ? context.primaryColor : context.onBackground,
// //           borderRadius: BorderRadius.circular(6),
// //           border: Border.all(
// //             color:
// //                 isSelected
// //                     ? context.primaryColor
// //                     : context.outlineColor.withOpacity(0.3),
// //           ),
// //         ),
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Text(
// //               '$number',
// //               style: context.bodySmall?.copyWith(
// //                 color: isSelected ? Colors.white : context.textPrimary,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             const SizedBox(height: 2),
// //             Text(
// //               title,
// //               style: context.bodySmall?.copyWith(
// //                 color: isSelected ? Colors.white : context.textSecondary,
// //                 fontSize: 10,
// //               ),
// //               textAlign: TextAlign.center,
// //               maxLines: 2,
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   String _getPriceTitle(int priceType) {
// //     switch (priceType) {
// //       case 1:
// //         return 'سعر البيع';
// //       case 2:
// //         return 'سعر الجملة';
// //       case 3:
// //         return 'سعر خاص';
// //       default:
// //         return 'سعر البيع';
// //     }
// //   }

// //   int _getPriceValue(ItemUnitEntity unit, int priceType) {
// //     switch (priceType) {
// //       case 1:
// //         return unit.retailPrice;
// //       case 2:
// //         return unit.wholeSaleprice;
// //       case 3:
// //         return unit.spacialPrice ?? 0;
// //       default:
// //         return unit.retailPrice;
// //     }
// //   }

// //   void _updatePrice(
// //     ItemUnitEntity unit,
// //     int index,
// //     int priceType,
// //     String value,
// //   ) {
// //     final intValue = int.tryParse(value) ?? 0;
// //     ItemUnitEntity updatedUnit;

// //     switch (priceType) {
// //       case 1:
// //         updatedUnit = unit.copyWith(retailPrice: intValue);
// //         break;
// //       case 2:
// //         updatedUnit = unit.copyWith(wholeSaleprice: intValue);
// //         break;
// //       case 3:
// //         updatedUnit = unit.copyWith(spacialPrice: intValue);
// //         break;
// //       default:
// //         updatedUnit = unit.copyWith(retailPrice: intValue);
// //     }

// //     _updateUnit(index, updatedUnit);
// //   }

// //   void _showPriceDialog(
// //     int number,
// //     String title,
// //     String currentValue,
// //     Function(String) onChanged,
// //   ) {
// //     TextEditingController controller = TextEditingController(
// //       text: currentValue,
// //     );

// //     Get.dialog(
// //       AlertDialog(
// //         title: Text('$number - $title'),
// //         content: TextField(
// //           controller: controller,
// //           keyboardType: TextInputType.number,
// //           decoration: InputDecoration(
// //             hintText: 'أدخل السعر',
// //             border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
// //           ),
// //         ),
// //         actions: [
// //           TextButton(onPressed: () => Get.back(), child: Text('إلغاء')),
// //           TextButton(
// //             onPressed: () {
// //               onChanged(controller.text);
// //               Get.back();
// //             },
// //             child: Text('حفظ'),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }




// // // import 'dart:io';
// // // import 'dart:typed_data';
// // // import 'package:flutter/material.dart';
// // // import 'package:get/get.dart';
// // // import 'package:image_picker/image_picker.dart';
// // // import 'package:tailoring/src/core/constants/constants.dart';
// // // import 'package:tailoring/src/core/enums/button_variant.dart';
// // // import 'package:tailoring/src/core/enums/input_type.dart';
// // // import 'package:tailoring/src/core/enums/status.dart';
// // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// // // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
// // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
// // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

// // // class AddItemWithUnitsWidget extends StatefulWidget {
// // //   final ItemEntity? item;
// // //   final bool isEditing;
// // //   final List<ItemUnitEntity>? initialUnits;

// // //   const AddItemWithUnitsWidget({
// // //     super.key,
// // //     this.item,
// // //     this.isEditing = false,
// // //     this.initialUnits,
// // //   });

// // //   @override
// // //   State<AddItemWithUnitsWidget> createState() => _AddItemWithUnitsWidgetState();
// // // }

// // // class _AddItemWithUnitsWidgetState extends State<AddItemWithUnitsWidget> {
// // //   final ItemController _itemsController = Get.find<ItemController>();
// // //   final ItemGroupController _itemGroupsController =
// // //       Get.find<ItemGroupController>();
// // //   final ImagePicker _picker = ImagePicker();
// // //   final PageController _pageController = PageController();

// // //   // بيانات الخطوة الأولى (الصنف)
// // //   File? _selectedImage;
// // //   String _name = '';
// // //   String _enName = '';
// // //   String _itemCode = '';
// // //   String _description = '';
// // //   String _barcode = '';
// // //   String _taxRate = '0.0';
// // //   String _selectedGroupName = '';
// // //   int? _selectedType;
// // //   bool _hasTax = false;
// // //   bool _isStopped = false;

// // //   // بيانات الخطوة الثانية (الوحدات)
// // //   final List<ItemUnitEntity> _units = [];
// // //   final List<Map<String, dynamic>> _unitOptions = [
// // //     {'id': 1, 'name': 'قطعة', 'factor': 1},
// // //     {'id': 2, 'name': 'كرتون', 'factor': 24},
// // //     {'id': 3, 'name': 'علبة', 'factor': 12},
// // //     {'id': 4, 'name': 'زوج', 'factor': 1},
// // //     {'id': 5, 'name': 'متر', 'factor': 1},
// // //   ];

// // //   int _currentStep = 0;
// // //   final List<Map<String, dynamic>> _typeOptions = [
// // //     {'value': 0, 'label': 'عادي'},
// // //     {'value': 1, 'label': 'إلكتروني'},
// // //     {'value': 2, 'label': 'خدمي'},
// // //   ];

// // //   // متغيرات للوحدة الجديدة
// // //   final TextEditingController _retailPriceController = TextEditingController();
// // //   final TextEditingController _wholeSalePriceController =
// // //       TextEditingController();
// // //   final TextEditingController _specialPriceController = TextEditingController();
// // //   final TextEditingController _costController = TextEditingController();
// // //   final TextEditingController _discountController = TextEditingController();
// // //   final TextEditingController _barcodeController = TextEditingController();
// // //   int _selectedUnitType = 1;
// // //   bool _unitBuy = true;
// // //   bool _unitSale = true;
// // //   bool _unitStop = false;
// // //   bool _stopBarcode = false;

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _initializeForm();
// // //   }

// // //   void _initializeForm() {
// // //     if (widget.item != null) {
// // //       _name = widget.item!.name;
// // //       _enName = widget.item!.enName ?? '';
// // //       _itemCode = widget.item!.itemCode.toString();
// // //       _description = widget.item!.itemDescription ?? '';
// // //       _barcode = widget.item!.itemBarcode ?? '';
// // //       _taxRate = widget.item!.taxRate?.toString() ?? '0.0';
// // //       _selectedType = widget.item!.type;
// // //       _hasTax = widget.item!.hasTax ?? false;
// // //       _isStopped = widget.item!.isStopped ?? false;

// // //       if (widget.item!.itemGroupId != 0) {
// // //         final group = _itemGroupsController.findById(widget.item!.itemGroupId);
// // //         _selectedGroupName = group?.name ?? '';
// // //       }
// // //     }

// // //     // تحميل الوحدات المسبقة إذا كانت موجودة
// // //     if (widget.initialUnits != null && widget.initialUnits!.isNotEmpty) {
// // //       _units.addAll(widget.initialUnits!);
// // //     }
// // //   }

// // //   List<String> _getGroupNames() {
// // //     return _itemGroupsController.itemGroups
// // //         .where((group) => group.status == true)
// // //         .map((group) => group.name)
// // //         .toList();
// // //   }

// // //   Future<void> _pickImage() async {
// // //     final picked = await _picker.pickImage(
// // //       source: ImageSource.gallery,
// // //       imageQuality: 75,
// // //     );
// // //     if (picked != null) {
// // //       setState(() {
// // //         _selectedImage = File(picked.path);
// // //       });
// // //     }
// // //   }

// // //   void _removeImage() {
// // //     setState(() => _selectedImage = null);
// // //   }

// // //   void _openAddUnitDialog() {
// // //     // Get.bottomSheet(
// // //     //   _AddUnitDialog(
// // //     //     unitOptions: _unitOptions,
// // //     //     onUnitAdded: (newUnit) {
// // //     //       setState(() {
// // //     //         _units.add(newUnit);
// // //     //       });
// // //     //     },
// // //     //   ),
// // //     //   isScrollControlled: true,
// // //     //   backgroundColor: Colors.white,
// // //     //   shape: const RoundedRectangleBorder(
// // //     //     borderRadius: BorderRadius.only(
// // //     //       topLeft: Radius.circular(20),
// // //     //       topRight: Radius.circular(20),
// // //     //     ),
// // //     //   ),
// // //     // );
// // //   }

// // //   void _addNewUnit() {
// // //     final unitInfo = _unitOptions.firstWhere(
// // //       (opt) => opt['id'] == _selectedUnitType,
// // //     );

// // //     final newUnit = ItemUnitEntity(
// // //       itemId: widget.item?.id ?? 0,
// // //       itemUnitId: _selectedUnitType,
// // //       unitFactor: unitInfo['factor'] as int,
// // //       wholeSaleprice: int.tryParse(_wholeSalePriceController.text) ?? 0,
// // //       retailPrice: int.tryParse(_retailPriceController.text) ?? 0,
// // //       spacialPrice: int.tryParse(_specialPriceController.text),
// // //       intialCost: int.tryParse(_costController.text) ?? 0,
// // //       itemDiscount: int.tryParse(_discountController.text) ?? 0,
// // //       unitBarcode: _barcodeController.text,
// // //       stopBarcode: _stopBarcode,
// // //       unitBuy: _unitBuy,
// // //       unitSale: _unitSale,
// // //       unitStop: _unitStop,
// // //       createdAt: DateTime.now().toString(),
// // //       createdBy: 1,
// // //     );

// // //     setState(() {
// // //       _units.add(newUnit);
// // //     });

// // //     // تنظيف الحقول بعد الإضافة
// // //     _clearUnitForm();
// // //   }

// // //   void _clearUnitForm() {
// // //     _retailPriceController.clear();
// // //     _wholeSalePriceController.clear();
// // //     _specialPriceController.clear();
// // //     _costController.clear();
// // //     _discountController.clear();
// // //     _barcodeController.clear();
// // //     _selectedUnitType = 1;
// // //     _unitBuy = true;
// // //     _unitSale = true;
// // //     _unitStop = false;
// // //     _stopBarcode = false;
// // //   }

// // //   void _removeUnit(int index) {
// // //     setState(() {
// // //       _units.removeAt(index);
// // //     });
// // //   }

// // //   void _updateUnit(int index, ItemUnitEntity updatedUnit) {
// // //     setState(() {
// // //       _units[index] = updatedUnit;
// // //     });
// // //   }

// // //   void _nextStep() {
// // //     if (_currentStep == 0 && _validateStep1()) {
// // //       _pageController.nextPage(
// // //         duration: const Duration(milliseconds: 300),
// // //         curve: Curves.easeInOut,
// // //       );
// // //       setState(() {
// // //         _currentStep = 1;
// // //       });
// // //     }
// // //   }

// // //   void _previousStep() {
// // //     if (_currentStep == 1) {
// // //       _pageController.previousPage(
// // //         duration: const Duration(milliseconds: 300),
// // //         curve: Curves.easeInOut,
// // //       );
// // //       setState(() {
// // //         _currentStep = 0;
// // //       });
// // //     }
// // //   }

// // //   bool _validateStep1() {
// // //     return true;
// // //   }

// // //   bool _validateStep2() {
// // //     // إذا لم تكن هناك وحدات، تحقق من نموذج الإضافة
// // //     if (_units.isEmpty) {
// // //       if (_retailPriceController.text.isEmpty ||
// // //           int.tryParse(_retailPriceController.text) == 0) {
// // //         MessageServiceProvider.snackBar(
// // //           toastType: ToastType.error,
// // //           message: 'يرجى إدخال سعر البيع',
// // //         );
// // //         return false;
// // //       }
// // //       if (_wholeSalePriceController.text.isEmpty ||
// // //           int.tryParse(_wholeSalePriceController.text) == 0) {
// // //         MessageServiceProvider.snackBar(
// // //           toastType: ToastType.error,
// // //           message: 'يرجى إدخال سعر الجملة',
// // //         );
// // //         return false;
// // //       }
// // //     } else {
// // //       // إذا كانت هناك وحدات، تحقق منها
// // //       for (int i = 0; i < _units.length; i++) {
// // //         final unit = _units[i];
// // //         if (unit.retailPrice <= 0) {
// // //           MessageServiceProvider.snackBar(
// // //             toastType: ToastType.error,
// // //             message: 'يرجى إدخال سعر البيع للوحدة ${i + 1}',
// // //           );
// // //           return false;
// // //         }
// // //         if (unit.wholeSaleprice <= 0) {
// // //           MessageServiceProvider.snackBar(
// // //             toastType: ToastType.error,
// // //             message: 'يرجى إدخال سعر الجملة للوحدة ${i + 1}',
// // //           );
// // //           return false;
// // //         }
// // //       }
// // //     }
// // //     return true;
// // //   }

// // //   Future<void> _saveAll() async {
// // //     if (!_validateStep2()) return;

// // //     // إذا لم تكن هناك وحدات ولكن تم ملء نموذج الإضافة، أضف الوحدة
// // //     if (_units.isEmpty &&
// // //         _retailPriceController.text.isNotEmpty &&
// // //         _wholeSalePriceController.text.isNotEmpty) {
// // //       _addNewUnit();
// // //     }

// // //     final group = _itemGroupsController.findByName(_selectedGroupName);
// // //     if (group.id == null) {
// // //       MessageServiceProvider.snackBar(
// // //         toastType: ToastType.error,
// // //         message: 'مجموعة الصنف غير صحيحة',
// // //       );
// // //       return;
// // //     }

// // //     Uint8List? imageBytes;
// // //     if (_selectedImage != null) {
// // //       imageBytes = await _selectedImage!.readAsBytes();
// // //     }

// // //     final itemEntity = ItemEntity(
// // //       id: widget.isEditing ? widget.item!.id : null,
// // //       name: _name.trim(),
// // //       enName: _enName.trim().isEmpty ? null : _enName.trim(),
// // //       itemCode: int.tryParse(_itemCode) ?? 0,
// // //       itemGroupId: group.id!,
// // //       type: _selectedType ?? 0,
// // //       itemImage: imageBytes ?? widget.item?.itemImage,
// // //       hasTax: _hasTax,
// // //       taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
// // //       isStopped: _isStopped,
// // //       stopDate: _isStopped ? DateTime.now().toString() : null,
// // //       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
// // //       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
// // //       createdAt:
// // //           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
// // //       createdBy: 1,
// // //       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
// // //     );

// // //     Get.back();
// // //     MessageServiceProvider.snackBar(
// // //       toastType: ToastType.success,
// // //       message: 'تم حفظ الصنف والوحدات بنجاح',
// // //     );
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       constraints: BoxConstraints(
// // //         maxHeight: MediaQuery.of(context).size.height * 0.9,
// // //       ),
// // //       decoration: BoxDecoration(
// // //         borderRadius: const BorderRadius.only(
// // //           topLeft: Radius.circular(20),
// // //           topRight: Radius.circular(20),
// // //         ),
// // //         color: context.background,
// // //       ),
// // //       child: Column(
// // //         mainAxisSize: MainAxisSize.min,
// // //         children: [
// // //           _buildHeader(context),
// // //           Expanded(child: _buildContent()),
// // //           _buildNavigationButtons(),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildHeader(BuildContext context) {
// // //     return Column(
// // //       children: [
// // //         const SizedBox(height: 12),
// // //         Container(
// // //           width: 40,
// // //           height: 4,
// // //           decoration: BoxDecoration(
// // //             color: context.outlineColor.withOpacity(0.4),
// // //             borderRadius: BorderRadius.circular(2),
// // //           ),
// // //         ),
// // //         const SizedBox(height: 16),
// // //         Padding(
// // //           padding: const EdgeInsets.symmetric(horizontal: 16),
// // //           child: Row(
// // //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //             children: [
// // //               Text(
// // //                 _currentStep == 0
// // //                     ? widget.isEditing
// // //                         ? "تعديل الصنف"
// // //                         : "إضافة صنف جديد"
// // //                     : "إضافة وحدات الصنف",
// // //                 style: context.titleMedium?.copyWith(
// // //                   fontWeight: FontWeight.bold,
// // //                 ),
// // //               ),
// // //               IconButton(
// // //                 onPressed: () => Get.back(),
// // //                 icon: Icon(Icons.close, color: context.textSecondary),
// // //                 padding: EdgeInsets.zero,
// // //                 constraints: const BoxConstraints(),
// // //                 iconSize: 20,
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //         const SizedBox(height: 8),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildContent() {
// // //     return PageView(
// // //       controller: _pageController,
// // //       physics: const NeverScrollableScrollPhysics(),
// // //       children: [_buildStep1(), _buildStep2()],
// // //     );
// // //   }

// // //   Widget _buildStep1() {
// // //     final groupNames = _getGroupNames();

// // //     return SingleChildScrollView(
// // //       padding: const EdgeInsets.all(16),
// // //       child: Column(
// // //         children: [
// // //           // التصنيف والكود
// // //           Row(
// // //             children: [
// // //               Expanded(
// // //                 flex: 2,
// // //                 child: CustomDropdown<String>(
// // //                   items: groupNames,
// // //                   value: _selectedGroupName,
// // //                   onChanged: (value) {
// // //                     setState(() {
// // //                       _selectedGroupName = value!;
// // //                     });
// // //                   },
// // //                   itemBuilder: (item) => item,
// // //                   title: 'التصنيف *',
// // //                   hint: groupNames.isEmpty ? 'لا توجد تصنيفات' : 'اختر التصنيف',
// // //                   enabled: groupNames.isNotEmpty,
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 12),
// // //               Expanded(
// // //                 child: DSInputField(
// // //                   title: 'كود الصنف *',
// // //                   hint: 'الكود',
// // //                   initialValue: _itemCode,
// // //                   onChanged: (value) => setState(() => _itemCode = value),
// // //                   type: DSInputType.number,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // اسم الصنف
// // //           DSInputField(
// // //             title: 'اسم الصنف *',
// // //             hint: 'أدخل اسم الصنف',
// // //             initialValue: _name,
// // //             onChanged: (value) => setState(() => _name = value),
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // الاسم الإنجليزي
// // //           DSInputField(
// // //             title: 'اسم الصنف (إنجليزي)',
// // //             hint: 'أدخل الاسم بالإنجليزية',
// // //             initialValue: _enName,
// // //             onChanged: (value) => setState(() => _enName = value),
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // صف الصورة والنوع والباركود
// // //           Row(
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [
// // //               // الصورة
// // //               _buildImageSection(),
// // //               const SizedBox(width: 14),
// // //               // النوع والباركود
// // //               Expanded(
// // //                 child: Column(
// // //                   children: [
// // //                     CustomDropdown<int?>(
// // //                       marginTop: 0,
// // //                       items:
// // //                           _typeOptions
// // //                               .map((option) => option['value'] as int?)
// // //                               .toList(),
// // //                       value: _selectedType,
// // //                       onChanged: (value) {
// // //                         setState(() {
// // //                           _selectedType = value;
// // //                         });
// // //                       },
// // //                       itemBuilder: (item) {
// // //                         final option = _typeOptions.firstWhere(
// // //                           (opt) => opt['value'] == item,
// // //                           orElse: () => {'value': 0, 'label': 'عادي'},
// // //                         );
// // //                         return option['label'] as String;
// // //                       },
// // //                       title: 'نوع الصنف',
// // //                       hint: 'اختر نوع الصنف',
// // //                     ),
// // //                     const SizedBox(height: 16),
// // //                     DSInputField(
// // //                       title: 'الباركود',
// // //                       hint: 'أدخل الباركود',
// // //                       initialValue: _barcode,
// // //                       onChanged: (value) => setState(() => _barcode = value),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // الضريبة
// // //           Row(
// // //             children: [
// // //               Expanded(
// // //                 child: LabeledCheckbox(
// // //                   value: _hasTax,
// // //                   hasBorder: false,
// // //                   label: 'خاضع للضريبة',
// // //                   onChanged: (val) => setState(() => _hasTax = val ?? false),
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 16),
// // //               Expanded(
// // //                 child: DSInputField(
// // //                   hint: '0.0',
// // //                   enabled: _hasTax,
// // //                   initialValue: _taxRate,
// // //                   onChanged: (value) => setState(() => _taxRate = value),
// // //                   type: DSInputType.number,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // الوصف
// // //           DSInputField(
// // //             title: 'وصف الصنف',
// // //             hint: 'اكتب وصفاً للصنف...',
// // //             initialValue: _description,
// // //             onChanged: (value) => setState(() => _description = value),
// // //             maxLines: 3,
// // //           ),
// // //           const SizedBox(height: 8),

// // //           // إيقاف الصنف
// // //           LabeledCheckbox(
// // //             marginTop: 8,
// // //             value: _isStopped,
// // //             label: 'إيقاف الصنف',
// // //             onChanged: (val) => setState(() => _isStopped = val ?? false),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildStep2() {
// // //     return SingleChildScrollView(
// // //       padding: const EdgeInsets.all(16),
// // //       child: Column(
// // //         children: [
// // //           // إذا كانت هناك وحدات، اعرض القائمة
// // //           if (_units.isNotEmpty) ...[
// // //             Text(
// // //               "وحدات الصنف",
// // //               style: context.titleMedium?.copyWith(
// // //                 fontWeight: FontWeight.bold,
// // //                 color: context.primaryColor,
// // //               ),
// // //             ),
// // //             const SizedBox(height: 8),
// // //             Text(
// // //               "الوحدات المضافة للصنف",
// // //               style: context.bodyMedium?.copyWith(color: context.textSecondary),
// // //               textAlign: TextAlign.center,
// // //             ),
// // //             const SizedBox(height: 20),

// // //             // عرض الوحدات المضافة
// // //             ..._units.asMap().entries.map((entry) {
// // //               final index = entry.key;
// // //               final unit = entry.value;
// // //               return _buildUnitCard(index, unit);
// // //             }),
// // //             const SizedBox(height: 16),

// // //             // زر إضافة وحدة جديدة
// // //             DSButton(
// // //               variant: DSButtonVariant.outlined,
// // //               onPressed: _openAddUnitDialog,
// // //               label: "إضافة وحدة جديدة",
// // //               icon: Icons.add,
// // //             ),
// // //           ] else ...[
// // //             // إذا لم تكن هناك وحدات، اعرض نموذج الإضافة مباشرة
// // //             _buildAddUnitForm(),
// // //           ],
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildAddUnitForm() {
// // //     return Column(
// // //       children: [
// // //         // أيقونة ورسالة ترحيبية
// // //         Icon(
// // //           Icons.inventory_2_outlined,
// // //           size: 80,
// // //           color: context.primaryColor.withOpacity(0.5),
// // //         ),
// // //         const SizedBox(height: 16),
// // //         Text(
// // //           "ابدأ بإضافة أول وحدة",
// // //           style: context.titleLarge?.copyWith(
// // //             fontWeight: FontWeight.bold,
// // //             color: context.primaryColor,
// // //           ),
// // //         ),
// // //         const SizedBox(height: 8),
// // //         Text(
// // //           "أضف الوحدة الأولى للصنف لبدء إدارة الأسعار والمخزون",
// // //           style: context.bodyMedium?.copyWith(color: context.textSecondary),
// // //           textAlign: TextAlign.center,
// // //         ),
// // //         const SizedBox(height: 32),

// // //         // نموذج إضافة الوحدة مباشرة
// // //         Column(
// // //           children: [
// // //             Text(
// // //               "إضافة الوحدة الأولى",
// // //               style: context.titleMedium?.copyWith(fontWeight: FontWeight.bold),
// // //             ),
// // //             const SizedBox(height: 16),

// // //             // نوع الوحدة
// // //             CustomDropdown<int>(
// // //               items: _unitOptions.map((opt) => opt['id'] as int).toList(),
// // //               value: _selectedUnitType,
// // //               onChanged: (value) {
// // //                 setState(() {
// // //                   _selectedUnitType = value!;
// // //                 });
// // //               },
// // //               itemBuilder: (item) {
// // //                 final option = _unitOptions.firstWhere(
// // //                   (opt) => opt['id'] == item,
// // //                 );
// // //                 return option['name'] as String;
// // //               },
// // //               title: 'نوع الوحدة',
// // //               hint: 'اختر نوع الوحدة',
// // //             ),
// // //             const SizedBox(height: 16),

// // //             // الأسعار
// // //             Row(
// // //               children: [
// // //                 Expanded(
// // //                   child: DSInputField(
// // //                     title: 'سعر البيع *',
// // //                     hint: '0',
// // //                     controller: _retailPriceController,
// // //                     type: DSInputType.number,
// // //                   ),
// // //                 ),
// // //                 const SizedBox(width: 12),
// // //                 Expanded(
// // //                   child: DSInputField(
// // //                     title: 'سعر الجملة *',
// // //                     hint: '0',
// // //                     controller: _wholeSalePriceController,
// // //                     type: DSInputType.number,
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //             const SizedBox(height: 12),

// // //             // التكلفة والسعر الخاص
// // //             Row(
// // //               children: [
// // //                 Expanded(
// // //                   child: DSInputField(
// // //                     title: 'التكلفة الأولية',
// // //                     hint: '0',
// // //                     controller: _costController,
// // //                     type: DSInputType.number,
// // //                   ),
// // //                 ),
// // //                 const SizedBox(width: 12),
// // //                 Expanded(
// // //                   child: DSInputField(
// // //                     title: 'سعر خاص',
// // //                     hint: '0',
// // //                     controller: _specialPriceController,
// // //                     type: DSInputType.number,
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //             const SizedBox(height: 12),

// // //             // الخصم والباركود
// // //             Row(
// // //               children: [
// // //                 Expanded(
// // //                   child: DSInputField(
// // //                     title: 'الخصم %',
// // //                     hint: '0',
// // //                     controller: _discountController,
// // //                     type: DSInputType.number,
// // //                   ),
// // //                 ),
// // //                 const SizedBox(width: 12),
// // //                 Expanded(
// // //                   child: DSInputField(
// // //                     title: 'باركود الوحدة',
// // //                     hint: 'أدخل الباركود',
// // //                     controller: _barcodeController,
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //             const SizedBox(height: 12),

// // //             // الخيارات
// // //             Row(
// // //               children: [
// // //                 Expanded(
// // //                   child: LabeledCheckbox(
// // //                     value: _unitBuy,
// // //                     label: 'مسموح بالشراء',
// // //                     onChanged: (val) => setState(() => _unitBuy = val ?? true),
// // //                   ),
// // //                 ),
// // //                 Expanded(
// // //                   child: LabeledCheckbox(
// // //                     value: _unitSale,
// // //                     label: 'مسموح بالبيع',
// // //                     onChanged: (val) => setState(() => _unitSale = val ?? true),
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //             const SizedBox(height: 8),

// // //             Row(
// // //               children: [
// // //                 Expanded(
// // //                   child: LabeledCheckbox(
// // //                     value: _unitStop,
// // //                     label: 'إيقاف الوحدة',
// // //                     onChanged:
// // //                         (val) => setState(() => _unitStop = val ?? false),
// // //                   ),
// // //                 ),
// // //                 Expanded(
// // //                   child: LabeledCheckbox(
// // //                     value: _stopBarcode,
// // //                     label: 'إيقاف الباركود',
// // //                     onChanged:
// // //                         (val) => setState(() => _stopBarcode = val ?? false),
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //             const SizedBox(height: 20),

// // //             // زر إضافة الوحدة
// // //             DSButton(
// // //               onPressed: _addNewUnit,
// // //               label: "إضافة الوحدة",
// // //               icon: Icons.add,
// // //             ),
// // //           ],
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildNavigationButtons() {
// // //     return Row(
// // //       children: [
// // //         if (_currentStep == 1)
// // //           Expanded(
// // //             child: DSButton(
// // //               variant: DSButtonVariant.secondary,
// // //               onPressed: _previousStep,
// // //               label: "رجوع",
// // //               icon: Icons.arrow_back,
// // //             ),
// // //           ),
// // //         if (_currentStep == 1) const SizedBox(width: 12),
// // //         Expanded(
// // //           flex: _currentStep == 0 ? 2 : 1,
// // //           child: DSButton(
// // //             onPressed: () {
// // //               if (_currentStep == 0) {
// // //                 _nextStep();
// // //               } else if (_currentStep == 1) {
// // //                 _saveAll();
// // //               }
// // //             },
// // //             label: _currentStep == 0 ? "التالي لإضافة الوحدات" : "حفظ الكل",
// // //             icon: _currentStep == 0 ? Icons.arrow_forward : Icons.save,
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   // باقي الدوال (buildImageSection, buildUnitCard, etc.)
// // //   Widget _buildImageSection() {
// // //     return GestureDetector(
// // //       onTap: _pickImage,
// // //       child: Container(
// // //         height: 120,
// // //         width: 120,
// // //         decoration: BoxDecoration(
// // //           borderRadius: BorderRadius.circular(12),
// // //           border: Border.all(
// // //             color: context.outlineColor.withOpacity(0.4),
// // //             width: 1.5,
// // //           ),
// // //           color: context.primaryContainer.withOpacity(0.3),
// // //           image:
// // //               _selectedImage != null
// // //                   ? DecorationImage(
// // //                     image: FileImage(_selectedImage!),
// // //                     fit: BoxFit.cover,
// // //                   )
// // //                   : widget.item?.itemImage != null
// // //                   ? DecorationImage(
// // //                     image: MemoryImage(widget.item!.itemImage!),
// // //                     fit: BoxFit.cover,
// // //                   )
// // //                   : null,
// // //         ),
// // //         child:
// // //             _selectedImage == null && widget.item?.itemImage == null
// // //                 ? Column(
// // //                   mainAxisAlignment: MainAxisAlignment.center,
// // //                   children: [
// // //                     Icon(
// // //                       Icons.add_photo_alternate_outlined,
// // //                       color: context.primaryColor,
// // //                       size: 32,
// // //                     ),
// // //                     const SizedBox(height: 8),
// // //                     Text(
// // //                       "إضافة صورة",
// // //                       style: context.bodySmall?.copyWith(
// // //                         color: context.textSecondary,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 )
// // //                 : Stack(
// // //                   children: [
// // //                     Positioned(
// // //                       top: 4,
// // //                       right: 4,
// // //                       child: GestureDetector(
// // //                         onTap: _removeImage,
// // //                         child: Container(
// // //                           decoration: BoxDecoration(
// // //                             color: Colors.black.withOpacity(0.6),
// // //                             shape: BoxShape.circle,
// // //                           ),
// // //                           padding: const EdgeInsets.all(4),
// // //                           child: Icon(
// // //                             Icons.close,
// // //                             color: Colors.white,
// // //                             size: 16,
// // //                           ),
// // //                         ),
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildUnitCard(int index, ItemUnitEntity unit) {
// // //     final unitInfo = _unitOptions.firstWhere(
// // //       (opt) => opt['id'] == unit.itemUnitId,
// // //       orElse: () => _unitOptions.first,
// // //     );

// // //     int _selectedPriceType = 1;

// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Row(
// // //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //           children: [
// // //             Text(
// // //               "الوحدة ${index + 1} - ${unitInfo['name']}",
// // //               style: context.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
// // //             ),
// // //             IconButton(
// // //               onPressed: () => _removeUnit(index),
// // //               icon: Icon(
// // //                 Icons.delete_outline,
// // //                 color: context.errorColor,
// // //                 size: 20,
// // //               ),
// // //               padding: EdgeInsets.zero,
// // //               constraints: const BoxConstraints(),
// // //             ),
// // //           ],
// // //         ),
// // //         const SizedBox(height: 16),
// // //         // ... باقي محتوى البطاقة
// // //       ],
// // //     );
// // //   }
// // // }


// // // import 'dart:io';
// // // import 'dart:typed_data';
// // // import 'package:flutter/material.dart';
// // // import 'package:get/get.dart';
// // // import 'package:image_picker/image_picker.dart';
// // // import 'package:tailoring/src/core/constants/constants.dart';
// // // import 'package:tailoring/src/core/enums/button_variant.dart';
// // // import 'package:tailoring/src/core/enums/input_type.dart';
// // // import 'package:tailoring/src/core/enums/status.dart';
// // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// // // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
// // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
// // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

// // // class AddItemWithUnitsWidget extends StatefulWidget {
// // //   final ItemEntity? item;
// // //   final bool isEditing;

// // //   const AddItemWithUnitsWidget({super.key, this.item, this.isEditing = false});

// // //   @override
// // //   State<AddItemWithUnitsWidget> createState() => _AddItemWithUnitsWidgetState();
// // // }

// // // class _AddItemWithUnitsWidgetState extends State<AddItemWithUnitsWidget> {
// // //   final ItemController _itemsController = Get.find<ItemController>();
// // //   final ItemGroupController _itemGroupsController =
// // //       Get.find<ItemGroupController>();
// // //   final ImagePicker _picker = ImagePicker();
// // //   final PageController _pageController = PageController();

// // //   // بيانات الخطوة الأولى (الصنف)
// // //   File? _selectedImage;
// // //   String _name = '';
// // //   String _enName = '';
// // //   String _itemCode = '';
// // //   String _description = '';
// // //   String _barcode = '';
// // //   String _taxRate = '0.0';
// // //   String _selectedGroupName = '';
// // //   int? _selectedType;
// // //   bool _hasTax = false;
// // //   bool _isStopped = false;

// // //   // بيانات الخطوة الثانية (الوحدات)
// // //   final List<ItemUnitEntity> _units = [];
// // //   final List<Map<String, dynamic>> _unitOptions = [
// // //     {'id': 1, 'name': 'قطعة', 'factor': 1},
// // //     {'id': 2, 'name': 'كرتون', 'factor': 24},
// // //     {'id': 3, 'name': 'علبة', 'factor': 12},
// // //     {'id': 4, 'name': 'زوج', 'factor': 1},
// // //     {'id': 5, 'name': 'متر', 'factor': 1},
// // //   ];

// // //   int _currentStep = 0;
// // //   final List<Map<String, dynamic>> _typeOptions = [
// // //     {'value': 0, 'label': 'عادي'},
// // //     {'value': 1, 'label': 'إلكتروني'},
// // //     {'value': 2, 'label': 'خدمي'},
// // //   ];

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _initializeForm();
// // //   }

// // //   void _initializeForm() {
// // //     if (widget.item != null) {
// // //       _name = widget.item!.name;
// // //       _enName = widget.item!.enName ?? '';
// // //       _itemCode = widget.item!.itemCode.toString();
// // //       _description = widget.item!.itemDescription ?? '';
// // //       _barcode = widget.item!.itemBarcode ?? '';
// // //       _taxRate = widget.item!.taxRate?.toString() ?? '0.0';
// // //       _selectedType = widget.item!.type;
// // //       _hasTax = widget.item!.hasTax ?? false;
// // //       _isStopped = widget.item!.isStopped ?? false;

// // //       if (widget.item!.itemGroupId != 0) {
// // //         final group = _itemGroupsController.findById(widget.item!.itemGroupId);
// // //         _selectedGroupName = group?.name ?? '';
// // //       }
// // //     }
// // //     // إضافة وحدة افتراضية
// // //     _addNewUnit();
// // //   }

// // //   List<String> _getGroupNames() {
// // //     return _itemGroupsController.itemGroups
// // //         .where((group) => group.status == true)
// // //         .map((group) => group.name)
// // //         .toList();
// // //   }

// // //   Future<void> _pickImage() async {
// // //     final picked = await _picker.pickImage(
// // //       source: ImageSource.gallery,
// // //       imageQuality: 75,
// // //     );
// // //     if (picked != null) {
// // //       setState(() {
// // //         _selectedImage = File(picked.path);
// // //       });
// // //     }
// // //   }

// // //   void _removeImage() {
// // //     setState(() => _selectedImage = null);
// // //   }

// // //   void _addNewUnit() {
// // //     setState(() {
// // //       _units.add(
// // //         ItemUnitEntity(
// // //           itemId: widget.item?.id ?? 0,
// // //           itemUnitId: _unitOptions.first['id'] as int,
// // //           unitFactor: _unitOptions.first['factor'] as int,
// // //           wholeSaleprice: 0,
// // //           retailPrice: 0,
// // //           spacialPrice: 0,
// // //           intialCost: 0,
// // //           itemDiscount: 0,
// // //           unitBarcode: '',
// // //           stopBarcode: false,
// // //           unitBuy: true,
// // //           unitSale: true,
// // //           unitStop: false,
// // //           createdAt: DateTime.now().toString(),
// // //           createdBy: 1,
// // //         ),
// // //       );
// // //     });
// // //   }

// // //   void _removeUnit(int index) {
// // //     if (_units.length > 1) {
// // //       setState(() {
// // //         _units.removeAt(index);
// // //       });
// // //     }
// // //   }

// // //   void _updateUnit(int index, ItemUnitEntity updatedUnit) {
// // //     setState(() {
// // //       _units[index] = updatedUnit;
// // //     });
// // //   }

// // //   void _nextStep() {
// // //     if (_currentStep == 0 && _validateStep1()) {
// // //       _pageController.nextPage(
// // //         duration: const Duration(milliseconds: 300),
// // //         curve: Curves.easeInOut,
// // //       );
// // //       setState(() {
// // //         _currentStep = 1;
// // //       });
// // //     }
// // //   }

// // //   void _previousStep() {
// // //     if (_currentStep == 1) {
// // //       _pageController.previousPage(
// // //         duration: const Duration(milliseconds: 300),
// // //         curve: Curves.easeInOut,
// // //       );
// // //       setState(() {
// // //         _currentStep = 0;
// // //       });
// // //     }
// // //   }

// // //   bool _validateStep1() {
// // //     // if (_name.trim().isEmpty) {
// // //     //   MessageServiceProvider.snackBar(
// // //     //     toastType: ToastType.error,
// // //     //     message: 'يرجى إدخال اسم الصنف',
// // //     //   );
// // //     //   return false;
// // //     // }

// // //     // if (_itemCode.trim().isEmpty) {
// // //     //   MessageServiceProvider.snackBar(
// // //     //     toastType: ToastType.error,
// // //     //     message: 'يرجى إدخال كود الصنف',
// // //     //   );
// // //     //   return false;
// // //     // }

// // //     // if (_selectedGroupName.isEmpty) {
// // //     //   MessageServiceProvider.snackBar(
// // //     //     toastType: ToastType.error,
// // //     //     message: 'يرجى اختيار مجموعة الصنف',
// // //     //   );
// // //     //   return false;
// // //     // }

// // //     return true;
// // //   }

// // //   bool _validateStep2() {
// // //     for (int i = 0; i < _units.length; i++) {
// // //       final unit = _units[i];
// // //       if (unit.retailPrice <= 0) {
// // //         MessageServiceProvider.snackBar(
// // //           toastType: ToastType.error,
// // //           message: 'يرجى إدخال سعر البيع للوحدة ${i + 1}',
// // //         );
// // //         return false;
// // //       }
// // //       if (unit.wholeSaleprice <= 0) {
// // //         MessageServiceProvider.snackBar(
// // //           toastType: ToastType.error,
// // //           message: 'يرجى إدخال سعر الجملة للوحدة ${i + 1}',
// // //         );
// // //         return false;
// // //       }
// // //     }
// // //     return true;
// // //   }

// // //   Future<void> _saveAll() async {
// // //     if (!_validateStep2()) return;

// // //     final group = _itemGroupsController.findByName(_selectedGroupName);
// // //     if (group.id == null) {
// // //       MessageServiceProvider.snackBar(
// // //         toastType: ToastType.error,
// // //         message: 'مجموعة الصنف غير صحيحة',
// // //       );
// // //       return;
// // //     }

// // //     Uint8List? imageBytes;
// // //     if (_selectedImage != null) {
// // //       imageBytes = await _selectedImage!.readAsBytes();
// // //     }

// // //     final itemEntity = ItemEntity(
// // //       id: widget.isEditing ? widget.item!.id : null,
// // //       name: _name.trim(),
// // //       enName: _enName.trim().isEmpty ? null : _enName.trim(),
// // //       itemCode: int.tryParse(_itemCode) ?? 0,
// // //       itemGroupId: group.id!,
// // //       type: _selectedType ?? 0,
// // //       itemImage: imageBytes ?? widget.item?.itemImage,
// // //       hasTax: _hasTax,
// // //       taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
// // //       isStopped: _isStopped,
// // //       stopDate: _isStopped ? DateTime.now().toString() : null,
// // //       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
// // //       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
// // //       createdAt:
// // //           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
// // //       createdBy: 1,
// // //       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
// // //     );

// // //     // TODO: حفظ الصنف والوحدات معاً
// // //     // final success = await _itemsController.addOrUpdateItemWithUnits(
// // //     //   item: itemEntity,
// // //     //   units: _units,
// // //     //   isEditing: widget.isEditing,
// // //     // );

// // //     // if (success) {
// // //     Get.back();
// // //     MessageServiceProvider.snackBar(
// // //       toastType: ToastType.success,
// // //       message: 'تم حفظ الصنف والوحدات بنجاح',
// // //     );
// // //     // }
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       constraints: BoxConstraints(
// // //         maxHeight: MediaQuery.of(context).size.height * 0.9,
// // //       ),
// // //       decoration: BoxDecoration(
// // //         borderRadius: const BorderRadius.only(
// // //           topLeft: Radius.circular(20),
// // //           topRight: Radius.circular(20),
// // //         ),
// // //         color: context.background,
// // //       ),
// // //       child: Column(
// // //         mainAxisSize: MainAxisSize.min,
// // //         children: [
// // //           _buildHeader(context),
// // //           Expanded(child: _buildContent()),
// // //           _buildNavigationButtons(),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildHeader(BuildContext context) {
// // //     return Column(
// // //       children: [
// // //         const SizedBox(height: 12),
// // //         Container(
// // //           width: 40,
// // //           height: 4,
// // //           decoration: BoxDecoration(
// // //             color: context.outlineColor.withOpacity(0.4),
// // //             borderRadius: BorderRadius.circular(2),
// // //           ),
// // //         ),
// // //         const SizedBox(height: 16),
// // //         Padding(
// // //           padding: const EdgeInsets.symmetric(horizontal: 16),
// // //           child: Row(
// // //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //             children: [
// // //               Text(
// // //                 _currentStep == 0
// // //                     ? widget.isEditing
// // //                         ? "تعديل الصنف"
// // //                         : "إضافة صنف جديد"
// // //                     : "إضافة وحدات الصنف",
// // //                 style: context.titleMedium?.copyWith(
// // //                   fontWeight: FontWeight.bold,
// // //                 ),
// // //               ),
// // //               IconButton(
// // //                 onPressed: () => Get.back(),
// // //                 icon: Icon(Icons.close, color: context.textSecondary),
// // //                 padding: EdgeInsets.zero,
// // //                 constraints: const BoxConstraints(),
// // //                 iconSize: 20,
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //         const SizedBox(height: 8),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildContent() {
// // //     return PageView(
// // //       controller: _pageController,
// // //       physics: const NeverScrollableScrollPhysics(),
// // //       children: [_buildStep1(), _buildStep2()],
// // //     );
// // //   }

// // //   Widget _buildStep1() {
// // //     final groupNames = _getGroupNames();

// // //     return SingleChildScrollView(
// // //       padding: const EdgeInsets.all(16),
// // //       child: Column(
// // //         children: [
// // //           // التصنيف والكود
// // //           Row(
// // //             children: [
// // //               Expanded(
// // //                 flex: 2,
// // //                 child: CustomDropdown<String>(
// // //                   items: groupNames,
// // //                   value: _selectedGroupName,
// // //                   onChanged: (value) {
// // //                     setState(() {
// // //                       _selectedGroupName = value!;
// // //                     });
// // //                   },
// // //                   itemBuilder: (item) => item,
// // //                   title: 'التصنيف *',
// // //                   hint: groupNames.isEmpty ? 'لا توجد تصنيفات' : 'اختر التصنيف',
// // //                   enabled: groupNames.isNotEmpty,
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 12),
// // //               Expanded(
// // //                 child: DSInputField(
// // //                   title: 'كود الصنف *',
// // //                   hint: 'الكود',
// // //                   initialValue: _itemCode,
// // //                   onChanged: (value) => setState(() => _itemCode = value),
// // //                   type: DSInputType.number,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // اسم الصنف
// // //           DSInputField(
// // //             title: 'اسم الصنف *',
// // //             hint: 'أدخل اسم الصنف',
// // //             initialValue: _name,
// // //             onChanged: (value) => setState(() => _name = value),
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // الاسم الإنجليزي
// // //           DSInputField(
// // //             title: 'اسم الصنف (إنجليزي)',
// // //             hint: 'أدخل الاسم بالإنجليزية',
// // //             initialValue: _enName,
// // //             onChanged: (value) => setState(() => _enName = value),
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // صف الصورة والنوع والباركود
// // //           Row(
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [
// // //               // الصورة
// // //               _buildImageSection(),
// // //               const SizedBox(width: 14),
// // //               // النوع والباركود
// // //               Expanded(
// // //                 child: Column(
// // //                   children: [
// // //                     CustomDropdown<int?>(
// // //                       marginTop: 0,
// // //                       items:
// // //                           _typeOptions
// // //                               .map((option) => option['value'] as int?)
// // //                               .toList(),
// // //                       value: _selectedType,
// // //                       onChanged: (value) {
// // //                         setState(() {
// // //                           _selectedType = value;
// // //                         });
// // //                       },
// // //                       itemBuilder: (item) {
// // //                         final option = _typeOptions.firstWhere(
// // //                           (opt) => opt['value'] == item,
// // //                           orElse: () => {'value': 0, 'label': 'عادي'},
// // //                         );
// // //                         return option['label'] as String;
// // //                       },
// // //                       title: 'نوع الصنف',
// // //                       hint: 'اختر نوع الصنف',
// // //                     ),
// // //                     const SizedBox(height: 16),
// // //                     DSInputField(
// // //                       title: 'الباركود',
// // //                       hint: 'أدخل الباركود',
// // //                       initialValue: _barcode,
// // //                       onChanged: (value) => setState(() => _barcode = value),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // الضريبة
// // //           Row(
// // //             children: [
// // //               Expanded(
// // //                 child: LabeledCheckbox(
// // //                   value: _hasTax,
// // //                   hasBorder: false,
// // //                   label: 'خاضع للضريبة',
// // //                   onChanged: (val) => setState(() => _hasTax = val ?? false),
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 16),
// // //               Expanded(
// // //                 child: DSInputField(
// // //                   hint: '0.0',
// // //                   enabled: _hasTax,
// // //                   initialValue: _taxRate,
// // //                   onChanged: (value) => setState(() => _taxRate = value),
// // //                   type: DSInputType.number,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 16),

// // //           // الوصف
// // //           DSInputField(
// // //             title: 'وصف الصنف',
// // //             hint: 'اكتب وصفاً للصنف...',
// // //             initialValue: _description,
// // //             onChanged: (value) => setState(() => _description = value),
// // //             maxLines: 3,
// // //           ),
// // //           const SizedBox(height: 8),

// // //           // إيقاف الصنف
// // //           LabeledCheckbox(
// // //             marginTop: 8,
// // //             value: _isStopped,
// // //             label: 'إيقاف الصنف',
// // //             onChanged: (val) => setState(() => _isStopped = val ?? false),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildStep2() {
// // //     return SingleChildScrollView(
// // //       padding: const EdgeInsets.all(16),
// // //       child: Column(
// // //         children: [
// // //           Text(
// // //             "إضافة وحدات للصنف",
// // //             style: context.titleMedium?.copyWith(
// // //               fontWeight: FontWeight.bold,
// // //               color: context.primaryColor,
// // //             ),
// // //           ),
// // //           const SizedBox(height: 8),
// // //           Text(
// // //             "أضف أسعار وخصائص كل وحدة للصنف",
// // //             style: context.bodyMedium?.copyWith(color: context.textSecondary),
// // //             textAlign: TextAlign.center,
// // //           ),
// // //           const SizedBox(height: 20),

// // //           ..._units.asMap().entries.map((entry) {
// // //             final index = entry.key;
// // //             final unit = entry.value;
// // //             return _buildUnitCard(index, unit);
// // //           }),
// // //           const SizedBox(height: 16),

// // //           DSButton(
// // //             variant: DSButtonVariant.outlined,
// // //             onPressed: _addNewUnit,
// // //             label: "إضافة وحدة جديدة",
// // //             icon: Icons.add,
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildNavigationButtons() {
// // //     return Row(
// // //       children: [
// // //         if (_currentStep == 1)
// // //           Expanded(
// // //             child: DSButton(
// // //               variant: DSButtonVariant.secondary,
// // //               onPressed: _previousStep,
// // //               label: "رجوع",
// // //               icon: Icons.arrow_back,
// // //             ),
// // //           ),
// // //         if (_currentStep == 1) const SizedBox(width: 12),
// // //         Expanded(
// // //           flex: _currentStep == 0 ? 2 : 1,
// // //           child: DSButton(
// // //             onPressed: () {
// // //               if (_currentStep == 0) {
// // //                 _nextStep();
// // //               } else if (_currentStep == 1) {
// // //                 _saveAll();
// // //               }
// // //             },
// // //             label: _currentStep == 0 ? "التالي لإضافة الوحدات" : "حفظ الكل",
// // //             icon: _currentStep == 0 ? Icons.arrow_forward : Icons.save,
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildImageSection() {
// // //     return GestureDetector(
// // //       onTap: _pickImage,
// // //       child: Container(
// // //         height: 120,
// // //         width: 120,
// // //         decoration: BoxDecoration(
// // //           borderRadius: BorderRadius.circular(12),
// // //           border: Border.all(
// // //             color: context.outlineColor.withOpacity(0.4),
// // //             width: 1.5,
// // //           ),
// // //           color: context.primaryContainer.withOpacity(0.3),
// // //           image:
// // //               _selectedImage != null
// // //                   ? DecorationImage(
// // //                     image: FileImage(_selectedImage!),
// // //                     fit: BoxFit.cover,
// // //                   )
// // //                   : widget.item?.itemImage != null
// // //                   ? DecorationImage(
// // //                     image: MemoryImage(widget.item!.itemImage!),
// // //                     fit: BoxFit.cover,
// // //                   )
// // //                   : null,
// // //         ),
// // //         child:
// // //             _selectedImage == null && widget.item?.itemImage == null
// // //                 ? Column(
// // //                   mainAxisAlignment: MainAxisAlignment.center,
// // //                   children: [
// // //                     Icon(
// // //                       Icons.add_photo_alternate_outlined,
// // //                       color: context.primaryColor,
// // //                       size: 32,
// // //                     ),
// // //                     const SizedBox(height: 8),
// // //                     Text(
// // //                       "إضافة صورة",
// // //                       style: context.bodySmall?.copyWith(
// // //                         color: context.textSecondary,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 )
// // //                 : Stack(
// // //                   children: [
// // //                     Positioned(
// // //                       top: 4,
// // //                       right: 4,
// // //                       child: GestureDetector(
// // //                         onTap: _removeImage,
// // //                         child: Container(
// // //                           decoration: BoxDecoration(
// // //                             color: Colors.black.withOpacity(0.6),
// // //                             shape: BoxShape.circle,
// // //                           ),
// // //                           padding: const EdgeInsets.all(4),
// // //                           child: Icon(
// // //                             Icons.close,
// // //                             color: Colors.white,
// // //                             size: 16,
// // //                           ),
// // //                         ),
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildUnitCard(int index, ItemUnitEntity unit) {
// // //     final unitInfo = _unitOptions.firstWhere(
// // //       (opt) => opt['id'] == unit.itemUnitId,
// // //       orElse: () => _unitOptions.first,
// // //     );

// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Row(
// // //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //           children: [
// // //             Text(
// // //               "الوحدة ${index + 1} - ${unitInfo['name']}",
// // //               style: context.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
// // //             ),
// // //             if (_units.length > 1)
// // //               IconButton(
// // //                 onPressed: () => _removeUnit(index),
// // //                 icon: Icon(
// // //                   Icons.delete_outline,
// // //                   color: context.errorColor,
// // //                   size: 20,
// // //                 ),
// // //                 padding: EdgeInsets.zero,
// // //                 constraints: const BoxConstraints(),
// // //               ),
// // //           ],
// // //         ),
// // //         const SizedBox(height: 12),

// // //         // نوع الوحدة وعامل التحويل
// // //         Row(
// // //           children: [
// // //             Expanded(
// // //               child: CustomDropdown<int>(
// // //                 items: _unitOptions.map((opt) => opt['id'] as int).toList(),
// // //                 value: unit.itemUnitId,
// // //                 onChanged: (value) {
// // //                   final selectedUnit = _unitOptions.firstWhere(
// // //                     (opt) => opt['id'] == value,
// // //                   );
// // //                   _updateUnit(
// // //                     index,
// // //                     unit.copyWith(
// // //                       itemUnitId: value!,
// // //                       unitFactor: selectedUnit['factor'] as int,
// // //                     ),
// // //                   );
// // //                 },
// // //                 itemBuilder: (item) {
// // //                   final option = _unitOptions.firstWhere(
// // //                     (opt) => opt['id'] == item,
// // //                   );
// // //                   return option['name'] as String;
// // //                 },
// // //                 title: 'نوع الوحدة',
// // //                 hint: 'اختر نوع الوحدة',
// // //               ),
// // //             ),
// // //             const SizedBox(width: 12),
// // //             Expanded(
// // //               child: DSInputField(
// // //                 title: 'عامل التحويل',
// // //                 hint: '1',
// // //                 initialValue: unit.unitFactor?.toString() ?? '1',
// // //                 onChanged: (value) {
// // //                   _updateUnit(
// // //                     index,
// // //                     unit.copyWith(unitFactor: int.tryParse(value) ?? 1),
// // //                   );
// // //                 },
// // //                 type: DSInputType.number,
// // //                 enabled: false,
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //         const SizedBox(height: 12),

// // //         // الأسعار
// // //         Row(
// // //           children: [
// // //             Expanded(
// // //               child: DSInputField(
// // //                 title: 'سعر البيع *',
// // //                 hint: '0',
// // //                 initialValue: unit.retailPrice.toString(),
// // //                 onChanged: (value) {
// // //                   _updateUnit(
// // //                     index,
// // //                     unit.copyWith(retailPrice: int.tryParse(value) ?? 0),
// // //                   );
// // //                 },
// // //                 type: DSInputType.number,
// // //               ),
// // //             ),
// // //             const SizedBox(width: 12),
// // //             Expanded(
// // //               child: DSInputField(
// // //                 title: 'سعر الجملة *',
// // //                 hint: '0',
// // //                 initialValue: unit.wholeSaleprice.toString(),
// // //                 onChanged: (value) {
// // //                   _updateUnit(
// // //                     index,
// // //                     unit.copyWith(wholeSaleprice: int.tryParse(value) ?? 0),
// // //                   );
// // //                 },
// // //                 type: DSInputType.number,
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //         const SizedBox(height: 12),

// // //         // التكلفة والخصم
// // //         Row(
// // //           children: [
// // //             Expanded(
// // //               child: DSInputField(
// // //                 title: 'التكلفة الأولية',
// // //                 hint: '0',
// // //                 initialValue: unit.intialCost.toString(),
// // //                 onChanged: (value) {
// // //                   _updateUnit(
// // //                     index,
// // //                     unit.copyWith(intialCost: int.tryParse(value) ?? 0),
// // //                   );
// // //                 },
// // //                 type: DSInputType.number,
// // //               ),
// // //             ),
// // //             const SizedBox(width: 12),
// // //             Expanded(
// // //               child: DSInputField(
// // //                 title: 'الخصم %',
// // //                 hint: '0',
// // //                 initialValue: unit.itemDiscount.toString(),
// // //                 onChanged: (value) {
// // //                   _updateUnit(
// // //                     index,
// // //                     unit.copyWith(itemDiscount: int.tryParse(value) ?? 0),
// // //                   );
// // //                 },
// // //                 type: DSInputType.number,
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //         const SizedBox(height: 12),

// // //         // الباركود
// // //         DSInputField(
// // //           title: 'باركود الوحدة',
// // //           hint: 'أدخل الباركود',
// // //           initialValue: unit.unitBarcode,
// // //           onChanged: (value) {
// // //             _updateUnit(index, unit.copyWith(unitBarcode: value));
// // //           },
// // //         ),
// // //         const SizedBox(height: 12),

// // //         // الخيارات
// // //         Row(
// // //           children: [
// // //             Expanded(
// // //               child: LabeledCheckbox(
// // //                 value: unit.unitBuy ?? true,
// // //                 label: 'مسموح بالشراء',
// // //                 onChanged: (val) {
// // //                   _updateUnit(index, unit.copyWith(unitBuy: val ?? true));
// // //                 },
// // //               ),
// // //             ),
// // //             Expanded(
// // //               child: LabeledCheckbox(
// // //                 value: unit.unitSale ?? true,
// // //                 label: 'مسموح بالبيع',
// // //                 onChanged: (val) {
// // //                   _updateUnit(index, unit.copyWith(unitSale: val ?? true));
// // //                 },
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }


// // // // import 'dart:io';
// // // // import 'dart:typed_data';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:get/get.dart';
// // // // import 'package:image_picker/image_picker.dart';
// // // // import 'package:tailoring/src/core/constants/constants.dart';
// // // // import 'package:tailoring/src/core/enums/button_variant.dart';
// // // // import 'package:tailoring/src/core/enums/input_type.dart';
// // // // import 'package:tailoring/src/core/enums/status.dart';
// // // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // // import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// // // // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// // // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_with_units_entity.dart';
// // // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
// // // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
// // // // import 'package:tailoring/src/features/tailoring_core/presentation/widgets/items/add_item_units_widget.dart';

// // // // class AddItemWidget extends StatelessWidget {
// // // //   final ItemEntity? item;
// // // //   final bool isEditing;

// // // //   const AddItemWidget({super.key, this.item, this.isEditing = false});

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Container(
// // // //       constraints: BoxConstraints(
// // // //         maxHeight: MediaQuery.of(context).size.height * 0.85,
// // // //       ),
// // // //       decoration: BoxDecoration(
// // // //         borderRadius: const BorderRadius.only(
// // // //           topLeft: Radius.circular(20),
// // // //           topRight: Radius.circular(20),
// // // //         ),
// // // //         color: context.background,
// // // //       ),
// // // //       child: Column(
// // // //         mainAxisSize: MainAxisSize.min,
// // // //         children: [_buildHeader(context), Expanded(child: _buildContent())],
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _buildHeader(BuildContext context) {
// // // //     return Column(
// // // //       children: [
// // // //         const SizedBox(height: 12),
// // // //         Container(
// // // //           width: 40,
// // // //           height: 4,
// // // //           decoration: BoxDecoration(
// // // //             color: context.outlineColor.withOpacity(0.4),
// // // //             borderRadius: BorderRadius.circular(2),
// // // //           ),
// // // //         ),
// // // //         const SizedBox(height: 16),
// // // //         Padding(
// // // //           padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //           child: Row(
// // // //             children: [
// // // //               Text(
// // // //                 isEditing ? "تعديل الصنف" : "إضافة صنف جديد",
// // // //                 style: context.titleMedium?.copyWith(
// // // //                   fontWeight: FontWeight.bold,
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //         const SizedBox(height: 8),
// // // //       ],
// // // //     );
// // // //   }

// // // //   Widget _buildContent() {
// // // //     return Flexible(
// // // //       child: SingleChildScrollView(
// // // //         physics: const ClampingScrollPhysics(),
// // // //         padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //         child: Padding(
// // // //           padding: const EdgeInsets.only(bottom: 16),
// // // //           child: _BuildItemForm(isEditing: isEditing, item: item),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class _BuildItemForm extends StatefulWidget {
// // // //   final bool isEditing;
// // // //   final ItemEntity? item;

// // // //   const _BuildItemForm({required this.isEditing, this.item});

// // // //   @override
// // // //   State<_BuildItemForm> createState() => _BuildItemFormState();
// // // // }

// // // // class _BuildItemFormState extends State<_BuildItemForm> {
// // // //   final ItemController _itemsController = Get.find<ItemController>();
// // // //   final ItemGroupController _itemGroupsController =
// // // //       Get.find<ItemGroupController>();
// // // //   final ImagePicker _picker = ImagePicker();

// // // //   File? _selectedImage;
// // // //   String _name = '';
// // // //   String _enName = '';
// // // //   String _itemCode = '';
// // // //   String _description = '';
// // // //   String _barcode = '';
// // // //   String _taxRate = '0.0';

// // // //   String _selectedGroupName = '';
// // // //   int? _selectedType;

// // // //   bool _hasTax = false;
// // // //   bool _isStopped = false;

// // // //   final List<Map<String, dynamic>> _typeOptions = [
// // // //     {'value': 0, 'label': 'عادي'},
// // // //     {'value': 1, 'label': 'إلكتروني'},
// // // //     {'value': 2, 'label': 'خدمي'},
// // // //   ];

// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _initializeForm();
// // // //   }

// // // //   void _initializeForm() {
// // // //     if (widget.item != null) {
// // // //       _name = widget.item!.name;
// // // //       _enName = widget.item!.enName ?? '';
// // // //       _itemCode = widget.item!.itemCode.toString();
// // // //       _description = widget.item!.itemDescription ?? '';
// // // //       _barcode = widget.item!.itemBarcode ?? '';
// // // //       _taxRate = widget.item!.taxRate?.toString() ?? '0.0';
// // // //       _selectedType = widget.item!.type;
// // // //       _hasTax = widget.item!.hasTax ?? false;
// // // //       _isStopped = widget.item!.isStopped ?? false;

// // // //       if (widget.item!.itemGroupId != 0) {
// // // //         final group = _itemGroupsController.findById(widget.item!.itemGroupId);
// // // //         _selectedGroupName = group?.name ?? '';
// // // //       }
// // // //     }
// // // //   }

// // // //   List<String> _getGroupNames() {
// // // //     return _itemGroupsController.itemGroups
// // // //         .where((group) => group.status == true)
// // // //         .map((group) => group.name)
// // // //         .toList();
// // // //   }

// // // //   Future<void> _pickImage() async {
// // // //     final picked = await _picker.pickImage(
// // // //       source: ImageSource.gallery,
// // // //       imageQuality: 75,
// // // //     );
// // // //     if (picked != null) {
// // // //       setState(() {
// // // //         _selectedImage = File(picked.path);
// // // //       });
// // // //     }
// // // //   }

// // // //   void _removeImage() {
// // // //     setState(() => _selectedImage = null);
// // // //   }

// // // //   bool _validateForm() {
// // // //     if (_name.trim().isEmpty) {
// // // //       MessageServiceProvider.snackBar(
// // // //         toastType: ToastType.error,
// // // //         message: 'يرجى إدخال اسم الصنف',
// // // //       );
// // // //       return false;
// // // //     }

// // // //     if (_itemCode.trim().isEmpty) {
// // // //       MessageServiceProvider.snackBar(
// // // //         toastType: ToastType.error,
// // // //         message: 'يرجى إدخال كود الصنف',
// // // //       );
// // // //       return false;
// // // //     }

// // // //     if (_selectedGroupName.isEmpty) {
// // // //       MessageServiceProvider.snackBar(
// // // //         toastType: ToastType.error,
// // // //         message: 'يرجى اختيار مجموعة الصنف',
// // // //       );
// // // //       return false;
// // // //     }

// // // //     return true;
// // // //   }

// // // //   Future<void> _saveItem() async {
// // // //     if (!_validateForm()) return;

// // // //     final group = _itemGroupsController.findByName(_selectedGroupName);
// // // //     if (group.id == null) {
// // // //       MessageServiceProvider.snackBar(
// // // //         toastType: ToastType.error,
// // // //         message: 'مجموعة الصنف غير صحيحة',
// // // //       );
// // // //       return;
// // // //     }

// // // //     Uint8List? imageBytes;
// // // //     if (_selectedImage != null) {
// // // //       imageBytes = await _selectedImage!.readAsBytes();
// // // //     }

// // // //     final itemEntity = ItemEntity(
// // // //       id: widget.isEditing ? widget.item!.id : null,
// // // //       name: _name.trim(),
// // // //       enName: _enName.trim().isEmpty ? null : _enName.trim(),
// // // //       itemCode: int.tryParse(_itemCode) ?? 0,
// // // //       itemGroupId: group.id!,
// // // //       type: _selectedType ?? 0,
// // // //       itemImage: imageBytes ?? widget.item?.itemImage,
// // // //       hasTax: _hasTax,
// // // //       taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
// // // //       isStopped: _isStopped,
// // // //       stopDate: _isStopped ? DateTime.now().toString() : null,
// // // //       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
// // // //       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
// // // //       createdAt:
// // // //           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
// // // //       createdBy: 1,
// // // //       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
// // // //     );

// // // //     final success = await _itemsController.addOrUpdateItem(
// // // //       isEditing: widget.isEditing,
// // // //       itemWithUnits: ItemWithUnits(item: itemEntity, units: []),
// // // //     );

// // // //     if (success) {
// // // //       Get.back();
// // // //     }
// // // //   }

// // // //   Future<void> _saveAndGoToUnits() async {
// // // //     // if (!_validateForm()) return;

// // // //     // final group = _itemGroupsController.findByName(_selectedGroupName);
// // // //     // if (group.id == null) {
// // // //     //   MessageServiceProvider.snackBar(
// // // //     //     toastType: ToastType.error,
// // // //     //     message: 'مجموعة الصنف غير صحيحة',
// // // //     //   );
// // // //     //   return;
// // // //     // }

// // // //     // Uint8List? imageBytes;
// // // //     // if (_selectedImage != null) {
// // // //     //   imageBytes = await _selectedImage!.readAsBytes();
// // // //     // }

// // // //     final itemEntity = ItemEntity(
// // // //       id: widget.isEditing ? widget.item!.id : null,
// // // //       name: _name.trim(),
// // // //       enName: _enName.trim().isEmpty ? null : _enName.trim(),
// // // //       itemCode: int.tryParse(_itemCode) ?? 0,
// // // //       itemGroupId: 0,
// // // //       type: _selectedType ?? 0,
// // // //       // itemImage: imageBytes ?? widget.item?.itemImage,
// // // //       hasTax: _hasTax,
// // // //       taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
// // // //       isStopped: _isStopped,
// // // //       stopDate: _isStopped ? DateTime.now().toString() : null,
// // // //       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
// // // //       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
// // // //       createdAt:
// // // //           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
// // // //       createdBy: 1,
// // // //       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
// // // //     );

// // // //     // حفظ الصنف أولاً
// // // //     // final success = await _itemsController.addOrUpdateItem(
// // // //     //   isEditing: widget.isEditing,
// // // //     //   itemWithUnits: ItemWithUnits(item: itemEntity, units: []),
// // // //     // );

// // // //     // if (success) {
// // // //     // الانتقال إلى شاشة إضافة الوحدات
// // // //     _openAddItemUnits(itemEntity);
// // // //     // }
// // // //   }

// // // //   void _openAddItemUnits(ItemEntity item) {
// // // //     Get.bottomSheet(
// // // //       AddItemUnitsWidget(item: item),
// // // //       isDismissible: true,
// // // //       isScrollControlled: true,
// // // //     );
// // // //   }

// // // //   Widget _buildImageSection() {
// // // //     return GestureDetector(
// // // //       onTap: _pickImage,
// // // //       child: Container(
// // // //         height: 120,
// // // //         width: 120,
// // // //         decoration: BoxDecoration(
// // // //           borderRadius: BorderRadius.circular(12),
// // // //           border: Border.all(
// // // //             color: context.outlineColor.withOpacity(0.4),
// // // //             width: 1.5,
// // // //           ),
// // // //           color: context.primaryContainer.withOpacity(0.3),
// // // //           image:
// // // //               _selectedImage != null
// // // //                   ? DecorationImage(
// // // //                     image: FileImage(_selectedImage!),
// // // //                     fit: BoxFit.cover,
// // // //                   )
// // // //                   : widget.item?.itemImage != null
// // // //                   ? DecorationImage(
// // // //                     image: MemoryImage(widget.item!.itemImage!),
// // // //                     fit: BoxFit.cover,
// // // //                   )
// // // //                   : null,
// // // //         ),
// // // //         child:
// // // //             _selectedImage == null && widget.item?.itemImage == null
// // // //                 ? Column(
// // // //                   mainAxisAlignment: MainAxisAlignment.center,
// // // //                   children: [
// // // //                     Icon(
// // // //                       Icons.add_photo_alternate_outlined,
// // // //                       color: context.primaryColor,
// // // //                       size: 32,
// // // //                     ),
// // // //                     const SizedBox(height: 8),
// // // //                     Text(
// // // //                       "إضافة صورة",
// // // //                       style: context.bodySmall?.copyWith(
// // // //                         color: context.textSecondary,
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 )
// // // //                 : Stack(
// // // //                   children: [
// // // //                     Positioned(
// // // //                       top: 4,
// // // //                       right: 4,
// // // //                       child: GestureDetector(
// // // //                         onTap: _removeImage,
// // // //                         child: Container(
// // // //                           decoration: BoxDecoration(
// // // //                             color: Colors.black.withOpacity(0.6),
// // // //                             shape: BoxShape.circle,
// // // //                           ),
// // // //                           padding: const EdgeInsets.all(4),
// // // //                           child: Icon(
// // // //                             Icons.close,
// // // //                             color: Colors.white,
// // // //                             size: 16,
// // // //                           ),
// // // //                         ),
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //       ),
// // // //     );
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     final groupNames = _getGroupNames();

// // // //     return Column(
// // // //       mainAxisSize: MainAxisSize.min,
// // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // //       children: [
// // // //         // الاسم العربي والكود
// // // //         Row(
// // // //           children: [
// // // //             Expanded(
// // // //               flex: 2,
// // // //               child: // التصنيف
// // // //                   CustomDropdown<String>(
// // // //                 items: groupNames,
// // // //                 value: _selectedGroupName,
// // // //                 onChanged: (value) {
// // // //                   setState(() {
// // // //                     _selectedGroupName = value!;
// // // //                   });
// // // //                 },
// // // //                 itemBuilder: (item) => item,
// // // //                 title: 'التصنيف *',
// // // //                 hint: groupNames.isEmpty ? 'لا توجد تصنيفات' : 'اختر التصنيف',
// // // //                 enabled: groupNames.isNotEmpty,
// // // //               ),
// // // //             ),
// // // //             const SizedBox(width: 12),
// // // //             Expanded(
// // // //               child: DSInputField(
// // // //                 title: 'كود الصنف *',
// // // //                 hint: 'الكود',
// // // //                 initialValue: _itemCode,
// // // //                 onChanged: (value) => setState(() => _itemCode = value),
// // // //                 type: DSInputType.number,
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //         DSInputField(
// // // //           title: 'اسم الصنف *',
// // // //           hint: 'أدخل اسم الصنف',
// // // //           initialValue: _name,
// // // //           onChanged: (value) => setState(() => _name = value),
// // // //         ),
// // // //         // الاسم الإنجليزي
// // // //         DSInputField(
// // // //           title: 'اسم الصنف (إنجليزي)',
// // // //           hint: 'أدخل الاسم بالإنجليزية',
// // // //           initialValue: _enName,
// // // //           onChanged: (value) => setState(() => _enName = value),
// // // //         ),

// // // //         SizedBox(height: 8),
// // // //         // صف الصورة والتصنيف والنوع
// // // //         Row(
// // // //           crossAxisAlignment: CrossAxisAlignment.center,
// // // //           children: [
// // // //             // الصورة
// // // //             _buildImageSection(),
// // // //             const SizedBox(width: 14),

// // // //             // العمود للتصنيف والنوع
// // // //             Expanded(
// // // //               child: Column(
// // // //                 children: [
// // // //                   // النوع
// // // //                   CustomDropdown<int?>(
// // // //                     marginTop: 0,
// // // //                     items:
// // // //                         _typeOptions
// // // //                             .map((option) => option['value'] as int?)
// // // //                             .toList(),
// // // //                     value: _selectedType,
// // // //                     onChanged: (value) {
// // // //                       setState(() {
// // // //                         _selectedType = value;
// // // //                       });
// // // //                     },
// // // //                     itemBuilder: (item) {
// // // //                       final option = _typeOptions.firstWhere(
// // // //                         (opt) => opt['value'] == item,
// // // //                         orElse: () => {'value': 0, 'label': 'عادي'},
// // // //                       );
// // // //                       return option['label'] as String;
// // // //                     },
// // // //                     title: 'نوع الصنف',
// // // //                     hint: 'اختر نوع الصنف',
// // // //                   ),

// // // //                   // الباركود
// // // //                   DSInputField(
// // // //                     title: 'الباركود',
// // // //                     hint: 'أدخل الباركود',
// // // //                     initialValue: _barcode,
// // // //                     onChanged: (value) => setState(() => _barcode = value),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),

// // // //         // صف خاضع للضريبة وإيقاف الصنف
// // // //         Row(
// // // //           crossAxisAlignment: CrossAxisAlignment.center,
// // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // //           children: [
// // // //             // خاضع للضريبة
// // // //             Expanded(
// // // //               child: LabeledCheckbox(
// // // //                 value: _hasTax,
// // // //                 hasBorder: false,
// // // //                 label: 'خاضع للضريبة',
// // // //                 onChanged: (val) => setState(() => _hasTax = val ?? false),
// // // //               ),
// // // //             ),

// // // //             // نسبة الضريبة إذا كانت مفعلة
// // // //             const SizedBox(width: 16),
// // // //             Expanded(
// // // //               child: DSInputField(
// // // //                 // title: 'نسبة الضريبة %',
// // // //                 hint: '0.0',
// // // //                 enabled: _hasTax,
// // // //                 initialValue: _taxRate,
// // // //                 onChanged: (value) => setState(() => _taxRate = value),
// // // //                 type: DSInputType.number,
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),

// // // //         // الوصف
// // // //         DSInputField(
// // // //           title: 'وصف الصنف',
// // // //           hint: 'اكتب وصفاً للصنف...',
// // // //           initialValue: _description,
// // // //           onChanged: (value) => setState(() => _description = value),
// // // //           maxLines: 3,
// // // //         ),
// // // //         // const SizedBox(height: 8),
// // // //         // إيقاف الصنف
// // // //         LabeledCheckbox(
// // // //           marginTop: 8,
// // // //           value: _isStopped,
// // // //           label: 'إيقاف الصنف',
// // // //           onChanged: (val) => setState(() => _isStopped = val ?? false),
// // // //         ),
// // // //         const SizedBox(height: 16),

// // // //         // أزرار الحفظ والإلغاء والتالي
// // // //         Row(
// // // //           children: [
// // // //             Expanded(
// // // //               child: DSButton(
// // // //                 variant: DSButtonVariant.secondary,
// // // //                 onPressed: () => Get.back(),
// // // //                 label: "إلغاء",
// // // //               ),
// // // //             ),
// // // //             const SizedBox(width: 8),
// // // //             Expanded(
// // // //               child: DSButton(
// // // //                 onPressed: groupNames.isNotEmpty ? _saveItem : () {},
// // // //                 label: widget.isEditing ? "تحديث" : "حفظ",
// // // //               ),
// // // //             ),
// // // //             const SizedBox(width: 8),
// // // //             Expanded(
// // // //               child: DSButton(
// // // //                 onPressed: _saveAndGoToUnits,
// // // //                 label: "التالي",
// // // //                 variant: DSButtonVariant.primary,
// // // //                 icon: Icons.arrow_forward,
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }
// // // // }





// // // // // import 'dart:io';
// // // // // import 'dart:typed_data';
// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:get/get.dart';
// // // // // import 'package:image_picker/image_picker.dart';
// // // // // import 'package:tailoring/src/core/constants/constants.dart';
// // // // // import 'package:tailoring/src/core/enums/button_variant.dart';
// // // // // import 'package:tailoring/src/core/enums/input_type.dart';
// // // // // import 'package:tailoring/src/core/enums/status.dart';
// // // // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // // // import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// // // // // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // // // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // // // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// // // // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_with_units_entity.dart';
// // // // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
// // // // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

// // // // // class AddItemWidget extends StatelessWidget {
// // // // //   final ItemEntity? item;
// // // // //   final bool isEditing;

// // // // //   const AddItemWidget({super.key, this.item, this.isEditing = false});

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Container(
// // // // //       constraints: BoxConstraints(
// // // // //         maxHeight: MediaQuery.of(context).size.height * 0.85,
// // // // //       ),
// // // // //       decoration: BoxDecoration(
// // // // //         borderRadius: const BorderRadius.only(
// // // // //           topLeft: Radius.circular(20),
// // // // //           topRight: Radius.circular(20),
// // // // //         ),
// // // // //         color: context.background,
// // // // //       ),
// // // // //       child: Column(
// // // // //         mainAxisSize: MainAxisSize.min,
// // // // //         children: [_buildHeader(context), Expanded(child: _buildContent())],
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _buildHeader(BuildContext context) {
// // // // //     return Column(
// // // // //       children: [
// // // // //         const SizedBox(height: 12),
// // // // //         Container(
// // // // //           width: 40,
// // // // //           height: 4,
// // // // //           decoration: BoxDecoration(
// // // // //             color: context.outlineColor.withOpacity(0.4),
// // // // //             borderRadius: BorderRadius.circular(2),
// // // // //           ),
// // // // //         ),
// // // // //         const SizedBox(height: 16),
// // // // //         Padding(
// // // // //           padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // //           child: Row(
// // // // //             children: [
// // // // //               Text(
// // // // //                 isEditing ? "تعديل الصنف" : "إضافة صنف جديد",
// // // // //                 style: context.titleMedium?.copyWith(
// // // // //                   fontWeight: FontWeight.bold,
// // // // //                 ),
// // // // //               ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //         const SizedBox(height: 8),
// // // // //       ],
// // // // //     );
// // // // //   }

// // // // //   // Widget _buildHeader(BuildContext context) {
// // // // //   //   return Container(
// // // // //   //     padding: const EdgeInsets.all(20),
// // // // //   //     decoration: BoxDecoration(
// // // // //   //       border: Border(
// // // // //   //         bottom: BorderSide(
// // // // //   //           color: context.outlineColor.withOpacity(0.2),
// // // // //   //           width: 1,
// // // // //   //         ),
// // // // //   //       ),
// // // // //   //     ),
// // // // //   //     child: Row(
// // // // //   //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // //   //       children: [
// // // // //   //         Text(
// // // // //   //           isEditing ? "تعديل الصنف" : "إضافة صنف جديد",
// // // // //   //           style: context.titleLarge?.copyWith(fontWeight: FontWeight.bold),
// // // // //   //         ),
// // // // //   //         IconButton(
// // // // //   //           onPressed: () => Get.back(),
// // // // //   //           icon: Icon(Icons.close, color: context.textSecondary),
// // // // //   //         ),
// // // // //   //       ],
// // // // //   //     ),
// // // // //   //   );
// // // // //   // }

// // // // //   Widget _buildContent() {
// // // // //     return Flexible(
// // // // //       child: SingleChildScrollView(
// // // // //         physics: const ClampingScrollPhysics(),
// // // // //         padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // //         child: Padding(
// // // // //           padding: const EdgeInsets.only(bottom: 16),
// // // // //           child: _BuildItemForm(isEditing: isEditing, item: item),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // // // //   Widget _buildContent() {
// // // // // //     return SingleChildScrollView(
// // // // // //       physics: const BouncingScrollPhysics(),
// // // // // //       padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // // //       child: _BuildItemForm(isEditing: isEditing, item: item),
// // // // // //     );
// // // // // //   }
// // // // // // }

// // // // // class _BuildItemForm extends StatefulWidget {
// // // // //   final bool isEditing;
// // // // //   final ItemEntity? item;

// // // // //   const _BuildItemForm({required this.isEditing, this.item});

// // // // //   @override
// // // // //   State<_BuildItemForm> createState() => _BuildItemFormState();
// // // // // }

// // // // // class _BuildItemFormState extends State<_BuildItemForm> {
// // // // //   final ItemController _itemsController = Get.find<ItemController>();
// // // // //   final ItemGroupController _itemGroupsController =
// // // // //       Get.find<ItemGroupController>();
// // // // //   final ImagePicker _picker = ImagePicker();

// // // // //   File? _selectedImage;
// // // // //   String _name = '';
// // // // //   String _enName = '';
// // // // //   String _itemCode = '';
// // // // //   String _description = '';
// // // // //   String _barcode = '';
// // // // //   String _taxRate = '0.0';

// // // // //   String _selectedGroupName = '';
// // // // //   int? _selectedType;

// // // // //   bool _hasTax = false;
// // // // //   bool _isStopped = false;

// // // // //   final List<Map<String, dynamic>> _typeOptions = [
// // // // //     {'value': 0, 'label': 'عادي'},
// // // // //     {'value': 1, 'label': 'إلكتروني'},
// // // // //     {'value': 2, 'label': 'خدمي'},
// // // // //   ];

// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();
// // // // //     _initializeForm();
// // // // //   }

// // // // //   void _initializeForm() {
// // // // //     if (widget.item != null) {
// // // // //       _name = widget.item!.name;
// // // // //       _enName = widget.item!.enName ?? '';
// // // // //       _itemCode = widget.item!.itemCode.toString();
// // // // //       _description = widget.item!.itemDescription ?? '';
// // // // //       _barcode = widget.item!.itemBarcode ?? '';
// // // // //       _taxRate = widget.item!.taxRate?.toString() ?? '0.0';
// // // // //       _selectedType = widget.item!.type;
// // // // //       _hasTax = widget.item!.hasTax ?? false;
// // // // //       _isStopped = widget.item!.isStopped ?? false;

// // // // //       if (widget.item!.itemGroupId != 0) {
// // // // //         final group = _itemGroupsController.findById(widget.item!.itemGroupId);
// // // // //         _selectedGroupName = group?.name ?? '';
// // // // //       }
// // // // //     }
// // // // //   }

// // // // //   List<String> _getGroupNames() {
// // // // //     return _itemGroupsController.itemGroups
// // // // //         .where((group) => group.status == true)
// // // // //         .map((group) => group.name)
// // // // //         .toList();
// // // // //   }

// // // // //   Future<void> _pickImage() async {
// // // // //     final picked = await _picker.pickImage(
// // // // //       source: ImageSource.gallery,
// // // // //       imageQuality: 75,
// // // // //     );
// // // // //     if (picked != null) {
// // // // //       setState(() {
// // // // //         _selectedImage = File(picked.path);
// // // // //       });
// // // // //     }
// // // // //   }

// // // // //   void _removeImage() {
// // // // //     setState(() => _selectedImage = null);
// // // // //   }

// // // // //   bool _validateForm() {
// // // // //     if (_name.trim().isEmpty) {
// // // // //       MessageServiceProvider.snackBar(
// // // // //         toastType: ToastType.error,
// // // // //         message: 'يرجى إدخال اسم الصنف',
// // // // //       );
// // // // //       return false;
// // // // //     }

// // // // //     if (_itemCode.trim().isEmpty) {
// // // // //       MessageServiceProvider.snackBar(
// // // // //         toastType: ToastType.error,
// // // // //         message: 'يرجى إدخال كود الصنف',
// // // // //       );
// // // // //       return false;
// // // // //     }

// // // // //     if (_selectedGroupName.isEmpty) {
// // // // //       MessageServiceProvider.snackBar(
// // // // //         toastType: ToastType.error,
// // // // //         message: 'يرجى اختيار مجموعة الصنف',
// // // // //       );
// // // // //       return false;
// // // // //     }

// // // // //     return true;
// // // // //   }

// // // // //   Future<void> _saveItem() async {
// // // // //     if (!_validateForm()) return;

// // // // //     final group = _itemGroupsController.findByName(_selectedGroupName);
// // // // //     if (group.id == null) {
// // // // //       MessageServiceProvider.snackBar(
// // // // //         toastType: ToastType.error,
// // // // //         message: 'مجموعة الصنف غير صحيحة',
// // // // //       );
// // // // //       return;
// // // // //     }

// // // // //     Uint8List? imageBytes;
// // // // //     if (_selectedImage != null) {
// // // // //       imageBytes = await _selectedImage!.readAsBytes();
// // // // //     }

// // // // //     final itemEntity = ItemEntity(
// // // // //       id: widget.isEditing ? widget.item!.id : null,
// // // // //       name: _name.trim(),
// // // // //       enName: _enName.trim().isEmpty ? null : _enName.trim(),
// // // // //       itemCode: int.tryParse(_itemCode) ?? 0,
// // // // //       itemGroupId: group.id!,
// // // // //       type: _selectedType ?? 0,
// // // // //       itemImage: imageBytes ?? widget.item?.itemImage,
// // // // //       hasTax: _hasTax,
// // // // //       taxRate: _hasTax ? double.tryParse(_taxRate) : 0.0,
// // // // //       isStopped: _isStopped,
// // // // //       stopDate: _isStopped ? DateTime.now().toString() : null,
// // // // //       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
// // // // //       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
// // // // //       createdAt:
// // // // //           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
// // // // //       createdBy: 1,
// // // // //       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
// // // // //     );



// // // // //     final success = await _itemsController.addOrUpdateItem(
// // // // //       isEditing: widget.isEditing,
// // // // //       itemWithUnits: ItemWithUnits(item: itemEntity, units: []),
// // // // //     );

// // // // //     if (success) {
// // // // //       Get.back();
// // // // //     }
// // // // //   }

// // // // //   Widget _buildImageSection() {
// // // // //     return GestureDetector(
// // // // //       onTap: _pickImage,
// // // // //       child: Container(
// // // // //         height: 120,
// // // // //         width: 120,
// // // // //         decoration: BoxDecoration(
// // // // //           borderRadius: BorderRadius.circular(12),
// // // // //           border: Border.all(
// // // // //             color: context.outlineColor.withOpacity(0.4),
// // // // //             width: 1.5,
// // // // //           ),
// // // // //           color: context.primaryContainer.withOpacity(0.3),
// // // // //           image:
// // // // //               _selectedImage != null
// // // // //                   ? DecorationImage(
// // // // //                     image: FileImage(_selectedImage!),
// // // // //                     fit: BoxFit.cover,
// // // // //                   )
// // // // //                   : widget.item?.itemImage != null
// // // // //                   ? DecorationImage(
// // // // //                     image: MemoryImage(widget.item!.itemImage!),
// // // // //                     fit: BoxFit.cover,
// // // // //                   )
// // // // //                   : null,
// // // // //         ),
// // // // //         child:
// // // // //             _selectedImage == null && widget.item?.itemImage == null
// // // // //                 ? Column(
// // // // //                   mainAxisAlignment: MainAxisAlignment.center,
// // // // //                   children: [
// // // // //                     Icon(
// // // // //                       Icons.add_photo_alternate_outlined,
// // // // //                       color: context.primaryColor,
// // // // //                       size: 32,
// // // // //                     ),
// // // // //                     const SizedBox(height: 8),
// // // // //                     Text(
// // // // //                       "إضافة صورة",
// // // // //                       style: context.bodySmall?.copyWith(
// // // // //                         color: context.textSecondary,
// // // // //                       ),
// // // // //                     ),
// // // // //                   ],
// // // // //                 )
// // // // //                 : Stack(
// // // // //                   children: [
// // // // //                     Positioned(
// // // // //                       top: 4,
// // // // //                       right: 4,
// // // // //                       child: GestureDetector(
// // // // //                         onTap: _removeImage,
// // // // //                         child: Container(
// // // // //                           decoration: BoxDecoration(
// // // // //                             color: Colors.black.withOpacity(0.6),
// // // // //                             shape: BoxShape.circle,
// // // // //                           ),
// // // // //                           padding: const EdgeInsets.all(4),
// // // // //                           child: Icon(
// // // // //                             Icons.close,
// // // // //                             color: Colors.white,
// // // // //                             size: 16,
// // // // //                           ),
// // // // //                         ),
// // // // //                       ),
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     final groupNames = _getGroupNames();

// // // // //     return Column(
// // // // //       mainAxisSize: MainAxisSize.min,
// // // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // // //       children: [
// // // // //         // الاسم العربي والكود
// // // // //         Row(
// // // // //           children: [
// // // // //             Expanded(
// // // // //               flex: 2,
// // // // //               child: // التصنيف
// // // // //                   CustomDropdown<String>(
// // // // //                 items: groupNames,
// // // // //                 value: _selectedGroupName,
// // // // //                 onChanged: (value) {
// // // // //                   setState(() {
// // // // //                     _selectedGroupName = value!;
// // // // //                   });
// // // // //                 },
// // // // //                 itemBuilder: (item) => item,
// // // // //                 title: 'التصنيف *',
// // // // //                 hint: groupNames.isEmpty ? 'لا توجد تصنيفات' : 'اختر التصنيف',
// // // // //                 enabled: groupNames.isNotEmpty,
// // // // //               ),
// // // // //             ),
// // // // //             const SizedBox(width: 12),
// // // // //             Expanded(
// // // // //               child: DSInputField(
// // // // //                 title: 'كود الصنف *',
// // // // //                 hint: 'الكود',
// // // // //                 initialValue: _itemCode,
// // // // //                 onChanged: (value) => setState(() => _itemCode = value),
// // // // //                 type: DSInputType.number,
// // // // //               ),
// // // // //             ),
// // // // //           ],
// // // // //         ),
// // // // //         DSInputField(
// // // // //           title: 'اسم الصنف *',
// // // // //           hint: 'أدخل اسم الصنف',
// // // // //           initialValue: _name,
// // // // //           onChanged: (value) => setState(() => _name = value),
// // // // //         ),
// // // // //         // الاسم الإنجليزي
// // // // //         DSInputField(
// // // // //           title: 'اسم الصنف (إنجليزي)',
// // // // //           hint: 'أدخل الاسم بالإنجليزية',
// // // // //           initialValue: _enName,
// // // // //           onChanged: (value) => setState(() => _enName = value),
// // // // //         ),

// // // // //         SizedBox(height: 8),
// // // // //         // صف الصورة والتصنيف والنوع
// // // // //         Row(
// // // // //           crossAxisAlignment: CrossAxisAlignment.center,
// // // // //           children: [
// // // // //             // الصورة
// // // // //             _buildImageSection(),
// // // // //             const SizedBox(width: 14),

// // // // //             // العمود للتصنيف والنوع
// // // // //             Expanded(
// // // // //               child: Column(
// // // // //                 children: [
// // // // //                   // النوع
// // // // //                   CustomDropdown<int?>(
// // // // //                     marginTop: 0,
// // // // //                     items:
// // // // //                         _typeOptions
// // // // //                             .map((option) => option['value'] as int?)
// // // // //                             .toList(),
// // // // //                     value: _selectedType,
// // // // //                     onChanged: (value) {
// // // // //                       setState(() {
// // // // //                         _selectedType = value;
// // // // //                       });
// // // // //                     },
// // // // //                     itemBuilder: (item) {
// // // // //                       final option = _typeOptions.firstWhere(
// // // // //                         (opt) => opt['value'] == item,
// // // // //                         orElse: () => {'value': 0, 'label': 'عادي'},
// // // // //                       );
// // // // //                       return option['label'] as String;
// // // // //                     },
// // // // //                     title: 'نوع الصنف',
// // // // //                     hint: 'اختر نوع الصنف',
// // // // //                   ),

// // // // //                   // الباركود
// // // // //                   DSInputField(
// // // // //                     title: 'الباركود',
// // // // //                     hint: 'أدخل الباركود',
// // // // //                     initialValue: _barcode,
// // // // //                     onChanged: (value) => setState(() => _barcode = value),
// // // // //                   ),
// // // // //                 ],
// // // // //               ),
// // // // //             ),
// // // // //           ],
// // // // //         ),

// // // // //         // صف خاضع للضريبة وإيقاف الصنف
// // // // //         Row(
// // // // //           crossAxisAlignment: CrossAxisAlignment.center,
// // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // //           children: [
// // // // //             // خاضع للضريبة
// // // // //             Expanded(
// // // // //               child: LabeledCheckbox(
// // // // //                 value: _hasTax,
// // // // //                 hasBorder: false,
// // // // //                 label: 'خاضع للضريبة',
// // // // //                 onChanged: (val) => setState(() => _hasTax = val ?? false),
// // // // //               ),
// // // // //             ),

// // // // //             // نسبة الضريبة إذا كانت مفعلة
// // // // //             const SizedBox(width: 16),
// // // // //             Expanded(
// // // // //               child: DSInputField(
// // // // //                 // title: 'نسبة الضريبة %',
// // // // //                 hint: '0.0',
// // // // //                 enabled: _hasTax,
// // // // //                 initialValue: _taxRate,
// // // // //                 onChanged: (value) => setState(() => _taxRate = value),
// // // // //                 type: DSInputType.number,
// // // // //               ),
// // // // //             ),
// // // // //           ],
// // // // //         ),

// // // // //         // الوصف
// // // // //         DSInputField(
// // // // //           title: 'وصف الصنف',
// // // // //           hint: 'اكتب وصفاً للصنف...',
// // // // //           initialValue: _description,
// // // // //           onChanged: (value) => setState(() => _description = value),
// // // // //           maxLines: 3,
// // // // //         ),
// // // // //         // const SizedBox(height: 8),
// // // // //         // إيقاف الصنف
// // // // //         LabeledCheckbox(
// // // // //           marginTop: 8,
// // // // //           value: _isStopped,
// // // // //           label: 'إيقاف الصنف',
// // // // //           onChanged: (val) => setState(() => _isStopped = val ?? false),
// // // // //         ),
// // // // //         const SizedBox(height: 16),

// // // // //         // أزرار الحفظ والإلغاء
// // // // //         Row(
// // // // //           children: [
// // // // //             Expanded(
// // // // //               child: DSButton(
// // // // //                 onPressed: groupNames.isNotEmpty ? _saveItem : () {},
// // // // //                 label: widget.isEditing ? "تحديث" : "حفظ",
// // // // //               ),
// // // // //             ),
// // // // //             const SizedBox(width: 12),
// // // // //             Expanded(
// // // // //               child: DSButton(
// // // // //                 variant: DSButtonVariant.secondary,
// // // // //                 onPressed: () => Get.back(),
// // // // //                 label: "إلغاء",
// // // // //               ),
// // // // //             ),
// // // // //           ],
// // // // //         ),
// // // // //       ],
// // // // //     );
// // // // //   }
// // // // // }

// // // // // // import 'dart:io';
// // // // // // import 'dart:typed_data';
// // // // // // import 'package:flutter/material.dart';
// // // // // // import 'package:get/get.dart';
// // // // // // import 'package:image_picker/image_picker.dart';
// // // // // // import 'package:tailoring/src/core/constants/constants.dart';
// // // // // // import 'package:tailoring/src/core/enums/button_variant.dart';
// // // // // // import 'package:tailoring/src/core/enums/input_type.dart';
// // // // // // import 'package:tailoring/src/core/enums/status.dart';
// // // // // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // // // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // // // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // // // // import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// // // // // // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // // // // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // // // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // // // // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// // // // // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
// // // // // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

// // // // // // class AddItemWidget extends StatelessWidget {
// // // // // //   final ItemEntity? item;
// // // // // //   final bool isEditing;

// // // // // //   const AddItemWidget({super.key, this.item, this.isEditing = false});

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Container(
// // // // // //       constraints: BoxConstraints(
// // // // // //         maxHeight: MediaQuery.of(context).size.height * 0.9,
// // // // // //       ),
// // // // // //       decoration: BoxDecoration(
// // // // // //         borderRadius: const BorderRadius.only(
// // // // // //           topLeft: Radius.circular(12),
// // // // // //           topRight: Radius.circular(12),
// // // // // //         ),
// // // // // //         color: context.background,
// // // // // //       ),
// // // // // //       child: Column(
// // // // // //         mainAxisSize: MainAxisSize.min,
// // // // // //         children: [_buildHeader(context), _buildContent()],
// // // // // //       ),
// // // // // //     );
// // // // // //   }

// // // // // //   Widget _buildHeader(BuildContext context) {
// // // // // //     return Column(
// // // // // //       children: [
// // // // // //         const SizedBox(height: 12),
// // // // // //         Container(
// // // // // //           width: 40,
// // // // // //           height: 4,
// // // // // //           decoration: BoxDecoration(
// // // // // //             color: context.outlineColor.withOpacity(0.4),
// // // // // //             borderRadius: BorderRadius.circular(2),
// // // // // //           ),
// // // // // //         ),
// // // // // //         const SizedBox(height: 16),
// // // // // //         Padding(
// // // // // //           padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // // //           child: Row(
// // // // // //             children: [
// // // // // //               Text(
// // // // // //                 isEditing ? "تعديل الصنف" : "إضافة صنف جديد",
// // // // // //                 style: context.titleMedium?.copyWith(
// // // // // //                   fontWeight: FontWeight.bold,
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ],
// // // // // //           ),
// // // // // //         ),
// // // // // //         const SizedBox(height: 8),
// // // // // //       ],
// // // // // //     );
// // // // // //   }

// // // // // //   Widget _buildContent() {
// // // // // //     return Flexible(
// // // // // //       child: SingleChildScrollView(
// // // // // //         physics: const ClampingScrollPhysics(),
// // // // // //         padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // // //         child: Padding(
// // // // // //           padding: const EdgeInsets.only(bottom: 16),
// // // // // //           child: _BuildItemForm(isEditing: isEditing, item: item),
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }

// // // // // // class _BuildItemForm extends StatefulWidget {
// // // // // //   final bool isEditing;
// // // // // //   final ItemEntity? item;

// // // // // //   const _BuildItemForm({required this.isEditing, this.item});

// // // // // //   @override
// // // // // //   State<_BuildItemForm> createState() => _BuildItemFormState();
// // // // // // }

// // // // // // class _BuildItemFormState extends State<_BuildItemForm> {
// // // // // //   final ItemController _itemsController = Get.find<ItemController>();
// // // // // //   final ItemGroupController _itemGroupsController =
// // // // // //       Get.find<ItemGroupController>();
// // // // // //   final ImagePicker _picker = ImagePicker();

// // // // // //   File? _selectedImage;
// // // // // //   String _name = '';
// // // // // //   String _enName = '';
// // // // // //   String _itemCode = '';
// // // // // //   String _description = '';
// // // // // //   String _barcode = '';
// // // // // //   String _company = '';
// // // // // //   String _taxRate = '';
// // // // // //   String _itemLimit = '';
// // // // // //   String _notifyBefore = '';

// // // // // //   int? _selectedGroupId;
// // // // // //   String _selectedGroupName = '';
// // // // // //   int? _selectedType;

// // // // // //   bool _isActive = true;
// // // // // //   bool _hasTax = false;
// // // // // //   bool _isExpire = false;
// // // // // //   bool _isStopped = false;
// // // // // //   bool _hasAlternated = false;

// // // // // //   @override
// // // // // //   void initState() {
// // // // // //     super.initState();
// // // // // //     _initializeForm();
// // // // // //   }

// // // // // //   void _initializeForm() {
// // // // // //     if (widget.item != null) {
// // // // // //       _name = widget.item!.name;
// // // // // //       _enName = widget.item!.enName ?? '';
// // // // // //       _itemCode = widget.item!.itemCode.toString();
// // // // // //       _description = widget.item!.itemDescription ?? '';
// // // // // //       _barcode = widget.item!.itemBarcode ?? '';
// // // // // //       _company = widget.item!.itemCompany ?? '';
// // // // // //       _taxRate = widget.item!.taxRate?.toString() ?? '';
// // // // // //       _itemLimit = widget.item!.itemLimit?.toString() ?? '';
// // // // // //       _notifyBefore = widget.item!.notifyBefore?.toString() ?? '';

// // // // // //       _selectedGroupId = widget.item!.itemGroupId;
// // // // // //       _selectedType = widget.item!.type;

// // // // // //       _isActive = !(widget.item!.isDeleted ?? false);
// // // // // //       _hasTax = widget.item!.hasTax ?? false;
// // // // // //       _isExpire = widget.item!.isExpire ?? false;
// // // // // //       _isStopped = widget.item!.isStopped ?? false;
// // // // // //       _hasAlternated = widget.item!.hasAlternated ?? false;

// // // // // //       // الحصول على اسم المجموعة
// // // // // //       if (_selectedGroupId != null) {
// // // // // //         final group = _itemGroupsController.findById(_selectedGroupId!);
// // // // // //         _selectedGroupName = group?.name ?? '';
// // // // // //       }
// // // // // //     }
// // // // // //   }

// // // // // //   List<String> _getGroupNames() {
// // // // // //     return _itemGroupsController.itemGroups
// // // // // //         .where((group) => group.status == true)
// // // // // //         .map((group) => group.name)
// // // // // //         .toList();
// // // // // //   }

// // // // // //   List<Map<String, dynamic>> _getTypeOptions() {
// // // // // //     return [
// // // // // //       {'value': 0, 'label': 'عادي'},
// // // // // //       {'value': 1, 'label': 'إلكتروني'},
// // // // // //       {'value': 2, 'label': 'خدمي'},
// // // // // //     ];
// // // // // //   }

// // // // // //   Future<void> _pickImage() async {
// // // // // //     final picked = await _picker.pickImage(
// // // // // //       source: ImageSource.gallery,
// // // // // //       imageQuality: 75,
// // // // // //     );
// // // // // //     if (picked != null) {
// // // // // //       setState(() {
// // // // // //         _selectedImage = File(picked.path);
// // // // // //       });
// // // // // //     }
// // // // // //   }

// // // // // //   void _removeImage() {
// // // // // //     setState(() => _selectedImage = null);
// // // // // //   }

// // // // // //   bool _validateForm() {
// // // // // //     if (_name.trim().isEmpty) {
// // // // // //       MessageServiceProvider.snackBar(
// // // // // //         toastType: ToastType.error,
// // // // // //         message: 'يرجى إدخال اسم الصنف',
// // // // // //       );
// // // // // //       return false;
// // // // // //     }

// // // // // //     if (_itemCode.trim().isEmpty) {
// // // // // //       MessageServiceProvider.snackBar(
// // // // // //         toastType: ToastType.error,
// // // // // //         message: 'يرجى إدخال كود الصنف',
// // // // // //       );
// // // // // //       return false;
// // // // // //     }

// // // // // //     if (_selectedGroupName.isEmpty) {
// // // // // //       MessageServiceProvider.snackBar(
// // // // // //         toastType: ToastType.error,
// // // // // //         message: 'يرجى اختيار مجموعة الصنف',
// // // // // //       );
// // // // // //       return false;
// // // // // //     }

// // // // // //     return true;
// // // // // //   }

// // // // // //   Future<void> _saveItem() async {
// // // // // //     if (!_validateForm()) return;

// // // // // //     final group = _itemGroupsController.findByName(_selectedGroupName);
// // // // // //     if (group == null) {
// // // // // //       MessageServiceProvider.snackBar(
// // // // // //         toastType: ToastType.error,
// // // // // //         message: 'مجموعة الصنف غير صحيحة',
// // // // // //       );
// // // // // //       return;
// // // // // //     }

// // // // // //     // تحويل الصورة إلى Uint8List إذا كانت موجودة
// // // // // //     Uint8List? imageBytes;
// // // // // //     if (_selectedImage != null) {
// // // // // //       imageBytes = await _selectedImage!.readAsBytes();
// // // // // //     }

// // // // // //     final itemEntity = ItemEntity(
// // // // // //       id: widget.isEditing ? widget.item!.id : null,
// // // // // //       name: _name.trim(),
// // // // // //       enName: _enName.trim().isEmpty ? null : _enName.trim(),
// // // // // //       itemCode: int.tryParse(_itemCode) ?? 0,
// // // // // //       itemGroupId: group.id!,
// // // // // //       type: _selectedType ?? 0,
// // // // // //       itemLimit: _itemLimit.trim().isEmpty ? null : int.tryParse(_itemLimit),
// // // // // //       itemImage: imageBytes ?? widget.item?.itemImage,
// // // // // //       isExpire: _isExpire,
// // // // // //       notifyBefore:
// // // // // //           _notifyBefore.trim().isEmpty ? null : int.tryParse(_notifyBefore),
// // // // // //       hasTax: _hasTax,
// // // // // //       taxRate: _taxRate.trim().isEmpty ? null : double.tryParse(_taxRate),
// // // // // //       isStopped: _isStopped,
// // // // // //       stopDate: _isStopped ? DateTime.now().toString() : null,
// // // // // //       itemDescription: _description.trim().isEmpty ? null : _description.trim(),
// // // // // //       itemCompany: _company.trim().isEmpty ? null : _company.trim(),
// // // // // //       hasAlternated: _hasAlternated,
// // // // // //       itemBarcode: _barcode.trim().isEmpty ? null : _barcode.trim(),
// // // // // //       createdAt:
// // // // // //           widget.isEditing ? widget.item!.createdAt : DateTime.now().toString(),
// // // // // //       createdBy:
// // // // // //           widget.isEditing
// // // // // //               ? widget.item!.createdBy
// // // // // //               : 1, // يجب استبدالها بـ ID المستخدم الحالي
// // // // // //       updatedAt: widget.isEditing ? DateTime.now().toString() : "",
// // // // // //       updatedBy:
// // // // // //           widget.isEditing ? 1 : null, // يجب استبدالها بـ ID المستخدم الحالي
// // // // // //       deletedAt: null,
// // // // // //       isDeleted: !_isActive,
// // // // // //     );

// // // // // //     final success = await _itemsController.addOrUpdateItem(
// // // // // //       isEditing: widget.isEditing,
// // // // // //       item: itemEntity,
// // // // // //     );

// // // // // //     if (success) {
// // // // // //       Get.back();
// // // // // //     }
// // // // // //   }

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     final groupNames = _getGroupNames();
// // // // // //     final typeOptions = _getTypeOptions();

// // // // // //     return Column(
// // // // // //       mainAxisSize: MainAxisSize.min,
// // // // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //       children: [
// // // // // //         // قسم الصورة
// // // // // //         GestureDetector(
// // // // // //           onTap: _pickImage,
// // // // // //           child: Container(
// // // // // //             height: 160,
// // // // // //             width: double.infinity,
// // // // // //             decoration: BoxDecoration(
// // // // // //               borderRadius: BorderRadius.circular(8),
// // // // // //               border: Border.all(color: context.outlineColor),
// // // // // //               image:
// // // // // //                   _selectedImage != null
// // // // // //                       ? DecorationImage(
// // // // // //                         image: FileImage(_selectedImage!),
// // // // // //                         fit: BoxFit.cover,
// // // // // //                       )
// // // // // //                       : widget.item?.itemImage != null
// // // // // //                       ? DecorationImage(
// // // // // //                         image: MemoryImage(widget.item!.itemImage!),
// // // // // //                         fit: BoxFit.cover,
// // // // // //                       )
// // // // // //                       : null,
// // // // // //             ),
// // // // // //             child:
// // // // // //                 _selectedImage == null && widget.item?.itemImage == null
// // // // // //                     ? Column(
// // // // // //                       mainAxisAlignment: MainAxisAlignment.center,
// // // // // //                       children: [
// // // // // //                         Container(
// // // // // //                           padding: const EdgeInsets.all(10),
// // // // // //                           decoration: BoxDecoration(
// // // // // //                             color: context.primaryColor.withOpacity(0.1),
// // // // // //                             shape: BoxShape.circle,
// // // // // //                           ),
// // // // // //                           child: Icon(
// // // // // //                             Icons.add_a_photo_outlined,
// // // // // //                             color: context.primaryColor,
// // // // // //                             size: 28,
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                         const SizedBox(height: 10),
// // // // // //                         Text(
// // // // // //                           "انقر لاختيار صورة الصنف",
// // // // // //                           style: context.bodyMedium?.copyWith(
// // // // // //                             color: context.textSecondary,
// // // // // //                             fontWeight: FontWeight.w500,
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                         const SizedBox(height: 4),
// // // // // //                         Text(
// // // // // //                           "يفضل مقاس 800×600 بكسل",
// // // // // //                           style: context.bodySmall?.copyWith(
// // // // // //                             color: context.textDisabledColor,
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ],
// // // // // //                     )
// // // // // //                     : Stack(
// // // // // //                       children: [
// // // // // //                         Positioned(
// // // // // //                           top: 8,
// // // // // //                           left: 8,
// // // // // //                           child: GestureDetector(
// // // // // //                             onTap: _removeImage,
// // // // // //                             child: Container(
// // // // // //                               decoration: BoxDecoration(
// // // // // //                                 color: Colors.black.withOpacity(0.6),
// // // // // //                                 shape: BoxShape.circle,
// // // // // //                               ),
// // // // // //                               padding: const EdgeInsets.all(4),
// // // // // //                               child: const Icon(
// // // // // //                                 Icons.close,
// // // // // //                                 color: Colors.white,
// // // // // //                                 size: 16,
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ],
// // // // // //                     ),
// // // // // //           ),
// // // // // //         ),
// // // // // //         const SizedBox(height: 16),

// // // // // //         // مجموعة الصنف
// // // // // //         CustomDropdown<String>(
// // // // // //           items: groupNames,
// // // // // //           value: _selectedGroupName,
// // // // // //           onChanged: (value) {
// // // // // //             setState(() {
// // // // // //               _selectedGroupName = value!;
// // // // // //             });
// // // // // //           },
// // // // // //           itemBuilder: (item) => item,
// // // // // //           title: 'مجموعة الصنف',
// // // // // //           hint: groupNames.isEmpty ? 'لا توجد مجموعات' : 'اختر مجموعة الصنف',
// // // // // //           enabled: groupNames.isNotEmpty,
// // // // // //         ),

// // // // // //         // اسم الصنف (عربي)
// // // // // //         DSInputField(
// // // // // //           title: 'اسم الصنف (عربي)',
// // // // // //           hint: 'أدخل اسم الصنف بالعربية',
// // // // // //           initialValue: _name,
// // // // // //           onChanged: (value) => setState(() => _name = value),
// // // // // //         ),

// // // // // //         // اسم الصنف (إنجليزي)
// // // // // //         DSInputField(
// // // // // //           title: 'اسم الصنف (إنجليزي)',
// // // // // //           hint: 'أدخل اسم الصنف بالإنجليزية',
// // // // // //           initialValue: _enName,
// // // // // //           onChanged: (value) => setState(() => _enName = value),
// // // // // //         ),

// // // // // //         // كود الصنف
// // // // // //         DSInputField(
// // // // // //           title: 'كود الصنف',
// // // // // //           hint: 'أدخل كود الصنف',
// // // // // //           initialValue: _itemCode,
// // // // // //           onChanged: (value) => setState(() => _itemCode = value),
// // // // // //           type: DSInputType.number,
// // // // // //         ),

// // // // // //         // الباركود
// // // // // //         DSInputField(
// // // // // //           title: 'الباركود',
// // // // // //           hint: 'أدخل الباركود',
// // // // // //           initialValue: _barcode,
// // // // // //           onChanged: (value) => setState(() => _barcode = value),
// // // // // //         ),

// // // // // //         // نوع الصنف
// // // // // //         CustomDropdown<int?>(
// // // // // //           items: typeOptions.map((option) => option['value'] as int?).toList(),
// // // // // //           value: _selectedType,
// // // // // //           onChanged: (value) {
// // // // // //             setState(() {
// // // // // //               _selectedType = value;
// // // // // //             });
// // // // // //           },
// // // // // //           itemBuilder: (item) {
// // // // // //             final option = typeOptions.firstWhere(
// // // // // //               (opt) => opt['value'] == item,
// // // // // //               orElse: () => {'value': 0, 'label': 'عادي'},
// // // // // //             );
// // // // // //             return option['label'] as String;
// // // // // //           },
// // // // // //           title: 'نوع الصنف',
// // // // // //           hint: 'اختر نوع الصنف',
// // // // // //         ),

// // // // // //         // الشركة المصنعة
// // // // // //         DSInputField(
// // // // // //           title: 'الشركة المصنعة',
// // // // // //           hint: 'أدخل اسم الشركة المصنعة',
// // // // // //           initialValue: _company,
// // // // // //           onChanged: (value) => setState(() => _company = value),
// // // // // //         ),

// // // // // //         // الحد الأدنى
// // // // // //         DSInputField(
// // // // // //           title: 'الحد الأدنى للمخزون',
// // // // // //           hint: 'أدخل الحد الأدنى',
// // // // // //           initialValue: _itemLimit,
// // // // // //           onChanged: (value) => setState(() => _itemLimit = value),
// // // // // //           type: DSInputType.number,
// // // // // //         ),

// // // // // //         // وصف الصنف
// // // // // //         DSInputField(
// // // // // //           title: 'وصف الصنف',
// // // // // //           hint: 'اكتب وصفاً للصنف',
// // // // // //           initialValue: _description,
// // // // // //           onChanged: (value) => setState(() => _description = value),
// // // // // //           maxLines: 3,
// // // // // //         ),

// // // // // //         // خيارات متقدمة
// // // // // //         const SizedBox(height: 16),
// // // // // //         Text(
// // // // // //           'خيارات متقدمة',
// // // // // //           style: context.titleSmall?.copyWith(
// // // // // //             fontWeight: FontWeight.bold,
// // // // // //             color: context.primaryColor,
// // // // // //           ),
// // // // // //         ),
// // // // // //         const SizedBox(height: 8),

// // // // // //         // الضريبة
// // // // // //         LabeledCheckbox(
// // // // // //           value: _hasTax,
// // // // // //           label: 'يخضع للضريبة',
// // // // // //           onChanged: (val) => setState(() => _hasTax = val ?? false),
// // // // // //         ),

// // // // // //         if (_hasTax) ...[
// // // // // //           const SizedBox(height: 8),
// // // // // //           DSInputField(
// // // // // //             title: 'نسبة الضريبة %',
// // // // // //             hint: 'أدخل نسبة الضريبة',
// // // // // //             initialValue: _taxRate,
// // // // // //             onChanged: (value) => setState(() => _taxRate = value),
// // // // // //             type: DSInputType.number,
// // // // // //           ),
// // // // // //         ],

// // // // // //         // تاريخ الصلاحية
// // // // // //         LabeledCheckbox(
// // // // // //           value: _isExpire,
// // // // // //           label: 'له تاريخ صلاحية',
// // // // // //           onChanged: (val) => setState(() => _isExpire = val ?? false),
// // // // // //         ),

// // // // // //         if (_isExpire) ...[
// // // // // //           const SizedBox(height: 8),
// // // // // //           DSInputField(
// // // // // //             title: 'الإشعار قبل الانتهاء (أيام)',
// // // // // //             hint: 'عدد أيام الإشعار',
// // // // // //             initialValue: _notifyBefore,
// // // // // //             onChanged: (value) => setState(() => _notifyBefore = value),
// // // // // //             type: DSInputType.number,
// // // // // //           ),
// // // // // //         ],

// // // // // //         // بدائل
// // // // // //         LabeledCheckbox(
// // // // // //           value: _hasAlternated,
// // // // // //           label: 'له بدائل',
// // // // // //           onChanged: (val) => setState(() => _hasAlternated = val ?? false),
// // // // // //         ),

// // // // // //         // إيقاف الصنف
// // // // // //         LabeledCheckbox(
// // // // // //           value: _isStopped,
// // // // // //           label: 'إيقاف الصنف',
// // // // // //           onChanged: (val) => setState(() => _isStopped = val ?? false),
// // // // // //         ),

// // // // // //         // الحالة
// // // // // //         LabeledCheckbox(
// // // // // //           value: _isActive,
// // // // // //           label: 'الحالة (نشط)',
// // // // // //           onChanged: (val) => setState(() => _isActive = val ?? false),
// // // // // //         ),

// // // // // //         const SizedBox(height: 16),

// // // // // //         // أزرار الحفظ والإلغاء
// // // // // //         Row(
// // // // // //           children: [
// // // // // //             Expanded(
// // // // // //               flex: 2,
// // // // // //               child: DSButton(
// // // // // //                 onPressed: groupNames.isNotEmpty ? _saveItem : () {},
// // // // // //                 label: widget.isEditing ? "تحديث" : "حفظ الصنف",
// // // // // //               ),
// // // // // //             ),
// // // // // //             const SizedBox(width: 8),
// // // // // //             Expanded(
// // // // // //               child: DSButton(
// // // // // //                 variant: DSButtonVariant.secondary,
// // // // // //                 onPressed: () => Get.back(),
// // // // // //                 label: "إلغاء",
// // // // // //               ),
// // // // // //             ),
// // // // // //           ],
// // // // // //         ),
// // // // // //         const SizedBox(height: 8),
// // // // // //       ],
// // // // // //     );
// // // // // //   }
// // // // // // }
