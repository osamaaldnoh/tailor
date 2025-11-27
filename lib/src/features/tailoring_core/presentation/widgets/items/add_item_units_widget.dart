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

// class AddItemUnitsWidget extends StatefulWidget {
//   final ItemEntity item;
//   final List<ItemUnitEntity>? initialUnits;

//   const AddItemUnitsWidget({super.key, required this.item, this.initialUnits});

//   @override
//   State<AddItemUnitsWidget> createState() => _AddItemUnitsWidgetState();
// }

// class _AddItemUnitsWidgetState extends State<AddItemUnitsWidget> {
//   final List<ItemUnitEntity> _units = [];
//   final List<Map<String, dynamic>> _unitOptions = [
//     {'id': 1, 'name': 'قطعة', 'factor': 1},
//     {'id': 2, 'name': 'كرتون', 'factor': 24},
//     {'id': 3, 'name': 'علبة', 'factor': 12},
//     {'id': 4, 'name': 'زوج', 'factor': 1},
//     {'id': 5, 'name': 'متر', 'factor': 1},
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _initializeUnits();
//   }

//   void _initializeUnits() {
//     if (widget.initialUnits != null && widget.initialUnits!.isNotEmpty) {
//       _units.addAll(widget.initialUnits!);
//     } else {
//       // إضافة وحدة افتراضية
//       _addNewUnit();
//     }
//   }

//   void _addNewUnit() {
//     setState(() {
//       _units.add(
//         ItemUnitEntity(
//           itemId: widget.item.id ?? 0,
//           itemUnitId: _unitOptions.first['id'] as int,
//           unitFactor: _unitOptions.first['factor'] as int,
//           wholeSaleprice: 0,
//           retailPrice: 0,
//           spacialPrice: 0,
//           intialCost: 0,
//           itemDiscount: 0,
//           unitBarcode: '',
//           stopBarcode: false,
//           unitBuy: true,
//           unitSale: true,
//           unitStop: false,
//           createdAt: DateTime.now().toString(),
//           createdBy: 1,
//         ),
//       );
//     });
//   }

//   void _removeUnit(int index) {
//     if (_units.length > 1) {
//       setState(() {
//         _units.removeAt(index);
//       });
//     }
//   }

//   void _updateUnit(int index, ItemUnitEntity updatedUnit) {
//     setState(() {
//       _units[index] = updatedUnit;
//     });
//   }

//   bool _validateUnits() {
//     for (int i = 0; i < _units.length; i++) {
//       final unit = _units[i];
//       if (unit.retailPrice <= 0) {
//         Get.snackbar(
//           'خطأ',
//           'يرجى إدخال سعر البيع للوحدة ${i + 1}',
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//         return false;
//       }
//       if (unit.wholeSaleprice <= 0) {
//         Get.snackbar(
//           'خطأ',
//           'يرجى إدخال سعر الجملة للوحدة ${i + 1}',
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//         return false;
//       }
//     }
//     return true;
//   }

//   void _saveUnits() {
//     if (!_validateUnits()) return;

//     // إرجاع البيانات إلى الشاشة السابقة
//     Get.back(result: _units);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.9,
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
//         children: [_buildHeader(context), Expanded(child: _buildContent())],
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
//                     "إضافة وحدات الصنف",
//                     style: context.titleMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//               IconButton(
//                 onPressed: () => Get.back(),
//                 icon: Icon(Icons.close, color: context.textSecondary),
//                 padding: EdgeInsets.zero,
//                 constraints: const BoxConstraints(),
//                 iconSize: 20,
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//         // معلومات الصنف
//         Container(
//           margin: const EdgeInsets.symmetric(horizontal: 16),
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: context.primaryColor.withOpacity(0.05),
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: context.primaryColor.withOpacity(0.1)),
//           ),
//           child: Row(
//             children: [
//               Icon(
//                 Icons.inventory_2_outlined,
//                 color: context.primaryColor,
//                 size: 18,
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       widget.item.name,
//                       style: context.bodyMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       "كود: ${widget.item.itemCode}",
//                       style: context.bodySmall?.copyWith(
//                         color: context.textSecondary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Text(
//                 "عدد الوحدات: ${_units.length}",
//                 style: context.bodySmall?.copyWith(
//                   color: context.primaryColor,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 16),
//       ],
//     );
//   }

//   Widget _buildContent() {
//     return SingleChildScrollView(
//       physics: const BouncingScrollPhysics(),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Column(
//         children: [
//           // قائمة الوحدات
//           ListView.separated(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemCount: _units.length,
//             separatorBuilder: (context, index) => const SizedBox(height: 16),
//             itemBuilder: (context, index) {
//               return _buildUnitCard(index, _units[index]);
//             },
//           ),

//           const SizedBox(height: 20),

//           // زر إضافة وحدة جديدة
//           DSButton(
//             variant: DSButtonVariant.outlined,
//             onPressed: _addNewUnit,
//             label: "إضافة وحدة جديدة",
//             icon: Icons.add,
//           ),

//           const SizedBox(height: 32),

//           // أزرار الحفظ
//           Row(
//             children: [
//               Expanded(
//                 child: DSButton(
//                   variant: DSButtonVariant.secondary,
//                   onPressed: () => Get.back(),
//                   label: "إلغاء",
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: DSButton(
//                   onPressed: _saveUnits,
//                   label: "حفظ الوحدات",
//                   icon: Icons.save,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//         ],
//       ),
//     );
//   }

//   Widget _buildUnitCard(int index, ItemUnitEntity unit) {
//     final unitInfo = _unitOptions.firstWhere(
//       (opt) => opt['id'] == unit.itemUnitId,
//       orElse: () => _unitOptions.first,
//     );

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // رأس البطاقة
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               "الوحدة ${index + 1}",
//               style: context.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
//             ),
//             if (_units.length > 1)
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
//           ],
//         ),
//         const SizedBox(height: 16),

//         // نوع الوحدة وعامل التحويل
//         Row(
//           children: [
//             Expanded(
//               child: CustomDropdown<int>(
//                 items: _unitOptions.map((opt) => opt['id'] as int).toList(),
//                 value: unit.itemUnitId,
//                 onChanged: (value) {
//                   final selectedUnit = _unitOptions.firstWhere(
//                     (opt) => opt['id'] == value,
//                   );
//                   _updateUnit(
//                     index,
//                     unit.copyWith(
//                       itemUnitId: value!,
//                       unitFactor: selectedUnit['factor'] as int,
//                     ),
//                   );
//                 },
//                 itemBuilder: (item) {
//                   final option = _unitOptions.firstWhere(
//                     (opt) => opt['id'] == item,
//                   );
//                   return option['name'] as String;
//                 },
//                 title: 'نوع الوحدة',
//                 hint: 'اختر نوع الوحدة',
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: DSInputField(
//                 title: 'عامل التحويل',
//                 hint: '1',
//                 initialValue: unit.unitFactor?.toString() ?? '1',
//                 onChanged: (value) {
//                   _updateUnit(
//                     index,
//                     unit.copyWith(unitFactor: int.tryParse(value) ?? 1),
//                   );
//                 },
//                 type: DSInputType.number,
//                 enabled: false, // غير قابل للتعديل لأنه يعتمد على نوع الوحدة
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),

//         // الأسعار
//         Row(
//           children: [
//             Expanded(
//               child: DSInputField(
//                 title: 'سعر البيع *',
//                 hint: '0',
//                 initialValue: unit.retailPrice.toString(),
//                 onChanged: (value) {
//                   _updateUnit(
//                     index,
//                     unit.copyWith(retailPrice: int.tryParse(value) ?? 0),
//                   );
//                 },
//                 type: DSInputType.number,
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: DSInputField(
//                 title: 'سعر الجملة *',
//                 hint: '0',
//                 initialValue: unit.wholeSaleprice.toString(),
//                 onChanged: (value) {
//                   _updateUnit(
//                     index,
//                     unit.copyWith(wholeSaleprice: int.tryParse(value) ?? 0),
//                   );
//                 },
//                 type: DSInputType.number,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),

//         // التكلفة والسعر الخاص
//         Row(
//           children: [
//             Expanded(
//               child: DSInputField(
//                 title: 'التكلفة الأولية',
//                 hint: '0',
//                 initialValue: unit.intialCost.toString(),
//                 onChanged: (value) {
//                   _updateUnit(
//                     index,
//                     unit.copyWith(intialCost: int.tryParse(value) ?? 0),
//                   );
//                 },
//                 type: DSInputType.number,
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: DSInputField(
//                 title: 'سعر خاص',
//                 hint: '0',
//                 initialValue: unit.spacialPrice?.toString() ?? '0',
//                 onChanged: (value) {
//                   _updateUnit(
//                     index,
//                     unit.copyWith(spacialPrice: int.tryParse(value)),
//                   );
//                 },
//                 type: DSInputType.number,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),

//         // الخصم والباركود
//         Row(
//           children: [
//             Expanded(
//               child: DSInputField(
//                 title: 'الخصم %',
//                 hint: '0',
//                 initialValue: unit.itemDiscount.toString(),
//                 onChanged: (value) {
//                   _updateUnit(
//                     index,
//                     unit.copyWith(itemDiscount: int.tryParse(value) ?? 0),
//                   );
//                 },
//                 type: DSInputType.number,
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: DSInputField(
//                 title: 'باركود الوحدة',
//                 hint: 'أدخل الباركود',
//                 initialValue: unit.unitBarcode,
//                 onChanged: (value) {
//                   _updateUnit(index, unit.copyWith(unitBarcode: value));
//                 },
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),

//         // الخيارات
//         Row(
//           children: [
//             Expanded(
//               child: LabeledCheckbox(
//                 value: unit.unitBuy ?? true,
//                 label: 'مسموح بالشراء',
//                 onChanged: (val) {
//                   _updateUnit(index, unit.copyWith(unitBuy: val ?? true));
//                 },
//               ),
//             ),
//             Expanded(
//               child: LabeledCheckbox(
//                 value: unit.unitSale ?? true,
//                 label: 'مسموح بالبيع',
//                 onChanged: (val) {
//                   _updateUnit(index, unit.copyWith(unitSale: val ?? true));
//                 },
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),

//         Row(
//           children: [
//             Expanded(
//               child: LabeledCheckbox(
//                 value: unit.unitStop ?? false,
//                 label: 'إيقاف الوحدة',
//                 onChanged: (val) {
//                   _updateUnit(index, unit.copyWith(unitStop: val ?? false));
//                 },
//               ),
//             ),
//             Expanded(
//               child: LabeledCheckbox(
//                 value: unit.stopBarcode ?? false,
//                 label: 'إيقاف الباركود',
//                 onChanged: (val) {
//                   _updateUnit(index, unit.copyWith(stopBarcode: val ?? false));
//                 },
//               ),
//             ),
//           ],
//         ),
//       ],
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
// //   final List<ItemUnitEntity>? initialUnits;

// //   const AddItemUnitsWidget({super.key, required this.item, this.initialUnits});

// //   @override
// //   State<AddItemUnitsWidget> createState() => _AddItemUnitsWidgetState();
// // }

// // class _AddItemUnitsWidgetState extends State<AddItemUnitsWidget> {
// //   final List<ItemUnitEntity> _units = [];
// //   final List<Map<String, dynamic>> _unitOptions = [
// //     {'id': 1, 'name': 'قطعة', 'factor': 1},
// //     {'id': 2, 'name': 'كرتون', 'factor': 24},
// //     {'id': 3, 'name': 'علبة', 'factor': 12},
// //     {'id': 4, 'name': 'زوج', 'factor': 1},
// //     {'id': 5, 'name': 'متر', 'factor': 1},
// //   ];

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeUnits();
// //   }

// //   void _initializeUnits() {
// //     if (widget.initialUnits != null && widget.initialUnits!.isNotEmpty) {
// //       _units.addAll(widget.initialUnits!);
// //     } else {
// //       // إضافة وحدة افتراضية
// //       _addNewUnit();
// //     }
// //   }

// //   void _addNewUnit() {
// //     setState(() {
// //       _units.add(
// //         ItemUnitEntity(
// //           itemId: widget.item.id ?? 0,
// //           itemUnitId: _unitOptions.first['id'] as int,
// //           unitFactor: _unitOptions.first['factor'] as int,
// //           wholeSaleprice: 0,
// //           retailPrice: 0,
// //           spacialPrice: 0,
// //           intialCost: 0,
// //           itemDiscount: 0,
// //           unitBarcode: '',
// //           stopBarcode: false,
// //           unitBuy: true,
// //           unitSale: true,
// //           unitStop: false,
// //           createdAt: DateTime.now().toString(),
// //           createdBy: 1,
// //         ),
// //       );
// //     });
// //   }

// //   void _removeUnit(int index) {
// //     if (_units.length > 1) {
// //       setState(() {
// //         _units.removeAt(index);
// //       });
// //     }
// //   }

// //   void _updateUnit(int index, ItemUnitEntity updatedUnit) {
// //     setState(() {
// //       _units[index] = updatedUnit;
// //     });
// //   }

// //   bool _validateUnits() {
// //     for (int i = 0; i < _units.length; i++) {
// //       final unit = _units[i];
// //       if (unit.retailPrice <= 0) {
// //         Get.snackbar(
// //           'خطأ',
// //           'يرجى إدخال سعر البيع للوحدة ${i + 1}',
// //           backgroundColor: Colors.red,
// //           colorText: Colors.white,
// //         );
// //         return false;
// //       }
// //       if (unit.wholeSaleprice <= 0) {
// //         Get.snackbar(
// //           'خطأ',
// //           'يرجى إدخال سعر الجملة للوحدة ${i + 1}',
// //           backgroundColor: Colors.red,
// //           colorText: Colors.white,
// //         );
// //         return false;
// //       }
// //     }
// //     return true;
// //   }

// //   void _saveUnits() {
// //     if (!_validateUnits()) return;

// //     // إرجاع البيانات إلى الشاشة السابقة
// //     Get.back(result: _units);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text(
// //           "إضافة وحدات للصنف",
// //           style: context.titleLarge?.copyWith(fontWeight: FontWeight.bold),
// //         ),
// //         centerTitle: true,
// //         backgroundColor: context.primaryColor.withOpacity(0.05),
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: Icon(Icons.arrow_back, color: context.primaryColor),
// //           onPressed: () => Get.back(),
// //         ),
// //       ),
// //       body: Column(
// //         children: [
// //           // رأس المعلومات
// //           Container(
// //             padding: const EdgeInsets.all(16),
// //             decoration: BoxDecoration(
// //               color: context.primaryColor.withOpacity(0.05),
// //               border: Border(
// //                 bottom: BorderSide(
// //                   color: context.outlineColor.withOpacity(0.2),
// //                 ),
// //               ),
// //             ),
// //             child: Row(
// //               children: [
// //                 Container(
// //                   padding: const EdgeInsets.all(8),
// //                   decoration: BoxDecoration(
// //                     color: context.primaryColor.withOpacity(0.1),
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                   child: Icon(
// //                     Icons.inventory_2_outlined,
// //                     color: context.primaryColor,
// //                     size: 24,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         widget.item.name,
// //                         style: context.bodyLarge?.copyWith(
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                       ),
// //                       Text(
// //                         "كود: ${widget.item.itemCode}",
// //                         style: context.bodySmall?.copyWith(
// //                           color: context.textSecondary,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),

// //           // قائمة الوحدات
// //           Expanded(
// //             child: SingleChildScrollView(
// //               padding: const EdgeInsets.all(16),
// //               child: Column(
// //                 children: [
// //                   // عنوان القسم
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       Text(
// //                         "وحدات الصنف",
// //                         style: context.titleMedium?.copyWith(
// //                           fontWeight: FontWeight.bold,
// //                           color: context.primaryColor,
// //                         ),
// //                       ),
// //                       Text(
// //                         "عدد الوحدات: ${_units.length}",
// //                         style: context.bodySmall?.copyWith(
// //                           color: context.textSecondary,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 16),

// //                   // قائمة الوحدات
// //                   ListView.separated(
// //                     shrinkWrap: true,
// //                     physics: const NeverScrollableScrollPhysics(),
// //                     itemCount: _units.length,
// //                     separatorBuilder:
// //                         (context, index) => const SizedBox(height: 16),
// //                     itemBuilder: (context, index) {
// //                       return _buildUnitCard(index, _units[index]);
// //                     },
// //                   ),

// //                   const SizedBox(height: 20),

// //                   // زر إضافة وحدة جديدة
// //                   DSButton(
// //                     variant: DSButtonVariant.outlined,
// //                     onPressed: _addNewUnit,
// //                     label: "إضافة وحدة جديدة",
// //                     icon: Icons.add,
// //                   ),

// //                   const SizedBox(height: 32),
// //                 ],
// //               ),
// //             ),
// //           ),

// //           // أزرار الحفظ
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: DSButton(
// //                   variant: DSButtonVariant.secondary,
// //                   onPressed: () => Get.back(),
// //                   label: "إلغاء",
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: DSButton(
// //                   onPressed: _saveUnits,
// //                   label: "حفظ الوحدات",
// //                   icon: Icons.save,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildUnitCard(int index, ItemUnitEntity unit) {
// //     final unitInfo = _unitOptions.firstWhere(
// //       (opt) => opt['id'] == unit.itemUnitId,
// //       orElse: () => _unitOptions.first,
// //     );

// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: context.onBackground,
// //         borderRadius: BorderRadius.circular(12),
// //         border: Border.all(color: context.outlineColor.withOpacity(0.2)),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // رأس البطاقة
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               Text(
// //                 "الوحدة ${index + 1}",
// //                 style: context.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
// //               ),
// //               if (_units.length > 1)
// //                 IconButton(
// //                   onPressed: () => _removeUnit(index),
// //                   icon: Icon(
// //                     Icons.delete_outline,
// //                     color: context.errorColor,
// //                     size: 20,
// //                   ),
// //                   padding: EdgeInsets.zero,
// //                   constraints: const BoxConstraints(),
// //                 ),
// //             ],
// //           ),
// //           const SizedBox(height: 16),

// //           // نوع الوحدة وعامل التحويل
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: CustomDropdown<int>(
// //                   items: _unitOptions.map((opt) => opt['id'] as int).toList(),
// //                   value: unit.itemUnitId,
// //                   onChanged: (value) {
// //                     final selectedUnit = _unitOptions.firstWhere(
// //                       (opt) => opt['id'] == value,
// //                     );
// //                     _updateUnit(
// //                       index,
// //                       unit.copyWith(
// //                         itemUnitId: value!,
// //                         unitFactor: selectedUnit['factor'] as int,
// //                       ),
// //                     );
// //                   },
// //                   itemBuilder: (item) {
// //                     final option = _unitOptions.firstWhere(
// //                       (opt) => opt['id'] == item,
// //                     );
// //                     return option['name'] as String;
// //                   },
// //                   title: 'نوع الوحدة',
// //                   hint: 'اختر نوع الوحدة',
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: DSInputField(
// //                   title: 'عامل التحويل',
// //                   hint: '1',
// //                   initialValue: unit.unitFactor?.toString() ?? '1',
// //                   onChanged: (value) {
// //                     _updateUnit(
// //                       index,
// //                       unit.copyWith(unitFactor: int.tryParse(value) ?? 1),
// //                     );
// //                   },
// //                   type: DSInputType.number,
// //                   enabled: false, // غير قابل للتعديل لأنه يعتمد على نوع الوحدة
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 12),

// //           // الأسعار
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: DSInputField(
// //                   title: 'سعر البيع *',
// //                   hint: '0',
// //                   initialValue: unit.retailPrice.toString(),
// //                   onChanged: (value) {
// //                     _updateUnit(
// //                       index,
// //                       unit.copyWith(retailPrice: int.tryParse(value) ?? 0),
// //                     );
// //                   },
// //                   type: DSInputType.number,
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: DSInputField(
// //                   title: 'سعر الجملة *',
// //                   hint: '0',
// //                   initialValue: unit.wholeSaleprice.toString(),
// //                   onChanged: (value) {
// //                     _updateUnit(
// //                       index,
// //                       unit.copyWith(wholeSaleprice: int.tryParse(value) ?? 0),
// //                     );
// //                   },
// //                   type: DSInputType.number,
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 12),

// //           // التكلفة والسعر الخاص
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: DSInputField(
// //                   title: 'التكلفة الأولية',
// //                   hint: '0',
// //                   initialValue: unit.intialCost.toString(),
// //                   onChanged: (value) {
// //                     _updateUnit(
// //                       index,
// //                       unit.copyWith(intialCost: int.tryParse(value) ?? 0),
// //                     );
// //                   },
// //                   type: DSInputType.number,
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: DSInputField(
// //                   title: 'سعر خاص',
// //                   hint: '0',
// //                   initialValue: unit.spacialPrice?.toString() ?? '0',
// //                   onChanged: (value) {
// //                     _updateUnit(
// //                       index,
// //                       unit.copyWith(spacialPrice: int.tryParse(value)),
// //                     );
// //                   },
// //                   type: DSInputType.number,
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 12),

// //           // الخصم والباركود
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: DSInputField(
// //                   title: 'الخصم %',
// //                   hint: '0',
// //                   initialValue: unit.itemDiscount.toString(),
// //                   onChanged: (value) {
// //                     _updateUnit(
// //                       index,
// //                       unit.copyWith(itemDiscount: int.tryParse(value) ?? 0),
// //                     );
// //                   },
// //                   type: DSInputType.number,
// //                 ),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: DSInputField(
// //                   title: 'باركود الوحدة',
// //                   hint: 'أدخل الباركود',
// //                   initialValue: unit.unitBarcode,
// //                   onChanged: (value) {
// //                     _updateUnit(index, unit.copyWith(unitBarcode: value));
// //                   },
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 12),

// //           // الخيارات
// //           Row(
// //             children: [
// //               Expanded(
// //                 child: LabeledCheckbox(
// //                   value: unit.unitBuy ?? true,
// //                   label: 'مسموح بالشراء',
// //                   onChanged: (val) {
// //                     _updateUnit(index, unit.copyWith(unitBuy: val ?? true));
// //                   },
// //                 ),
// //               ),
// //               Expanded(
// //                 child: LabeledCheckbox(
// //                   value: unit.unitSale ?? true,
// //                   label: 'مسموح بالبيع',
// //                   onChanged: (val) {
// //                     _updateUnit(index, unit.copyWith(unitSale: val ?? true));
// //                   },
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 8),

// //           Row(
// //             children: [
// //               Expanded(
// //                 child: LabeledCheckbox(
// //                   value: unit.unitStop ?? false,
// //                   label: 'إيقاف الوحدة',
// //                   onChanged: (val) {
// //                     _updateUnit(index, unit.copyWith(unitStop: val ?? false));
// //                   },
// //                 ),
// //               ),
// //               Expanded(
// //                 child: LabeledCheckbox(
// //                   value: unit.stopBarcode ?? false,
// //                   label: 'إيقاف الباركود',
// //                   onChanged: (val) {
// //                     _updateUnit(
// //                       index,
// //                       unit.copyWith(stopBarcode: val ?? false),
// //                     );
// //                   },
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
