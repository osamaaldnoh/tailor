import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/constants.dart';
import 'package:tailoring/src/core/enums/button_variant.dart';
import 'package:tailoring/src/core/enums/input_type.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';

class AddItemUnitsWidget extends StatefulWidget {
  final ItemEntity item;
  final List<ItemUnitEntity>? existingUnits;

  const AddItemUnitsWidget({super.key, required this.item, this.existingUnits});

  @override
  State<AddItemUnitsWidget> createState() => _AddItemUnitsWidgetState();
}

class _AddItemUnitsWidgetState extends State<AddItemUnitsWidget> {
  final UnitGuidesController _unitGuidesController =
      Get.find<UnitGuidesController>();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _barcodeFocusNode = FocusNode();

  // متغيرات لحفظ بيانات الوحدة الحالية
  int? _selectedUnitId;
  int _unitFactor = 1;
  double _retailPrice = 0;
  double _wholeordersPrice = 0;
  double _initialCost = 0;
  double _specialPrice = 0;
  double _itemDiscount = 0;
  String _unitBarcode = '';
  bool _unitStop = false;
  bool _stopBarcode = false;

  @override
  void initState() {
    super.initState();
    _barcodeFocusNode.addListener(_onBarcodeFocus);
    _initializeDefaultUnit();
  }

  void _initializeDefaultUnit() {
    if (_unitGuidesController.unitGuides.isNotEmpty) {
      final activeUnits =
          _unitGuidesController.unitGuides
              .where((unit) => unit.status)
              .toList();
      if (activeUnits.isNotEmpty) {
        final firstUnit = activeUnits.first;
        setState(() {
          _selectedUnitId = firstUnit.id;
          // إذا كانت الوحدة الأولى، اجعل معامل التحويل 1 وغير قابل للتعديل
          _unitFactor = 1;
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _barcodeFocusNode.dispose();
    super.dispose();
  }

  void _onBarcodeFocus() {
    if (_barcodeFocusNode.hasFocus) {
      Future.delayed(const Duration(milliseconds: 300), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  // التحقق من عدم تكرار الوحدة
  bool _isUnitAlreadyAdded(int unitId) {
    return widget.existingUnits?.any((unit) => unit.itemUnitId == unitId) ??
        false;
  }

  bool _validateInputs() {
    if (_selectedUnitId == null) {
      Get.snackbar(
        'خطأ',
        'يرجى اختيار نوع الوحدة',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    // التحقق من عدم تكرار الوحدة
    if (_isUnitAlreadyAdded(_selectedUnitId!)) {
      Get.snackbar(
        'خطأ',
        'هذه الوحدة مضافة مسبقاً',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (_retailPrice <= 0) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال سعر البيع',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    if (_wholeordersPrice <= 0) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال سعر الجملة',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  void _saveUnit() {
    if (!_validateInputs()) return;

    // إنشاء كائن الوحدة
    final newUnit = ItemUnitEntity(
      id: null,
      itemId: widget.item.id ?? 0,
      itemUnitId: _selectedUnitId!,
      unitFactor: _unitFactor,
      wholeordersprice: _wholeordersPrice.toInt(),
      retailPrice: _retailPrice.toInt(),
      spacialPrice: _specialPrice.toInt(),
      intialCost: _initialCost.toInt(),
      itemDiscount: _itemDiscount.toInt(),
      unitBarcode: _unitBarcode,
      stopBarcode: _stopBarcode,
      unitBuy: true,
      unitorders: true,
      unitStop: _unitStop,
      createdAt: DateTime.now().toIso8601String(),
      createdBy: 1,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
      isDeleted: false,
    );

    // إرجاع البيانات إلى الشاشة السابقة
    Get.back(result: newUnit);
  }

  void _resetForm() {
    setState(() {
      final activeUnits =
          _unitGuidesController.unitGuides
              .where((unit) => unit.status)
              .toList();
      _selectedUnitId = activeUnits.isNotEmpty ? activeUnits.first.id : null;
      _unitFactor = 1;
      _retailPrice = 0;
      _wholeordersPrice = 0;
      _initialCost = 0;
      _specialPrice = 0;
      _itemDiscount = 0;
      _unitBarcode = '';
      _unitStop = false;
      _stopBarcode = false;
    });
  }

  void _onUnitChanged(int? value) {
    if (value != null) {
      // التحقق إذا كانت الوحدة مضافة مسبقاً
      if (_isUnitAlreadyAdded(value)) {
        Get.snackbar(
          'خطأ',
          'هذه الوحدة مضافة مسبقاً',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      setState(() {
        _selectedUnitId = value;
        // إذا كانت الوحدة الأولى، اجعل معامل التحويل 1 وغير قابل للتعديل
        if (widget.existingUnits?.isEmpty ?? true) {
          _unitFactor = 1;
        }
      });
    }
  }

  // الحصول على الوحدات النشطة فقط
  List<UnitGuideEntity> get _activeUnitGuides {
    return _unitGuidesController.unitGuides
        .where((unit) => unit.status)
        .toList();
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: context.primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.layers_outlined,
                      color: context.primaryColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "إضافة وحدة للصنف",
                    style: context.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildContent() {
    final isLoading = _unitGuidesController.isLoading;
    final activeUnitGuides = _activeUnitGuides;

    if (isLoading) {
      return const Expanded(child: Center(child: CircularProgressIndicator()));
    }

    return Flexible(
      child: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // نوع الوحدة وعامل التحويل
            Row(
              children: [
                Expanded(
                  child: CustomDropdown<int?>(
                    items: activeUnitGuides.map((unit) => unit.id).toList(),
                    value: _selectedUnitId,
                    onChanged: _onUnitChanged,
                    itemBuilder: (item) {
                      final unit = activeUnitGuides.firstWhere(
                        (u) => u.id == item,
                        orElse:
                            () =>
                                activeUnitGuides.isNotEmpty
                                    ? activeUnitGuides.first
                                    : UnitGuideEntity.empty(),
                      );
                      return unit.unitName;
                    },
                    title: 'نوع الوحدة',
                    hint: 'اختر نوع الوحدة',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DSInputField(
                    title: 'عامل التحويل',
                    hint: '1',
                    initialValue: _unitFactor.toString(),
                    onChanged: (value) {
                      // إذا كانت الوحدة الأولى، لا تسمح بتغيير معامل التحويل
                      if (widget.existingUnits?.isEmpty ?? true) {
                        Get.snackbar(
                          'ملاحظة',
                          'معامل التحويل للوحدة الأولى يجب أن يكون 1',
                        );
                        return;
                      }
                      setState(() {
                        _unitFactor = int.tryParse(value) ?? 1;
                      });
                    },
                    type: DSInputType.number,
                    enabled:
                        widget.existingUnits?.isNotEmpty ??
                        false, // غير قابل للتعديل للوحدة الأولى
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // الأسعار
            Row(
              children: [
                Expanded(
                  child: DSInputField(
                    title: 'سعر بيع جملة',
                    hint: '0',
                    initialValue: _retailPrice.toString(),
                    onChanged: (value) {
                      setState(() {
                        _retailPrice = double.tryParse(value) ?? 0;
                      });
                    },
                    type: DSInputType.number,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DSInputField(
                    title: 'سعر بيع تجزئة',
                    hint: '0',
                    initialValue: _wholeordersPrice.toString(),
                    onChanged: (value) {
                      setState(() {
                        _wholeordersPrice = double.tryParse(value) ?? 0;
                      });
                    },
                    type: DSInputType.number,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // التكلفة والسعر الخاص
            Row(
              children: [
                Expanded(
                  child: DSInputField(
                    title: 'التكلفة الأولية',
                    hint: '0',
                    initialValue: _initialCost.toString(),
                    onChanged: (value) {
                      setState(() {
                        _initialCost = double.tryParse(value) ?? 0;
                      });
                    },
                    type: DSInputType.number,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DSInputField(
                    title: 'الخصم %',
                    hint: '0',
                    initialValue: _itemDiscount.toString(),
                    onChanged: (value) {
                      setState(() {
                        _itemDiscount = double.tryParse(value) ?? 0;
                      });
                    },
                    type: DSInputType.number,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            DSInputField(
              title: 'باركود الوحدة',
              hint: 'أدخل الباركود',
              initialValue: _unitBarcode,
              onChanged: (value) {
                setState(() {
                  _unitBarcode = value;
                });
              },
              focusNode: _barcodeFocusNode,
            ),

            const SizedBox(height: 8),

            // الخيارات
            Row(
              children: [
                Expanded(
                  child: LabeledCheckbox(
                    value: _unitStop,
                    label: 'إيقاف الوحدة',
                    onChanged: (val) {
                      setState(() {
                        _unitStop = val ?? false;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: LabeledCheckbox(
                    value: _stopBarcode,
                    label: 'إيقاف الباركود',
                    onChanged: (val) {
                      setState(() {
                        _stopBarcode = val ?? false;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // أزرار الحفظ والإلغاء
            Row(
              children: [
                Expanded(
                  child: DSButton(
                    variant: DSButtonVariant.secondary,
                    onPressed: () => Get.back(),
                    label: "إلغاء",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DSButton(onPressed: _saveUnit, label: "حفظ الوحدة"),
                ),
              ],
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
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
// import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';

// class AddItemUnitsWidget extends StatefulWidget {
//   final ItemEntity item;

//   const AddItemUnitsWidget({super.key, required this.item});

//   @override
//   State<AddItemUnitsWidget> createState() => _AddItemUnitsWidgetState();
// }

// class _AddItemUnitsWidgetState extends State<AddItemUnitsWidget> {
//   final UnitGuidesController _unitGuidesController =
//       Get.find<UnitGuidesController>();
//   final ScrollController _scrollController = ScrollController();
//   final FocusNode _barcodeFocusNode = FocusNode();

//   // متغيرات لحفظ بيانات الوحدة الحالية
//   int? _selectedUnitId;
//   int _unitFactor = 1;
//   double _retailPrice = 0;
//   double _wholeordersPrice = 0;
//   double _initialCost = 0;
//   double _specialPrice = 0;
//   double _itemDiscount = 0;
//   String _unitBarcode = '';
//   bool _unitStop = false;
//   bool _stopBarcode = false;

//   @override
//   void initState() {
//     super.initState();
//     _barcodeFocusNode.addListener(_onBarcodeFocus);
//     _initializeDefaultUnit();
//   }

//   void _initializeDefaultUnit() {
//     if (_unitGuidesController.unitGuides.isNotEmpty) {
//       final activeUnits =
//           _unitGuidesController.unitGuides
//               .where((unit) => unit.status)
//               .toList();
//       if (activeUnits.isNotEmpty) {
//         final firstUnit = activeUnits.first;
//         setState(() {
//           _selectedUnitId = firstUnit.id;
//         });
//       }
//     }
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     _barcodeFocusNode.dispose();
//     super.dispose();
//   }

//   void _onBarcodeFocus() {
//     if (_barcodeFocusNode.hasFocus) {
//       Future.delayed(const Duration(milliseconds: 300), () {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       });
//     }
//   }

//   bool _validateInputs() {
//     if (_selectedUnitId == null) {
//       Get.snackbar(
//         'خطأ',
//         'يرجى اختيار نوع الوحدة',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return false;
//     }
//     if (_retailPrice <= 0) {
//       Get.snackbar(
//         'خطأ',
//         'يرجى إدخال سعر البيع',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return false;
//     }
//     if (_wholeordersPrice <= 0) {
//       Get.snackbar(
//         'خطأ',
//         'يرجى إدخال سعر الجملة',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return false;
//     }
//     return true;
//   }

//   void _saveUnit() {
//     if (!_validateInputs()) return;

//     // إنشاء كائن الوحدة
//     final newUnit = ItemUnitEntity(
//       id: null,
//       itemId: widget.item.id ?? 0,
//       itemUnitId: _selectedUnitId!,
//       unitFactor: _unitFactor,
//       wholeordersprice: _wholeordersPrice.toInt(),
//       retailPrice: _retailPrice.toInt(),
//       spacialPrice: _specialPrice.toInt(),
//       intialCost: _initialCost.toInt(),
//       itemDiscount: _itemDiscount.toInt(),
//       unitBarcode: _unitBarcode,
//       stopBarcode: _stopBarcode,
//       unitBuy: true,
//       unitorders: true,
//       unitStop: _unitStop,
//       createdAt: DateTime.now().toIso8601String(),
//       createdBy: 1,
//       updatedAt: null,
//       updatedBy: null,
//       deletedAt: null,
//       isDeleted: false,
//     );

//     // إرجاع البيانات إلى الشاشة السابقة
//     Get.back(result: newUnit);
//   }

//   void _resetForm() {
//     setState(() {
//       final activeUnits =
//           _unitGuidesController.unitGuides
//               .where((unit) => unit.status)
//               .toList();
//       _selectedUnitId = activeUnits.isNotEmpty ? activeUnits.first.id : null;
//       _unitFactor = 1;
//       _retailPrice = 0;
//       _wholeordersPrice = 0;
//       _initialCost = 0;
//       _specialPrice = 0;
//       _itemDiscount = 0;
//       _unitBarcode = '';
//       _unitStop = false;
//       _stopBarcode = false;
//     });
//   }

//   void _onUnitChanged(int? value) {
//     if (value != null) {
//       setState(() {
//         _selectedUnitId = value;
//       });
//     }
//   }

//   // الحصول على الوحدات النشطة فقط
//   List<UnitGuideEntity> get _activeUnitGuides {
//     return _unitGuidesController.unitGuides
//         .where((unit) => unit.status)
//         .toList();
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
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [_buildHeader(context), _buildContent()],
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
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(6),
//                     decoration: BoxDecoration(
//                       color: context.primaryColor.withOpacity(0.1),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       Icons.layers_outlined,
//                       color: context.primaryColor,
//                       size: 20,
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     "إضافة وحدة للصنف",
//                     style: context.titleMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 16),
//       ],
//     );
//   }

//   Widget _buildContent() {
//     final isLoading = _unitGuidesController.isLoading;
//     final activeUnitGuides = _activeUnitGuides;

//     if (isLoading) {
//       return const Expanded(child: Center(child: CircularProgressIndicator()));
//     }

//     return Flexible(
//       child: SingleChildScrollView(
//         controller: _scrollController,
//         physics: const BouncingScrollPhysics(),
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // نوع الوحدة وعامل التحويل
//             Row(
//               children: [
//                 Expanded(
//                   child: CustomDropdown<int?>(
//                     items: activeUnitGuides.map((unit) => unit.id).toList(),
//                     value: _selectedUnitId,
//                     onChanged: _onUnitChanged,
//                     itemBuilder: (item) {
//                       final unit = activeUnitGuides.firstWhere(
//                         (u) => u.id == item,
//                         orElse:
//                             () =>
//                                 activeUnitGuides.isNotEmpty
//                                     ? activeUnitGuides.first
//                                     : UnitGuideEntity.empty(),
//                       );
//                       return unit.unitName;
//                     },
//                     title: 'نوع الوحدة',
//                     hint: 'اختر نوع الوحدة',
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: DSInputField(
//                     title: 'عامل التحويل',
//                     hint: '1',
//                     initialValue: _unitFactor.toString(),
//                     onChanged: (value) {
//                       setState(() {
//                         _unitFactor = int.tryParse(value) ?? 1;
//                       });
//                     },
//                     type: DSInputType.number,
//                     enabled: false,
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 8),

//             // الأسعار
//             Row(
//               children: [
//                 Expanded(
//                   child: DSInputField(
//                     title: 'سعر بيع جملة',
//                     hint: '0',
//                     initialValue: _retailPrice.toString(),
//                     onChanged: (value) {
//                       setState(() {
//                         _retailPrice = double.tryParse(value) ?? 0;
//                       });
//                     },
//                     type: DSInputType.number,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: DSInputField(
//                     title: 'سعر بيع تجزئة',
//                     hint: '0',
//                     initialValue: _wholeordersPrice.toString(),
//                     onChanged: (value) {
//                       setState(() {
//                         _wholeordersPrice = double.tryParse(value) ?? 0;
//                       });
//                     },
//                     type: DSInputType.number,
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 8),

//             // التكلفة والسعر الخاص
//             Row(
//               children: [
//                 Expanded(
//                   child: DSInputField(
//                     title: 'التكلفة الأولية',
//                     hint: '0',
//                     initialValue: _initialCost.toString(),
//                     onChanged: (value) {
//                       setState(() {
//                         _initialCost = double.tryParse(value) ?? 0;
//                       });
//                     },
//                     type: DSInputType.number,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: DSInputField(
//                     title: 'الخصم %',
//                     hint: '0',
//                     initialValue: _itemDiscount.toString(),
//                     onChanged: (value) {
//                       setState(() {
//                         _itemDiscount = double.tryParse(value) ?? 0;
//                       });
//                     },
//                     type: DSInputType.number,
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 8),

//             DSInputField(
//               title: 'باركود الوحدة',
//               hint: 'أدخل الباركود',
//               initialValue: _unitBarcode,
//               onChanged: (value) {
//                 setState(() {
//                   _unitBarcode = value;
//                 });
//               },
//               focusNode: _barcodeFocusNode,
//             ),

//             const SizedBox(height: 8),

//             // الخيارات
//             Row(
//               children: [
//                 Expanded(
//                   child: LabeledCheckbox(
//                     value: _unitStop,
//                     label: 'إيقاف الوحدة',
//                     onChanged: (val) {
//                       setState(() {
//                         _unitStop = val ?? false;
//                       });
//                     },
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: LabeledCheckbox(
//                     value: _stopBarcode,
//                     label: 'إيقاف الباركود',
//                     onChanged: (val) {
//                       setState(() {
//                         _stopBarcode = val ?? false;
//                       });
//                     },
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 8),

//             // أزرار الحفظ والإلغاء
//             Row(
//               children: [
//                 Expanded(
//                   child: DSButton(
//                     variant: DSButtonVariant.secondary,
//                     onPressed: () => Get.back(),
//                     label: "إلغاء",
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: DSButton(onPressed: _saveUnit, label: "حفظ الوحدة"),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 16),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/core/constants/constants.dart';
// // import 'package:tailoring/src/core/enums/button_variant.dart';
// // import 'package:tailoring/src/core/enums/input_type.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/extensions/style_context.dart';
// // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';

// // class AddItemUnitsWidget extends StatefulWidget {
// //   final ItemEntity item;

// //   const AddItemUnitsWidget({super.key, required this.item});

// //   @override
// //   State<AddItemUnitsWidget> createState() => _AddItemUnitsWidgetState();
// // }

// // class _AddItemUnitsWidgetState extends State<AddItemUnitsWidget> {
// //   final List<Map<String, dynamic>> _unitOptions = [
// //     {'id': 1, 'name': 'قطعة', 'factor': 1},
// //     {'id': 2, 'name': 'كرتون', 'factor': 24},
// //     {'id': 3, 'name': 'علبة', 'factor': 12},
// //     {'id': 4, 'name': 'زوج', 'factor': 1},
// //     {'id': 5, 'name': 'متر', 'factor': 1},
// //   ];

// //   final ScrollController _scrollController = ScrollController();
// //   final FocusNode _barcodeFocusNode = FocusNode();

// //   // متغيرات لحفظ بيانات الوحدة الحالية
// //   int _selectedUnitId = 1;
// //   int _unitFactor = 1;
// //   double _retailPrice = 0;
// //   double _wholeordersPrice = 0;
// //   double _initialCost = 0;
// //   double _specialPrice = 0;
// //   double _itemDiscount = 0;
// //   String _unitBarcode = '';
// //   bool _unitStop = false;
// //   bool _stopBarcode = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _barcodeFocusNode.addListener(_onBarcodeFocus);
// //   }

// //   @override
// //   void dispose() {
// //     _scrollController.dispose();
// //     _barcodeFocusNode.dispose();
// //     super.dispose();
// //   }

// //   void _onBarcodeFocus() {
// //     if (_barcodeFocusNode.hasFocus) {
// //       // تأخير بسيط لضمان أن الـ UI قد تم تحديثه
// //       Future.delayed(const Duration(milliseconds: 300), () {
// //         _scrollController.animateTo(
// //           _scrollController.position.maxScrollExtent,
// //           duration: const Duration(milliseconds: 300),
// //           curve: Curves.easeOut,
// //         );
// //       });
// //     }
// //   }

// //   bool _validateInputs() {
// //     if (_retailPrice <= 0) {
// //       Get.snackbar(
// //         'خطأ',
// //         'يرجى إدخال سعر البيع',
// //         backgroundColor: Colors.red,
// //         colorText: Colors.white,
// //       );
// //       return false;
// //     }
// //     if (_wholeordersPrice <= 0) {
// //       Get.snackbar(
// //         'خطأ',
// //         'يرجى إدخال سعر الجملة',
// //         backgroundColor: Colors.red,
// //         colorText: Colors.white,
// //       );
// //       return false;
// //     }
// //     return true;
// //   }

// //   void _saveUnit() {
// //     if (!_validateInputs()) return;

// //     // إنشاء كائن الوحدة
// //     final newUnit = ItemUnitEntity(
// //       itemId: widget.item.id ?? 0,
// //       itemUnitId: _selectedUnitId,
// //       unitFactor: _unitFactor,
// //       wholeordersprice: _wholeordersPrice.toInt(),
// //       retailPrice: _retailPrice.toInt(),
// //       spacialPrice: _specialPrice.toInt(),
// //       intialCost: _initialCost.toInt(),
// //       itemDiscount: _itemDiscount.toInt(),
// //       unitBarcode: _unitBarcode,
// //       stopBarcode: _stopBarcode,
// //       unitBuy: true,
// //       unitorders: true,
// //       unitStop: _unitStop,
// //       createdAt: DateTime.now().toString(),
// //       createdBy: 1,
// //     );

// //     // إرجاع البيانات إلى الشاشة السابقة
// //     Get.back(result: newUnit);
// //   }

// //   void _resetForm() {
// //     setState(() {
// //       _selectedUnitId = 1;
// //       _unitFactor = 1;
// //       _retailPrice = 0;
// //       _wholeordersPrice = 0;
// //       _initialCost = 0;
// //       _specialPrice = 0;
// //       _itemDiscount = 0;
// //       _unitBarcode = '';
// //       _unitStop = false;
// //       _stopBarcode = false;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         borderRadius: const BorderRadius.only(
// //           topLeft: Radius.circular(20),
// //           topRight: Radius.circular(20),
// //         ),
// //         color: context.background,
// //       ),
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [_buildHeader(context), _buildContent()],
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
// //         Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 16),
// //           child: Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               Row(
// //                 children: [
// //                   Container(
// //                     padding: const EdgeInsets.all(6),
// //                     decoration: BoxDecoration(
// //                       color: context.primaryColor.withOpacity(0.1),
// //                       shape: BoxShape.circle,
// //                     ),
// //                     child: Icon(
// //                       Icons.layers_outlined,
// //                       color: context.primaryColor,
// //                       size: 20,
// //                     ),
// //                   ),
// //                   const SizedBox(width: 8),
// //                   Text(
// //                     "إضافة وحدة للصنف",
// //                     style: context.titleMedium?.copyWith(
// //                       fontWeight: FontWeight.bold,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ],
// //           ),
// //         ),
// //         const SizedBox(height: 16),
// //       ],
// //     );
// //   }

// //   Widget _buildContent() {
// //     return Flexible(
// //       child: SingleChildScrollView(
// //         controller: _scrollController,
// //         physics: const BouncingScrollPhysics(),
// //         padding: const EdgeInsets.only(left: 16, right: 16),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             // نوع الوحدة وعامل التحويل
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: CustomDropdown<int>(
// //                     items: _unitOptions.map((opt) => opt['id'] as int).toList(),
// //                     value: _selectedUnitId,
// //                     onChanged: (value) {
// //                       setState(() {
// //                         _selectedUnitId = value!;
// //                         final selectedUnit = _unitOptions.firstWhere(
// //                           (opt) => opt['id'] == value,
// //                         );
// //                         _unitFactor = selectedUnit['factor'] as int;
// //                       });
// //                     },
// //                     itemBuilder: (item) {
// //                       final option = _unitOptions.firstWhere(
// //                         (opt) => opt['id'] == item,
// //                       );
// //                       return option['name'] as String;
// //                     },
// //                     title: 'نوع الوحدة',
// //                     hint: 'اختر نوع الوحدة',
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: DSInputField(
// //                     title: 'عامل التحويل',
// //                     hint: '1',
// //                     initialValue: _unitFactor.toString(),
// //                     onChanged: (value) {
// //                       setState(() {
// //                         _unitFactor = int.tryParse(value) ?? 1;
// //                       });
// //                     },
// //                     type: DSInputType.number,
// //                     enabled: false,
// //                   ),
// //                 ),
// //               ],
// //             ),

// //             // الأسعار
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: DSInputField(
// //                     title: 'سعر بيع جملة',
// //                     hint: '0',
// //                     initialValue: _retailPrice.toString(),
// //                     onChanged: (value) {
// //                       setState(() {
// //                         _retailPrice = double.tryParse(value) ?? 0;
// //                       });
// //                     },
// //                     type: DSInputType.number,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: DSInputField(
// //                     title: 'سعر بيع تجزئة',
// //                     hint: '0',
// //                     initialValue: _wholeordersPrice.toString(),
// //                     onChanged: (value) {
// //                       setState(() {
// //                         _wholeordersPrice = double.tryParse(value) ?? 0;
// //                       });
// //                     },
// //                     type: DSInputType.number,
// //                   ),
// //                 ),
// //               ],
// //             ),

// //             // التكلفة والسعر الخاص
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: DSInputField(
// //                     title: 'التكلفة الأولية',
// //                     hint: '0',
// //                     initialValue: _initialCost.toString(),
// //                     onChanged: (value) {
// //                       setState(() {
// //                         _initialCost = double.tryParse(value) ?? 0;
// //                       });
// //                     },
// //                     type: DSInputType.number,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: DSInputField(
// //                     title: 'الخصم %',
// //                     hint: '0',
// //                     initialValue: _itemDiscount.toString(),
// //                     onChanged: (value) {
// //                       setState(() {
// //                         _itemDiscount = double.tryParse(value) ?? 0;
// //                       });
// //                     },
// //                     type: DSInputType.number,
// //                   ),
// //                 ),
// //               ],
// //             ),

// //             DSInputField(
// //               title: 'باركود الوحدة',
// //               hint: 'أدخل الباركود',
// //               initialValue: _unitBarcode,
// //               onChanged: (value) {
// //                 setState(() {
// //                   _unitBarcode = value;
// //                 });
// //               },
// //               focusNode: _barcodeFocusNode,
// //             ),

// //             const SizedBox(height: 8),

// //             // الخيارات
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: LabeledCheckbox(
// //                     value: _unitStop,
// //                     label: 'إيقاف الوحدة',
// //                     onChanged: (val) {
// //                       setState(() {
// //                         _unitStop = val ?? false;
// //                       });
// //                     },
// //                   ),
// //                 ),
// //                 SizedBox(width: 12),
// //                 Expanded(
// //                   child: LabeledCheckbox(
// //                     value: _stopBarcode,
// //                     label: 'إيقاف الباركود',
// //                     onChanged: (val) {
// //                       setState(() {
// //                         _stopBarcode = val ?? false;
// //                       });
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             ),

// //             const SizedBox(height: 8),

// //             // أزرار الحفظ والإلغاء
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: DSButton(
// //                     variant: DSButtonVariant.secondary,
// //                     onPressed: () => Get.back(),
// //                     label: "إلغاء",
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: DSButton(onPressed: _saveUnit, label: "حفظ الوحدة"),
// //                 ),
// //               ],
// //             ),

// //             const SizedBox(height: 16),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // import 'package:flutter/material.dart';
// // // import 'package:get/get.dart';
// // // import 'package:tailoring/src/core/constants/constants.dart';
// // // import 'package:tailoring/src/core/enums/button_variant.dart';
// // // import 'package:tailoring/src/core/enums/input_type.dart';
// // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';

// // // class AddItemUnitsWidget extends StatefulWidget {
// // //   final ItemEntity item;
// // //   final List<ItemUnitEntity>? initialUnits;

// // //   const AddItemUnitsWidget({super.key, required this.item, this.initialUnits});

// // //   @override
// // //   State<AddItemUnitsWidget> createState() => _AddItemUnitsWidgetState();
// // // }

// // // class _AddItemUnitsWidgetState extends State<AddItemUnitsWidget> {
// // //   final List<ItemUnitEntity> _units = [];
// // //   final List<Map<String, dynamic>> _unitOptions = [
// // //     {'id': 1, 'name': 'قطعة', 'factor': 1},
// // //     {'id': 2, 'name': 'كرتون', 'factor': 24},
// // //     {'id': 3, 'name': 'علبة', 'factor': 12},
// // //     {'id': 4, 'name': 'زوج', 'factor': 1},
// // //     {'id': 5, 'name': 'متر', 'factor': 1},
// // //   ];

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _initializeUnits();
// // //   }

// // //   void _initializeUnits() {
// // //     if (widget.initialUnits != null && widget.initialUnits!.isNotEmpty) {
// // //       _units.addAll(widget.initialUnits!);
// // //     } else {
// // //       // إضافة وحدة افتراضية
// // //       _addNewUnit();
// // //     }
// // //   }

// // //   void _addNewUnit() {
// // //     setState(() {
// // //       _units.add(
// // //         ItemUnitEntity(
// // //           itemId: widget.item.id ?? 0,
// // //           itemUnitId: _unitOptions.first['id'] as int,
// // //           unitFactor: _unitOptions.first['factor'] as int,
// // //           wholeordersprice: 0,
// // //           retailPrice: 0,
// // //           spacialPrice: 0,
// // //           intialCost: 0,
// // //           itemDiscount: 0,
// // //           unitBarcode: '',
// // //           stopBarcode: false,
// // //           unitBuy: true,
// // //           unitorders: true,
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

// // //   bool _validateUnits() {
// // //     for (int i = 0; i < _units.length; i++) {
// // //       final unit = _units[i];
// // //       if (unit.retailPrice <= 0) {
// // //         Get.snackbar(
// // //           'خطأ',
// // //           'يرجى إدخال سعر البيع للوحدة ${i + 1}',
// // //           backgroundColor: Colors.red,
// // //           colorText: Colors.white,
// // //         );
// // //         return false;
// // //       }
// // //       if (unit.wholeordersprice <= 0) {
// // //         Get.snackbar(
// // //           'خطأ',
// // //           'يرجى إدخال سعر الجملة للوحدة ${i + 1}',
// // //           backgroundColor: Colors.red,
// // //           colorText: Colors.white,
// // //         );
// // //         return false;
// // //       }
// // //     }
// // //     return true;
// // //   }

// // //   void _saveUnits() {
// // //     if (!_validateUnits()) return;

// // //     // إرجاع البيانات إلى الشاشة السابقة
// // //     Get.back(result: _units);
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       constraints: BoxConstraints(
// // //         maxHeight: MediaQuery.of(context).size.height * 0.85,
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
// // //         children: [_buildHeader(context), Expanded(child: _buildContent())],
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
// // //               Row(
// // //                 children: [
// // //                   Container(
// // //                     padding: const EdgeInsets.all(6),
// // //                     decoration: BoxDecoration(
// // //                       color: context.primaryColor.withOpacity(0.1),
// // //                       shape: BoxShape.circle,
// // //                     ),
// // //                     child: Icon(
// // //                       Icons.layers_outlined,
// // //                       color: context.primaryColor,
// // //                       size: 20,
// // //                     ),
// // //                   ),
// // //                   const SizedBox(width: 8),
// // //                   Text(
// // //                     "إضافة وحدات الصنف",
// // //                     style: context.titleMedium?.copyWith(
// // //                       fontWeight: FontWeight.bold,
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //         const SizedBox(height: 16),
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildContent() {
// // //     return SingleChildScrollView(
// // //       physics: const BouncingScrollPhysics(),
// // //       padding: const EdgeInsets.symmetric(horizontal: 16),
// // //       child: Column(
// // //         mainAxisSize: MainAxisSize.min,
// // //         children: [
// // //           // قائمة الوحدات
// // //           ListView.separated(
// // //             shrinkWrap: true,
// // //             physics: const NeverScrollableScrollPhysics(),
// // //             itemCount: _units.length,
// // //             separatorBuilder: (context, index) => const SizedBox(height: 16),
// // //             itemBuilder: (context, index) {
// // //               return _buildUnitCard(index, _units[index]);
// // //             },
// // //           ),

// // //           const SizedBox(height: 8),

// // //           // أزرار الحفظ
// // //           Row(
// // //             children: [
// // //               Expanded(
// // //                 child: DSButton(
// // //                   variant: DSButtonVariant.secondary,
// // //                   onPressed: () => Get.back(),
// // //                   label: "إلغاء",
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 12),
// // //               Expanded(
// // //                 child: DSButton(onPressed: _saveUnits, label: "حفظ الوحدات"),
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 16),
// // //         ],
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
// // //         // رأس البطاقة
// // //         Row(
// // //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //           children: [
// // //             Text(
// // //               "الوحدة ${index + 1}",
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
// // //                 enabled: false, // غير قابل للتعديل لأنه يعتمد على نوع الوحدة
// // //               ),
// // //             ),
// // //           ],
// // //         ),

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
// // //                 initialValue: unit.wholeordersprice.toString(),
// // //                 onChanged: (value) {
// // //                   _updateUnit(
// // //                     index,
// // //                     unit.copyWith(wholeordersprice: int.tryParse(value) ?? 0),
// // //                   );
// // //                 },
// // //                 type: DSInputType.number,
// // //               ),
// // //             ),
// // //           ],
// // //         ),

// // //         // التكلفة والسعر الخاص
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
// // //                 title: 'سعر خاص',
// // //                 hint: '0',
// // //                 initialValue: unit.spacialPrice?.toString() ?? '0',
// // //                 onChanged: (value) {
// // //                   _updateUnit(
// // //                     index,
// // //                     unit.copyWith(spacialPrice: int.tryParse(value)),
// // //                   );
// // //                 },
// // //                 type: DSInputType.number,
// // //               ),
// // //             ),
// // //           ],
// // //         ),

// // //         // الخصم والباركود
// // //         Row(
// // //           children: [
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
// // //             const SizedBox(width: 12),
// // //             Expanded(
// // //               child: DSInputField(
// // //                 title: 'باركود الوحدة',
// // //                 hint: 'أدخل الباركود',
// // //                 initialValue: unit.unitBarcode,
// // //                 onChanged: (value) {
// // //                   _updateUnit(index, unit.copyWith(unitBarcode: value));
// // //                 },
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //         SizedBox(height: 8),
// // //         Row(
// // //           children: [
// // //             Expanded(
// // //               child: LabeledCheckbox(
// // //                 value: unit.unitStop ?? false,
// // //                 label: 'إيقاف الوحدة',
// // //                 onChanged: (val) {
// // //                   _updateUnit(index, unit.copyWith(unitStop: val ?? false));
// // //                 },
// // //               ),
// // //             ),
// // //             Expanded(
// // //               child: LabeledCheckbox(
// // //                 value: unit.stopBarcode ?? false,
// // //                 label: 'إيقاف الباركود',
// // //                 onChanged: (val) {
// // //                   _updateUnit(index, unit.copyWith(stopBarcode: val ?? false));
// // //                 },
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }

// // // // import 'package:flutter/material.dart';
// // // // import 'package:get/get.dart';
// // // // import 'package:tailoring/src/core/constants/constants.dart';
// // // // import 'package:tailoring/src/core/enums/button_variant.dart';
// // // // import 'package:tailoring/src/core/enums/input_type.dart';
// // // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // // import 'package:tailoring/src/core/extensions/style_context.dart';
// // // // import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// // // // import 'package:tailoring/src/core/widgets/inputs/custom_dropdown.dart';
// // // // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// // // // import 'package:tailoring/src/core/widgets/labeled_checkbox_widget.dart';
// // // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// // // // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';

// // // // class AddItemUnitsWidget extends StatefulWidget {
// // // //   final ItemEntity item;
// // // //   final List<ItemUnitEntity>? initialUnits;

// // // //   const AddItemUnitsWidget({super.key, required this.item, this.initialUnits});

// // // //   @override
// // // //   State<AddItemUnitsWidget> createState() => _AddItemUnitsWidgetState();
// // // // }

// // // // class _AddItemUnitsWidgetState extends State<AddItemUnitsWidget> {
// // // //   final List<ItemUnitEntity> _units = [];
// // // //   final List<Map<String, dynamic>> _unitOptions = [
// // // //     {'id': 1, 'name': 'قطعة', 'factor': 1},
// // // //     {'id': 2, 'name': 'كرتون', 'factor': 24},
// // // //     {'id': 3, 'name': 'علبة', 'factor': 12},
// // // //     {'id': 4, 'name': 'زوج', 'factor': 1},
// // // //     {'id': 5, 'name': 'متر', 'factor': 1},
// // // //   ];

// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _initializeUnits();
// // // //   }

// // // //   void _initializeUnits() {
// // // //     if (widget.initialUnits != null && widget.initialUnits!.isNotEmpty) {
// // // //       _units.addAll(widget.initialUnits!);
// // // //     } else {
// // // //       // إضافة وحدة افتراضية
// // // //       _addNewUnit();
// // // //     }
// // // //   }

// // // //   void _addNewUnit() {
// // // //     setState(() {
// // // //       _units.add(
// // // //         ItemUnitEntity(
// // // //           itemId: widget.item.id ?? 0,
// // // //           itemUnitId: _unitOptions.first['id'] as int,
// // // //           unitFactor: _unitOptions.first['factor'] as int,
// // // //           wholeordersprice: 0,
// // // //           retailPrice: 0,
// // // //           spacialPrice: 0,
// // // //           intialCost: 0,
// // // //           itemDiscount: 0,
// // // //           unitBarcode: '',
// // // //           stopBarcode: false,
// // // //           unitBuy: true,
// // // //           unitorders: true,
// // // //           unitStop: false,
// // // //           createdAt: DateTime.now().toString(),
// // // //           createdBy: 1,
// // // //         ),
// // // //       );
// // // //     });
// // // //   }

// // // //   void _removeUnit(int index) {
// // // //     if (_units.length > 1) {
// // // //       setState(() {
// // // //         _units.removeAt(index);
// // // //       });
// // // //     }
// // // //   }

// // // //   void _updateUnit(int index, ItemUnitEntity updatedUnit) {
// // // //     setState(() {
// // // //       _units[index] = updatedUnit;
// // // //     });
// // // //   }

// // // //   bool _validateUnits() {
// // // //     for (int i = 0; i < _units.length; i++) {
// // // //       final unit = _units[i];
// // // //       if (unit.retailPrice <= 0) {
// // // //         Get.snackbar(
// // // //           'خطأ',
// // // //           'يرجى إدخال سعر البيع للوحدة ${i + 1}',
// // // //           backgroundColor: Colors.red,
// // // //           colorText: Colors.white,
// // // //         );
// // // //         return false;
// // // //       }
// // // //       if (unit.wholeordersprice <= 0) {
// // // //         Get.snackbar(
// // // //           'خطأ',
// // // //           'يرجى إدخال سعر الجملة للوحدة ${i + 1}',
// // // //           backgroundColor: Colors.red,
// // // //           colorText: Colors.white,
// // // //         );
// // // //         return false;
// // // //       }
// // // //     }
// // // //     return true;
// // // //   }

// // // //   void _saveUnits() {
// // // //     if (!_validateUnits()) return;

// // // //     // إرجاع البيانات إلى الشاشة السابقة
// // // //     Get.back(result: _units);
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       appBar: AppBar(
// // // //         title: Text(
// // // //           "إضافة وحدات للصنف",
// // // //           style: context.titleLarge?.copyWith(fontWeight: FontWeight.bold),
// // // //         ),
// // // //         centerTitle: true,
// // // //         backgroundColor: context.primaryColor.withOpacity(0.05),
// // // //         elevation: 0,
// // // //         leading: IconButton(
// // // //           icon: Icon(Icons.arrow_back, color: context.primaryColor),
// // // //           onPressed: () => Get.back(),
// // // //         ),
// // // //       ),
// // // //       body: Column(
// // // //         children: [
// // // //           // رأس المعلومات
// // // //           Container(
// // // //             padding: const EdgeInsets.all(16),
// // // //             decoration: BoxDecoration(
// // // //               color: context.primaryColor.withOpacity(0.05),
// // // //               border: Border(
// // // //                 bottom: BorderSide(
// // // //                   color: context.outlineColor.withOpacity(0.2),
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //             child: Row(
// // // //               children: [
// // // //                 Container(
// // // //                   padding: const EdgeInsets.all(8),
// // // //                   decoration: BoxDecoration(
// // // //                     color: context.primaryColor.withOpacity(0.1),
// // // //                     borderRadius: BorderRadius.circular(8),
// // // //                   ),
// // // //                   child: Icon(
// // // //                     Icons.inventory_2_outlined,
// // // //                     color: context.primaryColor,
// // // //                     size: 24,
// // // //                   ),
// // // //                 ),
// // // //                 const SizedBox(width: 12),
// // // //                 Expanded(
// // // //                   child: Column(
// // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // //                     children: [
// // // //                       Text(
// // // //                         widget.item.name,
// // // //                         style: context.bodyLarge?.copyWith(
// // // //                           fontWeight: FontWeight.bold,
// // // //                         ),
// // // //                       ),
// // // //                       Text(
// // // //                         "كود: ${widget.item.itemCode}",
// // // //                         style: context.bodySmall?.copyWith(
// // // //                           color: context.textSecondary,
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //           ),

// // // //           // قائمة الوحدات
// // // //           Expanded(
// // // //             child: SingleChildScrollView(
// // // //               padding: const EdgeInsets.all(16),
// // // //               child: Column(
// // // //                 children: [
// // // //                   // عنوان القسم
// // // //                   Row(
// // // //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // //                     children: [
// // // //                       Text(
// // // //                         "وحدات الصنف",
// // // //                         style: context.titleMedium?.copyWith(
// // // //                           fontWeight: FontWeight.bold,
// // // //                           color: context.primaryColor,
// // // //                         ),
// // // //                       ),
// // // //                       Text(
// // // //                         "عدد الوحدات: ${_units.length}",
// // // //                         style: context.bodySmall?.copyWith(
// // // //                           color: context.textSecondary,
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                   const SizedBox(height: 16),

// // // //                   // قائمة الوحدات
// // // //                   ListView.separated(
// // // //                     shrinkWrap: true,
// // // //                     physics: const NeverScrollableScrollPhysics(),
// // // //                     itemCount: _units.length,
// // // //                     separatorBuilder:
// // // //                         (context, index) => const SizedBox(height: 16),
// // // //                     itemBuilder: (context, index) {
// // // //                       return _buildUnitCard(index, _units[index]);
// // // //                     },
// // // //                   ),

// // // //                   const SizedBox(height: 20),

// // // //                   // زر إضافة وحدة جديدة
// // // //                   DSButton(
// // // //                     variant: DSButtonVariant.outlined,
// // // //                     onPressed: _addNewUnit,
// // // //                     label: "إضافة وحدة جديدة",
// // // //                     icon: Icons.add,
// // // //                   ),

// // // //                   const SizedBox(height: 32),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           ),

// // // //           // أزرار الحفظ
// // // //           Row(
// // // //             children: [
// // // //               Expanded(
// // // //                 child: DSButton(
// // // //                   variant: DSButtonVariant.secondary,
// // // //                   onPressed: () => Get.back(),
// // // //                   label: "إلغاء",
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(width: 12),
// // // //               Expanded(
// // // //                 child: DSButton(
// // // //                   onPressed: _saveUnits,
// // // //                   label: "حفظ الوحدات",
// // // //                   icon: Icons.save,
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _buildUnitCard(int index, ItemUnitEntity unit) {
// // // //     final unitInfo = _unitOptions.firstWhere(
// // // //       (opt) => opt['id'] == unit.itemUnitId,
// // // //       orElse: () => _unitOptions.first,
// // // //     );

// // // //     return Container(
// // // //       padding: const EdgeInsets.all(16),
// // // //       decoration: BoxDecoration(
// // // //         color: context.onBackground,
// // // //         borderRadius: BorderRadius.circular(12),
// // // //         border: Border.all(color: context.outlineColor.withOpacity(0.2)),
// // // //       ),
// // // //       child: Column(
// // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // //         children: [
// // // //           // رأس البطاقة
// // // //           Row(
// // // //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // //             children: [
// // // //               Text(
// // // //                 "الوحدة ${index + 1}",
// // // //                 style: context.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
// // // //               ),
// // // //               if (_units.length > 1)
// // // //                 IconButton(
// // // //                   onPressed: () => _removeUnit(index),
// // // //                   icon: Icon(
// // // //                     Icons.delete_outline,
// // // //                     color: context.errorColor,
// // // //                     size: 20,
// // // //                   ),
// // // //                   padding: EdgeInsets.zero,
// // // //                   constraints: const BoxConstraints(),
// // // //                 ),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 16),

// // // //           // نوع الوحدة وعامل التحويل
// // // //           Row(
// // // //             children: [
// // // //               Expanded(
// // // //                 child: CustomDropdown<int>(
// // // //                   items: _unitOptions.map((opt) => opt['id'] as int).toList(),
// // // //                   value: unit.itemUnitId,
// // // //                   onChanged: (value) {
// // // //                     final selectedUnit = _unitOptions.firstWhere(
// // // //                       (opt) => opt['id'] == value,
// // // //                     );
// // // //                     _updateUnit(
// // // //                       index,
// // // //                       unit.copyWith(
// // // //                         itemUnitId: value!,
// // // //                         unitFactor: selectedUnit['factor'] as int,
// // // //                       ),
// // // //                     );
// // // //                   },
// // // //                   itemBuilder: (item) {
// // // //                     final option = _unitOptions.firstWhere(
// // // //                       (opt) => opt['id'] == item,
// // // //                     );
// // // //                     return option['name'] as String;
// // // //                   },
// // // //                   title: 'نوع الوحدة',
// // // //                   hint: 'اختر نوع الوحدة',
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(width: 12),
// // // //               Expanded(
// // // //                 child: DSInputField(
// // // //                   title: 'عامل التحويل',
// // // //                   hint: '1',
// // // //                   initialValue: unit.unitFactor?.toString() ?? '1',
// // // //                   onChanged: (value) {
// // // //                     _updateUnit(
// // // //                       index,
// // // //                       unit.copyWith(unitFactor: int.tryParse(value) ?? 1),
// // // //                     );
// // // //                   },
// // // //                   type: DSInputType.number,
// // // //                   enabled: false, // غير قابل للتعديل لأنه يعتمد على نوع الوحدة
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 12),

// // // //           // الأسعار
// // // //           Row(
// // // //             children: [
// // // //               Expanded(
// // // //                 child: DSInputField(
// // // //                   title: 'سعر البيع *',
// // // //                   hint: '0',
// // // //                   initialValue: unit.retailPrice.toString(),
// // // //                   onChanged: (value) {
// // // //                     _updateUnit(
// // // //                       index,
// // // //                       unit.copyWith(retailPrice: int.tryParse(value) ?? 0),
// // // //                     );
// // // //                   },
// // // //                   type: DSInputType.number,
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(width: 12),
// // // //               Expanded(
// // // //                 child: DSInputField(
// // // //                   title: 'سعر الجملة *',
// // // //                   hint: '0',
// // // //                   initialValue: unit.wholeordersprice.toString(),
// // // //                   onChanged: (value) {
// // // //                     _updateUnit(
// // // //                       index,
// // // //                       unit.copyWith(wholeordersprice: int.tryParse(value) ?? 0),
// // // //                     );
// // // //                   },
// // // //                   type: DSInputType.number,
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 12),

// // // //           // التكلفة والسعر الخاص
// // // //           Row(
// // // //             children: [
// // // //               Expanded(
// // // //                 child: DSInputField(
// // // //                   title: 'التكلفة الأولية',
// // // //                   hint: '0',
// // // //                   initialValue: unit.intialCost.toString(),
// // // //                   onChanged: (value) {
// // // //                     _updateUnit(
// // // //                       index,
// // // //                       unit.copyWith(intialCost: int.tryParse(value) ?? 0),
// // // //                     );
// // // //                   },
// // // //                   type: DSInputType.number,
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(width: 12),
// // // //               Expanded(
// // // //                 child: DSInputField(
// // // //                   title: 'سعر خاص',
// // // //                   hint: '0',
// // // //                   initialValue: unit.spacialPrice?.toString() ?? '0',
// // // //                   onChanged: (value) {
// // // //                     _updateUnit(
// // // //                       index,
// // // //                       unit.copyWith(spacialPrice: int.tryParse(value)),
// // // //                     );
// // // //                   },
// // // //                   type: DSInputType.number,
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 12),

// // // //           // الخصم والباركود
// // // //           Row(
// // // //             children: [
// // // //               Expanded(
// // // //                 child: DSInputField(
// // // //                   title: 'الخصم %',
// // // //                   hint: '0',
// // // //                   initialValue: unit.itemDiscount.toString(),
// // // //                   onChanged: (value) {
// // // //                     _updateUnit(
// // // //                       index,
// // // //                       unit.copyWith(itemDiscount: int.tryParse(value) ?? 0),
// // // //                     );
// // // //                   },
// // // //                   type: DSInputType.number,
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(width: 12),
// // // //               Expanded(
// // // //                 child: DSInputField(
// // // //                   title: 'باركود الوحدة',
// // // //                   hint: 'أدخل الباركود',
// // // //                   initialValue: unit.unitBarcode,
// // // //                   onChanged: (value) {
// // // //                     _updateUnit(index, unit.copyWith(unitBarcode: value));
// // // //                   },
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 12),

// // // //           // الخيارات
// // // //           Row(
// // // //             children: [
// // // //               Expanded(
// // // //                 child: LabeledCheckbox(
// // // //                   value: unit.unitBuy ?? true,
// // // //                   label: 'مسموح بالشراء',
// // // //                   onChanged: (val) {
// // // //                     _updateUnit(index, unit.copyWith(unitBuy: val ?? true));
// // // //                   },
// // // //                 ),
// // // //               ),
// // // //               Expanded(
// // // //                 child: LabeledCheckbox(
// // // //                   value: unit.unitorders ?? true,
// // // //                   label: 'مسموح بالبيع',
// // // //                   onChanged: (val) {
// // // //                     _updateUnit(index, unit.copyWith(unitorders: val ?? true));
// // // //                   },
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 8),

// // // //           Row(
// // // //             children: [
// // // //               Expanded(
// // // //                 child: LabeledCheckbox(
// // // //                   value: unit.unitStop ?? false,
// // // //                   label: 'إيقاف الوحدة',
// // // //                   onChanged: (val) {
// // // //                     _updateUnit(index, unit.copyWith(unitStop: val ?? false));
// // // //                   },
// // // //                 ),
// // // //               ),
// // // //               Expanded(
// // // //                 child: LabeledCheckbox(
// // // //                   value: unit.stopBarcode ?? false,
// // // //                   label: 'إيقاف الباركود',
// // // //                   onChanged: (val) {
// // // //                     _updateUnit(
// // // //                       index,
// // // //                       unit.copyWith(stopBarcode: val ?? false),
// // // //                     );
// // // //                   },
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }
