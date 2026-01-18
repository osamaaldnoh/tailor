import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';

class ItemWithUnits {
  final ItemEntity item;
  final List<ItemUnitEntity> units;

  const ItemWithUnits({required this.item, required this.units});
}

// import 'dart:typed_data';
// import 'package:equatable/equatable.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';

// class ItemWithUnitsEntity extends Equatable {
//   final ItemEntity item;
//   final List<ItemUnitEntity> units;

//   const ItemWithUnitsEntity({
//     required this.item,
//     required this.units,
//   });

//   // منشئ لإنشاء صنف جديد مع وحدة قياس افتراضية
//   factory ItemWithUnitsEntity.createNew({
//     int? itemId,
//     required int itemGroupId,
//     required int itemCode,
//     required String name,
//     String? enName,
//     int? type,
//     int? itemLimit,
//     Uint8List? itemImage,
//     bool? isExpire,
//     int? notifyBefore,
//     bool? hasTax,
//     double? taxRate,
//     bool? isStopped,
//     String? stopDate,
//     String? itemDescription,
//     String? itemCompany,
//     bool? hasAlternated,
//     String? itemBarcode,
//     required String createdAt,
//     int? createdBy,
    
//     // معلمات وحدة القياس الافتراضية
//     int? unitId,
//     required int itemUnitId,
//     int? unitFactor,
//     required int wholeordersprice,
//     required int retailPrice,
//     int? spacialPrice,
//     required int intialCost,
//     required int itemDiscount,
//     required String unitBarcode,
//     bool? stopBarcode,
//     bool? unitBuy,
//     bool? unitorders,
//     bool? unitStop,
//   }) {
//     final itemEntity = ItemEntity(
//       id: itemId,
//       itemGroupId: itemGroupId,
//       itemCode: itemCode,
//       name: name,
//       enName: enName,
//       type: type,
//       itemLimit: itemLimit,
//       itemImage: itemImage,
//       isExpire: isExpire,
//       notifyBefore: notifyBefore,
//       hasTax: hasTax,
//       taxRate: taxRate,
//       isStopped: isStopped,
//       stopDate: stopDate,
//       itemDescription: itemDescription,
//       itemCompany: itemCompany,
//       hasAlternated: hasAlternated,
//       itemBarcode: itemBarcode,
//       createdAt: createdAt,
//       createdBy: createdBy,
//     );

//     final defaultUnit = ItemUnitEntity(
//       id: unitId,
//       itemId: itemId ?? 0,
//       itemUnitId: itemUnitId,
//       unitFactor: unitFactor ?? 1,
//       wholeordersprice: wholeordersprice,
//       retailPrice: retailPrice,
//       spacialPrice: spacialPrice,
//       intialCost: intialCost,
//       itemDiscount: itemDiscount,
//       unitBarcode: unitBarcode,
//       stopBarcode: stopBarcode ?? false,
//       unitBuy: unitBuy ?? true,
//       unitorders: unitorders ?? true,
//       unitStop: unitStop ?? false,
//       createdAt: createdAt,
//       createdBy: createdBy,
//     );

//     return ItemWithUnitsEntity(
//       item: itemEntity,
//       units: [defaultUnit],
//     );
//   }

//   // منشئ فارغ
//   factory ItemWithUnitsEntity.empty() {
//     return ItemWithUnitsEntity(
//       item: ItemEntity.empty(),
//       units: [ItemUnitEntity.empty()],
//     );
//   }

//   // منشئ من كائنات موجودة
//   factory ItemWithUnitsEntity.fromExisting({
//     required ItemEntity item,
//     List<ItemUnitEntity>? units,
//   }) {
//     return ItemWithUnitsEntity(
//       item: item,
//       units: units ?? [],
//     );
//   }

//   // نسخ مع إمكانية التعديل
//   ItemWithUnitsEntity copyWith({
//     ItemEntity? item,
//     List<ItemUnitEntity>? units,
//   }) {
//     return ItemWithUnitsEntity(
//       item: item ?? this.item,
//       units: units ?? this.units,
//     );
//   }

//   // تحديث بيانات الصنف
//   ItemWithUnitsEntity updateItem(ItemEntity updatedItem) {
//     return copyWith(item: updatedItem);
//   }

//   // إضافة وحدة قياس جديدة
//   ItemWithUnitsEntity addUnit(ItemUnitEntity unit) {
//     final updatedUnits = List<ItemUnitEntity>.from(units);
//     // تحديث itemId في الوحدة ليطابق id الصنف
//     final updatedUnit = unit.copyWith(itemId: item.id ?? unit.itemId);
//     updatedUnits.add(updatedUnit);
//     return copyWith(units: updatedUnits);
//   }

//   // إضافة multiple units
//   ItemWithUnitsEntity addUnits(List<ItemUnitEntity> newUnits) {
//     final updatedUnits = List<ItemUnitEntity>.from(units);
//     for (var unit in newUnits) {
//       final updatedUnit = unit.copyWith(itemId: item.id ?? unit.itemId);
//       updatedUnits.add(updatedUnit);
//     }
//     return copyWith(units: updatedUnits);
//   }

//   // إزالة وحدة قياس
//   ItemWithUnitsEntity removeUnit(ItemUnitEntity unit) {
//     final updatedUnits = List<ItemUnitEntity>.from(units);
//     updatedUnits.remove(unit);
//     return copyWith(units: updatedUnits);
//   }

//   // تحديث وحدة قياس موجودة
//   ItemWithUnitsEntity updateUnit(ItemUnitEntity oldUnit, ItemUnitEntity newUnit) {
//     final updatedUnits = List<ItemUnitEntity>.from(units);
//     final index = updatedUnits.indexWhere((u) => u.id == oldUnit.id);
//     if (index != -1) {
//       updatedUnits[index] = newUnit.copyWith(itemId: item.id ?? newUnit.itemId);
//     }
//     return copyWith(units: updatedUnits);
//   }

//   // الحصول على وحدة القياس الرئيسية (الأولى)
//   ItemUnitEntity? get primaryUnit {
//     if (units.isEmpty) return null;
//     return units.first;
//   }

//   // الحصول على وحدات البيع
//   List<ItemUnitEntity> get ordersUnits {
//     return units.where((unit) => unit.unitorders != false).toList();
//   }

//   // الحصول على وحدات الشراء
//   List<ItemUnitEntity> get purchaseUnits {
//     return units.where((unit) => unit.unitBuy != false).toList();
//   }

//   // التحقق مما إذا كان الصنف يحتوي على وحدات
//   bool get hasUnits => units.isNotEmpty;

//   // عدد وحدات القياس
//   int get unitsCount => units.length;

//   // الحصول على أصغر سعر بيع
//   int get minRetailPrice {
//     if (units.isEmpty) return 0;
//     return units.map((unit) => unit.retailPrice).reduce((a, b) => a < b ? a : b);
//   }

//   // الحصول على أكبر سعر بيع
//   int get maxRetailPrice {
//     if (units.isEmpty) return 0;
//     return units.map((unit) => unit.retailPrice).reduce((a, b) => a > b ? a : b);
//   }

//   // التحقق من صحة البيانات
//   bool validate() {
//     // التحقق من بيانات الصنف الأساسية
//     if (item.itemGroupId <= 0) return false;
//     if (item.itemCode <= 0) return false;
//     if (item.name.isEmpty) return false;
    
//     // التحقق من وجود وحدة قياس على الأقل
//     if (units.isEmpty) return false;
    
//     // التحقق من صحة وحدات القياس
//     for (final unit in units) {
//       if (unit.wholeordersprice <= 0) return false;
//       if (unit.retailPrice <= 0) return false;
//       if (unit.intialCost <= 0) return false;
//       if (unit.unitBarcode.isEmpty) return false;
//     }
    
//     return true;
//   }

//   // تحويل إلى Map لإرسال للخادم
//   Map<String, dynamic> toApiMap() {
//     return {
//       'item': {
//         'id': item.id,
//         'item_group_id': item.itemGroupId,
//         'item_code': item.itemCode,
//         'name': item.name,
//         'en_name': item.enName,
//         'type': item.type,
//         'item_limit': item.itemLimit,
//         'item_image': item.itemImage,
//         'is_expire': item.isExpire,
//         'notify_before': item.notifyBefore,
//         'has_tax': item.hasTax,
//         'tax_rate': item.taxRate,
//         'is_stopped': item.isStopped,
//         'stop_date': item.stopDate,
//         'item_description': item.itemDescription,
//         'item_company': item.itemCompany,
//         'has_alternated': item.hasAlternated,
//         'item_barcode': item.itemBarcode,
//         'created_at': item.createdAt,
//         'created_by': item.createdBy,
//       },
//       'units': units.map((unit) => {
//         'id': unit.id,
//         'item_id': unit.itemId,
//         'item_unit_id': unit.itemUnitId,
//         'unit_factor': unit.unitFactor,
//         'whole_ordersprice': unit.wholeordersprice,
//         'retail_price': unit.retailPrice,
//         'spacial_price': unit.spacialPrice,
//         'intial_cost': unit.intialCost,
//         'item_discount': unit.itemDiscount,
//         'unit_barcode': unit.unitBarcode,
//         'stop_barcode': unit.stopBarcode,
//         'unit_buy': unit.unitBuy,
//         'unit_orders': unit.unitorders,
//         'unit_stop': unit.unitStop,
//         'created_at': unit.createdAt,
//         'created_by': unit.createdBy,
//       }).toList(),
//     };
//   }

//   @override
//   List<Object?> get props => [item, units];

//   @override
//   String toString() => 'ItemWithUnitsEntity(item: $item, units: $units)';
// }