import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/utils/currency_formatter.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class ItemUnitsExpandedSection extends StatefulWidget {
  final List<ItemUnitEntity> units;
  final Function(int) onRemoveUnit;
  final Function(int, ItemUnitEntity) onUpdateUnit;
  final VoidCallback onAddUnit;
  final VoidCallback? onEditUnit;

  const ItemUnitsExpandedSection({
    Key? key,
    required this.units,
    required this.onRemoveUnit,
    required this.onUpdateUnit,
    required this.onAddUnit,
    this.onEditUnit,
  }) : super(key: key);

  @override
  _ItemUnitsExpandedSectionState createState() =>
      _ItemUnitsExpandedSectionState();
}

class _ItemUnitsExpandedSectionState extends State<ItemUnitsExpandedSection> {
  final ItemController _itemsController = Get.find();
  final UnitGuidesController _unitController = Get.find();

  // متغيرات لتتبع حالة التوسيع والسعر المحدد
  final Map<int, bool> _expandedStates = {};
  final Map<int, int> _selectedPriceTypes = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Section
        Row(
          children: [
            Icon(Icons.ac_unit_outlined, color: context.primaryColor),
            const SizedBox(width: 12),
            Expanded(child: Text("الوحدات", style: context.titleMedium)),
            GestureDetector(
              onTap: widget.onAddUnit,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: FaIcon(
                        FontAwesomeIcons.add,
                        color: context.primaryColor,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 7),
                    CustomTextWidget(
                      text: "إضافة",
                      style: context.bodyLarge!.apply(
                        color: context.primaryColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Units List
        if (widget.units.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: Text(
                "لا توجد وحدات مضافة",
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          )
        else
          ListView.separated(
            itemCount: widget.units.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder:
                (context, index) => ExpandableUnitWidget(
                  index: index,
                  unit: widget.units[index],
                  onRemove: () => widget.onRemoveUnit(index),
                  onUpdate:
                      (updatedUnit) => widget.onUpdateUnit(index, updatedUnit),
                  isExpanded: _expandedStates[index] ?? false,
                  onToggleExpand: () {
                    setState(() {
                      _expandedStates[index] =
                          !(_expandedStates[index] ?? false);
                    });
                  },
                  selectedPriceType: _selectedPriceTypes[index] ?? 1,
                  onPriceTypeChanged: (priceType) {
                    setState(() {
                      _selectedPriceTypes[index] = priceType;
                    });
                  },
                ),
            separatorBuilder: (context, index) => const SizedBox(height: 14),
          ),
      ],
    );
  }
}

class ExpandableUnitWidget extends StatelessWidget {
  final int index;
  final ItemUnitEntity unit;
  final VoidCallback onRemove;
  final Function(ItemUnitEntity) onUpdate;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final int selectedPriceType;
  final Function(int) onPriceTypeChanged;

  final UnitGuidesController _unitController = Get.find();

  ExpandableUnitWidget({
    Key? key,
    required this.index,
    required this.unit,
    required this.onRemove,
    required this.onUpdate,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.selectedPriceType,
    required this.onPriceTypeChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final unitInfo = _unitController.unitGuides.firstWhere(
      (opt) => opt.id == unit.itemUnitId,
      orElse: () => UnitGuideEntity.empty(),
    );

    return GestureDetector(
      onTap: onToggleExpand,
      child: Column(
        children: [
          // Header with unit name and actions
          Row(
            children: [
              // Title
              Expanded(
                child: CustomTextWidget(
                  text: "الوحدة ${index + 1} - ${unitInfo.unitName}",
                  style: context.headlineMedium,
                ),
              ),
              const SizedBox(width: 12),

              // Actions
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  // Delete Button
                  GestureDetector(
                    // onTap: () => showCupertinoModalPopup(
                    //   context: context,
                    //   builder: (_) => DeleteConfirmationDialog(
                    //     label: "هل أنت متأكد من حذف وحدة الصنف؟",
                    //     onTap: () async {
                    //       onRemove();
                    //     },
                    //   ),
                    // ),
                    child: CustomIconWidget(
                      icon: FontAwesomeIcons.trashCan,
                      color: context.errorColor,
                      size: 16,
                    ),
                  ),

                  // Expand/Collapse Button
                  CustomIconWidget(
                    icon:
                        isExpanded
                            ? FontAwesomeIcons.chevronUp
                            : FontAwesomeIcons.chevronDown,
                    color:
                        isExpanded
                            ? context.primaryColor
                            : context.textSecondary,
                    size: 15,
                  ),
                ],
              ),
            ],
          ),
          const DividerWidget(),

          // Expanded Content
          if (isExpanded) ...[
            Column(
              children: [
                const SizedBox(height: 16),

                // أزرار الأسعار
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
                              isSelected: selectedPriceType == 1,
                              onTap: () => onPriceTypeChanged(1),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: _buildPriceTypeButton(
                              number: 2,
                              title: 'سعر الجملة',
                              isSelected: selectedPriceType == 2,
                              onTap: () => onPriceTypeChanged(2),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: _buildPriceTypeButton(
                              number: 3,
                              title: 'سعر خاص',
                              isSelected: selectedPriceType == 3,
                              onTap: () => onPriceTypeChanged(3),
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
                            context,
                            selectedPriceType,
                            _getPriceTitle(selectedPriceType),
                            _getPriceValue(unit, selectedPriceType).toString(),
                            (value) {
                              _updatePrice(
                                unit,
                                selectedPriceType,
                                value,
                                onUpdate,
                              );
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
                                  _getPriceValue(
                                    unit,
                                    selectedPriceType,
                                  ).toString(),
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
                const SizedBox(height: 16),

                // معلومات الوحدة
                Column(
                  children: [
                    // Unit Barcode
                    Row(
                      children: [
                        UnitAttributeWidget(
                          label: "باركود الوحدة",
                          value: unit.unitBarcode ?? "غير محدد",
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        UnitAttributeWidget(
                          label: "العبوة",
                          value: unit.unitFactor?.toString() ?? "1",
                        ),
                        const SizedBox(width: 8),
                        UnitAttributeWidget(
                          label: "سعر الجملة",
                          value: CurrencyFormatter.format(
                            unit.wholeordersprice.toString(),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        UnitAttributeWidget(
                          label: "سعر التجزئة",
                          value: CurrencyFormatter.format(
                            unit.retailPrice.toString(),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        UnitAttributeWidget(
                          label: "التكلفة الأولية",
                          value: CurrencyFormatter.format(
                            unit.intialCost.toString(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        UnitAttributeWidget(
                          label: "الخصم",
                          value: unit.itemDiscount.toString(),
                        ),
                      ],
                    ),

                    // حالة الشراء والبيع
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // حالة الشراء
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color:
                                unit.unitBuy == true
                                    ? context.successColor.withOpacity(0.1)
                                    : context.errorColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color:
                                  unit.unitBuy == true
                                      ? context.successColor
                                      : context.errorColor,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                unit.unitBuy == true
                                    ? Icons.check_circle
                                    : Icons.cancel,
                                size: 14,
                                color:
                                    unit.unitBuy == true
                                        ? context.successColor
                                        : context.errorColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'شراء',
                                style: context.bodySmall?.copyWith(
                                  color:
                                      unit.unitBuy == true
                                          ? context.successColor
                                          : context.errorColor,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // حالة البيع
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color:
                                unit.unitorders == true
                                    ? context.successColor.withOpacity(0.1)
                                    : context.errorColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color:
                                  unit.unitorders == true
                                      ? context.successColor
                                      : context.errorColor,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                unit.unitorders == true
                                    ? Icons.check_circle
                                    : Icons.cancel,
                                size: 14,
                                color:
                                    unit.unitorders == true
                                        ? context.successColor
                                        : context.errorColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'بيع',
                                style: context.bodySmall?.copyWith(
                                  color:
                                      unit.unitorders == true
                                          ? context.successColor
                                          : context.errorColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ],
      ),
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
          color:
              isSelected
                  ? Get.context!.primaryColor
                  : Get.context!.onBackground,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color:
                isSelected
                    ? Get.context!.primaryColor
                    : Get.context!.outlineColor.withOpacity(0.3),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$number',
              style: Get.context!.bodySmall?.copyWith(
                color: isSelected ? Colors.white : Get.context!.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: Get.context!.bodySmall?.copyWith(
                color: isSelected ? Colors.white : Get.context!.textSecondary,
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
    int priceType,
    String value,
    Function(ItemUnitEntity) onUpdate,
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

    onUpdate(updatedUnit);
  }

  void _showPriceDialog(
    BuildContext context,
    int number,
    String title,
    String currentValue,
    Function(String) onChanged,
  ) {
    TextEditingController controller = TextEditingController(
      text: currentValue,
    );

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('$number - $title'),
            content: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'أدخل السعر',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إلغاء'),
              ),
              TextButton(
                onPressed: () {
                  onChanged(controller.text);
                  Navigator.pop(context);
                },
                child: const Text('حفظ'),
              ),
            ],
          ),
    );
  }
}

class UnitAttributeWidget extends StatelessWidget {
  const UnitAttributeWidget({
    Key? key,
    required this.label,
    required this.value,
  }) : super(key: key);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: context.primaryColor.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: context.primaryColor.withOpacity(0.7),
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: context.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}






// // widgets/details_item/expanded_units_section_widget.dart
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/utils/currency_formatter.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// import 'package:tailoring/src/core/widgets/custom_text.dart';
// import 'package:tailoring/src/core/widgets/divider_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';
// class ItemUnitsExpandedSection extends StatefulWidget {
//   final List<ItemUnitEntity> units;
//   final Function(int) onRemoveUnit;
//   final Function(int, ItemUnitEntity) onUpdateUnit;
//   final ItemEntity item;

//   const ItemUnitsExpandedSection({
//     Key? key,
//     required this.units,
//     required this.onRemoveUnit,
//     required this.onUpdateUnit,
//     required this.item,
//   }) : super(key: key);

//   @override
//   _ItemUnitsExpandedSectionState createState() => _ItemUnitsExpandedSectionState();
// }

// class _ItemUnitsExpandedSectionState extends State<ItemUnitsExpandedSection> {
//   final ItemController _itemsController = Get.find();
//   final UnitGuidesController _unitController = Get.find();
  
//   // متغير محلي لتتبع نوع السعر المحدد لكل وحدة
//   final Map<int, int> _selectedPriceTypes = {};

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Header Section
//         Row(
//           children: [
//             Icon(Icons.ac_unit_outlined, color: context.primaryColor),
//             const SizedBox(width: 12),
//             Expanded(child: Text("الوحدات", style: context.titleMedium)),
//             GestureDetector(
//               onTap: () {
//                 // Get.bottomSheet(
//                 //   // backgroundColor: context.secondaryColor,
//                 //   isScrollControlled: true,
//                 //   AddItemUnitSheet(
//                 //     isDetails: true,
//                 //     itemEntity: widget.item,
//                 //   ),
//                 // );
//               },
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 10,
//                   vertical: 5,
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade200,
//                   borderRadius: BorderRadius.circular(7),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Center(
//                       child: FaIcon(
//                         FontAwesomeIcons.add,
//                         color: context.primaryColor,
//                         size: 20,
//                       ),
//                     ),
//                     const SizedBox(width: 7),
//                     CustomTextWidget(
//                       text: "إضافة",
//                       style: context.bodyLarge!.apply(
//                         color: context.primaryColor,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),

//         const SizedBox(height: 16),

//         // Units List
//         if (widget.units.isEmpty)
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             child: Center(
//               child: Text(
//                 "لا توجد وحدات مضافة",
//                 style: TextStyle(color: Colors.grey[600]),
//               ),
//             ),
//           )
//         else
//           ListView.separated(
//             itemCount: widget.units.length,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemBuilder: (context, index) => _buildExpandableUnitCard(
//               index: index,
//               unit: widget.units[index],
//             ),
//             separatorBuilder: (context, index) => const SizedBox(height: 14),
//           ),
//       ],
//     );
//   }

//   Widget _buildExpandableUnitCard({
//     required int index,
//     required ItemUnitEntity unit,
//   }) {
//     final unitInfo = _unitController.unitGuides.firstWhere(
//       (opt) => opt.id == unit.itemUnitId,
//       orElse: () => UnitGuideEntity.empty(),
//     );

//     // تهيئة نوع السعر الافتراضي إذا لم يكن موجوداً
//     _selectedPriceTypes.putIfAbsent(index, () => 1);
//     final selectedPriceType = _selectedPriceTypes[index]!;

//     final isExpanded = _itemsController.isUnitExpanded(unit.id ?? 0);

//     return GestureDetector(
//       onTap: () {
//         _itemsController.toggleUnitExpansion(unit.id ?? 0);
//       },
//       child: Column(
//         children: [
//           // Header with unit name and actions
//           Row(
//             children: [
//               // Title
//               Expanded(
//                 child: CustomTextWidget(
//                   text: "الوحدة ${index + 1} - ${unitInfo.unitName}",
//                   style: context.headlineMedium,
//                 ),
//               ),
//               const SizedBox(width: 12),

//               // Actions
//               Row(
//                 // mainAxisSize: MainAxisSize.min,
//                 spacing: 12,
//                 children: [
//                   // Edit Button
//                   GestureDetector(
//                     onTap: () {
//                       // Get.bottomSheet(
//                       //   backgroundColor: context.secondaryColor,
//                       //   isScrollControlled: true,
//                       //   AddItemUnitSheet(
//                       //     isEditing: true,
//                       //     isDetails: true,
//                       //     itemUnitEntity: unit,
//                       //     itemEntity: widget.item,
//                       //   ),
//                       // );
//                     },
//                     child: CustomIconWidget(
//                       icon: FontAwesomeIcons.edit,
//                       color: context.successColor,
//                       size: 16,
//                     ),
//                   ),

//                   // Delete Button
//                   GestureDetector(
//                     // onTap: () => showCupertinoModalPopup(
//                     //   context: context,
//                     //   builder: (_) =>
//                     //    DeleteConfirmationDialog(
//                     //     label: "هل أنت متأكد من حذف وحدة الصنف؟",
//                     //     onTap: () async {
//                     //       widget.onRemoveUnit(index);
//                     //     },
//                     //   ),
//                     // ),
//                     child: CustomIconWidget(
//                       icon: FontAwesomeIcons.trashCan,
//                       color: context.errorColor,
//                       size: 16,
//                     ),
//                   ),

//                   // Expand/Collapse Button
//                   CustomIconWidget(
//                     icon: isExpanded
//                         ? FontAwesomeIcons.chevronUp
//                         : FontAwesomeIcons.chevronDown,
//                     color: isExpanded
//                         ? context.primaryColor
//                         : context.textSecondary,
//                     size: 15,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           const DividerWidget(),

//           // Expanded Content
//           if (isExpanded) ...[
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 16),

//                 // الأزرار المرقمة للأسعار
//                 Row(
//                   children: [
//                     Expanded(
//                       flex: 2,
//                       child: Row(
//                         children: [
//                           Expanded(
//                             child: _buildPriceTypeButton(
//                               number: 1,
//                               title: 'سعر البيع',
//                               isSelected: selectedPriceType == 1,
//                               onTap: () {
//                                 setState(() {
//                                   _selectedPriceTypes[index] = 1;
//                                 });
//                               },
//                             ),
//                           ),
//                           const SizedBox(width: 4),
//                           Expanded(
//                             child: _buildPriceTypeButton(
//                               number: 2,
//                               title: 'سعر الجملة',
//                               isSelected: selectedPriceType == 2,
//                               onTap: () {
//                                 setState(() {
//                                   _selectedPriceTypes[index] = 2;
//                                 });
//                               },
//                             ),
//                           ),
//                           const SizedBox(width: 4),
//                           Expanded(
//                             child: _buildPriceTypeButton(
//                               number: 3,
//                               title: 'سعر خاص',
//                               isSelected: selectedPriceType == 3,
//                               onTap: () {
//                                 setState(() {
//                                   _selectedPriceTypes[index] = 3;
//                                 });
//                               },
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       flex: 1,
//                       child: GestureDetector(
//                         onTap: () {
//                           _showPriceDialog(
//                             selectedPriceType,
//                             _getPriceTitle(selectedPriceType),
//                             _getPriceValue(unit, selectedPriceType).toString(),
//                             (value) {
//                               _updatePrice(unit, index, selectedPriceType, value);
//                             },
//                           );
//                         },
//                         child: Container(
//                           height: 60,
//                           decoration: BoxDecoration(
//                             color: context.primaryColor.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(8),
//                             border: Border.all(
//                               color: context.primaryColor.withOpacity(0.3),
//                               width: 2,
//                             ),
//                           ),
//                           child: Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Text(
//                                   CurrencyFormatter.format(
//                                     _getPriceValue(unit, selectedPriceType).toString(),
//                                   ),
//                                   style: context.titleMedium?.copyWith(
//                                     fontWeight: FontWeight.bold,
//                                     color: context.primaryColor,
//                                   ),
//                                 ),
//                                 Text(
//                                   'ريال',
//                                   style: context.bodySmall?.copyWith(
//                                     color: context.primaryColor,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),

//                 // معلومات الوحدة
//                 Column(
//                   children: [
//                     // Unit Barcode
//                     Row(
//                       children: [
//                         UnitAttributeWidget(
//                           label: "باركورد الوحدة",
//                           value: unit.unitBarcode ?? "غير محدد",
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 8),

//                     Row(
//                       spacing: 10,
//                       children: [
//                         UnitAttributeWidget(
//                           label: "عامل التحويل",
//                           value: unit.unitFactor?.toString() ?? "1",
//                         ),
//                         UnitAttributeWidget(
//                           label: "التكلفة الأولية",
//                           value: CurrencyFormatter.format(
//                             unit.intialCost.toString(),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 8),

//                     Row(
//                       spacing: 10,
//                       children: [
//                         // حالة الشراء
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 8,
//                             vertical: 4,
//                           ),
//                           decoration: BoxDecoration(
//                             color: unit.unitBuy == true
//                                 ? context.successColor.withOpacity(0.1)
//                                 : context.errorColor.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(6),
//                             border: Border.all(
//                               color: unit.unitBuy == true
//                                   ? context.successColor
//                                   : context.errorColor,
//                               width: 1,
//                             ),
//                           ),
//                           child: Row(
//                             // mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Icon(
//                                 unit.unitBuy == true
//                                     ? Icons.check_circle
//                                     : Icons.cancel,
//                                 size: 14,
//                                 color: unit.unitBuy == true
//                                     ? context.successColor
//                                     : context.errorColor,
//                               ),
//                               const SizedBox(width: 4),
//                               Text(
//                                 'شراء',
//                                 style: context.bodySmall?.copyWith(
//                                   color: unit.unitBuy == true
//                                       ? context.successColor
//                                       : context.errorColor,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         // حالة البيع
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 8,
//                             vertical: 4,
//                           ),
//                           decoration: BoxDecoration(
//                             color: unit.unitorders == true
//                                 ? context.successColor.withOpacity(0.1)
//                                 : context.errorColor.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(6),
//                             border: Border.all(
//                               color: unit.unitorders == true
//                                   ? context.successColor
//                                   : context.errorColor,
//                               width: 1,
//                             ),
//                           ),
//                           child: Row(
//                             // mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Icon(
//                                 unit.unitorders == true
//                                     ? Icons.check_circle
//                                     : Icons.cancel,
//                                 size: 14,
//                                 color: unit.unitorders == true
//                                     ? context.successColor
//                                     : context.errorColor,
//                               ),
//                               const SizedBox(width: 4),
//                               Text(
//                                 'بيع',
//                                 style: context.bodySmall?.copyWith(
//                                   color: unit.unitorders == true
//                                       ? context.successColor
//                                       : context.errorColor,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   Widget _buildPriceTypeButton({
//     required int number,
//     required String title,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
//         decoration: BoxDecoration(
//           color: isSelected ? context.primaryColor : context.onBackground,
//           borderRadius: BorderRadius.circular(6),
//           border: Border.all(
//             color: isSelected
//                 ? context.primaryColor
//                 : context.outlineColor.withOpacity(0.3),
//           ),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               '$number',
//               style: context.bodySmall?.copyWith(
//                 color: isSelected ? Colors.white : context.textPrimary,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 2),
//             Text(
//               title,
//               style: context.bodySmall?.copyWith(
//                 color: isSelected ? Colors.white : context.textSecondary,
//                 fontSize: 10,
//               ),
//               textAlign: TextAlign.center,
//               maxLines: 2,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   String _getPriceTitle(int priceType) {
//     switch (priceType) {
//       case 1:
//         return 'سعر البيع';
//       case 2:
//         return 'سعر الجملة';
//       case 3:
//         return 'سعر خاص';
//       default:
//         return 'سعر البيع';
//     }
//   }

//   int _getPriceValue(ItemUnitEntity unit, int priceType) {
//     switch (priceType) {
//       case 1:
//         return unit.retailPrice;
//       case 2:
//         return unit.wholeordersprice;
//       case 3:
//         return unit.spacialPrice ?? 0;
//       default:
//         return unit.retailPrice;
//     }
//   }

//   void _updatePrice(
//     ItemUnitEntity unit,
//     int index,
//     int priceType,
//     String value,
//   ) {
//     final intValue = int.tryParse(value) ?? 0;
//     ItemUnitEntity updatedUnit;

//     switch (priceType) {
//       case 1:
//         updatedUnit = unit.copyWith(retailPrice: intValue);
//         break;
//       case 2:
//         updatedUnit = unit.copyWith(wholeordersprice: intValue);
//         break;
//       case 3:
//         updatedUnit = unit.copyWith(spacialPrice: intValue);
//         break;
//       default:
//         updatedUnit = unit.copyWith(retailPrice: intValue);
//     }

//     widget.onUpdateUnit(index, updatedUnit);
//   }

//   void _showPriceDialog(
//     int number,
//     String title,
//     String currentValue,
//     Function(String) onChanged,
//   ) {
//     TextEditingController controller = TextEditingController(
//       text: currentValue,
//     );

//     Get.dialog(
//       AlertDialog(
//         title: Text('$number - $title'),
//         content: TextField(
//           controller: controller,
//           keyboardType: TextInputType.number,
//           decoration: InputDecoration(
//             hintText: 'أدخل السعر',
//             border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//           ),
//         ),
//         actions: [
//           TextButton(onPressed: () => Get.back(), child: const Text('إلغاء')),
//           TextButton(
//             onPressed: () {
//               onChanged(controller.text);
//               Get.back();
//             },
//             child: const Text('حفظ'),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class UnitAttributeWidget extends StatelessWidget {
//   final String label;
//   final String value;

//   const UnitAttributeWidget({
//     Key? key,
//     required this.label,
//     required this.value,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             style: context.bodySmall?.copyWith(
//               color: context.textSecondary,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             value,
//             style: context.bodyLarge?.copyWith(
//               fontWeight: FontWeight.bold,
//               color: context.textPrimary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // Widget المساعد لتنسيق الصفوف
// class Row extends StatelessWidget {
//   final List<Widget> children;
//   final double? spacing;
//   final MainAxisAlignment mainAxisAlignment;
//   final CrossAxisAlignment crossAxisAlignment;

//   const Row({
//     Key? key,
//     required this.children,
//     this.spacing = 0,
//     this.mainAxisAlignment = MainAxisAlignment.start,
//     this.crossAxisAlignment = CrossAxisAlignment.center,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     List<Widget> widgets = [];
//     for (int i = 0; i < children.length; i++) {
//       widgets.add(children[i]);
//       if (i < children.length - 1 && spacing! > 0) {
//         widgets.add(SizedBox(width: spacing));
//       }
//     }
//     return Flex(
//       direction: Axis.horizontal,
//       mainAxisAlignment: mainAxisAlignment,
//       crossAxisAlignment: crossAxisAlignment,
//       children: widgets,
//     );
//   }
// }