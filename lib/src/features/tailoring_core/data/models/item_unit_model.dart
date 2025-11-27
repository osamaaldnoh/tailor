import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
import '../../../../core/services/db/app_db.dart';

part 'item_unit_model.g.dart';

@JsonSerializable()
class ItemUnitModel extends ItemUnitEntity {
  ItemUnitModel({
    super.id,
    required super.itemId,
    required super.itemUnitId,
    super.unitFactor,
    required super.wholeSaleprice,
    required super.retailPrice,
    super.spacialPrice,
    required super.intialCost,
    required super.itemDiscount,
    required super.unitBarcode,
    super.stopBarcode,
    super.unitBuy,
    super.unitSale,
    super.unitStop,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory ItemUnitModel.fromJson(Map<String, dynamic> json) =>
      _$ItemUnitModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemUnitModelToJson(this);

  factory ItemUnitModel.fromEntity(ItemUnitEntity entity) {
    return ItemUnitModel(
      id: entity.id,
      itemId: entity.itemId,
      itemUnitId: entity.itemUnitId,
      unitFactor: entity.unitFactor,
      wholeSaleprice: entity.wholeSaleprice,
      retailPrice: entity.retailPrice,
      spacialPrice: entity.spacialPrice,
      intialCost: entity.intialCost,
      itemDiscount: entity.itemDiscount,
      unitBarcode: entity.unitBarcode,
      stopBarcode: entity.stopBarcode,
      unitBuy: entity.unitBuy,
      unitSale: entity.unitSale,
      unitStop: entity.unitStop,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
    );
  }

  ItemUnitModel copyWith({
    int? id,
    int? itemId,
    int? itemUnitId,
    int? unitFactor,
    int? wholeSaleprice,
    int? retailPrice,
    int? spacialPrice,
    int? intialCost,
    int? itemDiscount,
    String? unitBarcode,
    bool? stopBarcode,
    bool? unitBuy,
    bool? unitSale,
    bool? unitStop,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
    bool? isDeleted,
  }) {
    return ItemUnitModel(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      itemUnitId: itemUnitId ?? this.itemUnitId,
      unitFactor: unitFactor ?? this.unitFactor,
      wholeSaleprice: wholeSaleprice ?? this.wholeSaleprice,
      retailPrice: retailPrice ?? this.retailPrice,
      spacialPrice: spacialPrice ?? this.spacialPrice,
      intialCost: intialCost ?? this.intialCost,
      itemDiscount: itemDiscount ?? this.itemDiscount,
      unitBarcode: unitBarcode ?? this.unitBarcode,
      stopBarcode: stopBarcode ?? this.stopBarcode,
      unitBuy: unitBuy ?? this.unitBuy,
      unitSale: unitSale ?? this.unitSale,
      unitStop: unitStop ?? this.unitStop,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  ItemUnitTableCompanion toCompanion() {
    return ItemUnitTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      itemId: Value(itemId),
      itemUnitId: Value(itemUnitId),
      unitFactor: Value(unitFactor ?? 1),
      wholeSaleprice: Value(wholeSaleprice),
      retailPrice: Value(retailPrice),
      spacialPrice: Value(spacialPrice ?? 0),
      intialCost: Value(intialCost),
      itemDiscount: Value(itemDiscount),
      unitBarcode: Value(unitBarcode),
      stopBarcode: Value(stopBarcode ?? false),
      unitBuy: Value(unitBuy ?? false),
      unitSale: Value(unitSale ?? false),
      unitStop: Value(unitStop ?? false),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
      isDeleted: Value(isDeleted ?? false),
    );
  }
}
