import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/core/utils/image_convert.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';

part 'item_model.g.dart';

@JsonSerializable()
class ItemModel extends ItemEntity {
  const ItemModel({
    super.id,
    required super.itemGroupId,
    required super.itemCode,
    required super.name,
    super.enName,
    required super.type,
    required super.itemLimit,
    super.itemImage,
    required super.isExpire,
    required super.notifyBefore,
    required super.hasTax,
    required super.taxRate,
    required super.isStopped,
    required super.stopDate,
    required super.itemDescription,
    super.itemCompany,
    required super.hasAlternated,
    required super.itemBarcode,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory ItemModel.fromJson(Map<String, dynamic> json) =>
      _$ItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemModelToJson(this);

  factory ItemModel.fromEntity(ItemEntity entity) {
    return ItemModel(
      id: entity.id,
      itemGroupId: entity.itemGroupId,
      itemCode: entity.itemCode,
      name: entity.name,
      enName: entity.enName,
      type: entity.type,
      itemLimit: entity.itemLimit,
      itemImage: entity.itemImage,
      isExpire: entity.isExpire,
      notifyBefore: entity.notifyBefore,
      hasTax: entity.hasTax,
      taxRate: entity.taxRate,
      isStopped: entity.isStopped,
      stopDate: entity.stopDate,
      itemDescription: entity.itemDescription,
      itemCompany: entity.itemCompany,
      hasAlternated: entity.hasAlternated,
      itemBarcode: entity.itemBarcode,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
    );
  }

  ItemTableCompanion toCompanion() {
    return ItemTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      itemGroupId: Value(itemGroupId),
      itemCode: Value(itemCode),
      name: Value(name),
      enName: Value(enName),
      type: Value(type ?? -1),
      itemLimit: Value(itemLimit ?? -1),
      itemImage: Value(itemImage),
      isExpire: Value(isExpire ?? false),
      notifyBefore: Value(notifyBefore ?? -1),
      hasTax: Value(hasTax ?? false),
      taxRate: Value(taxRate ?? -1),
      isStopped: Value(isStopped ?? false),
      stopDate: Value(stopDate ?? ""),
      itemDescription: Value(itemDescription ?? ""),
      itemCompany: Value(itemCompany),
      hasAlternated: Value(hasAlternated ?? false),
      itemBarcode: Value(itemBarcode ?? ""),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
      isDeleted: Value(isDeleted ?? false),
    );
  }
}
