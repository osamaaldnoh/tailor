import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';

part 'items_types_model.g.dart';

@JsonSerializable()
class ItemsTypesModel extends ItemsTypesEntity {
  const ItemsTypesModel({
    super.id,
    required super.typyName,
    super.typeCode,
    super.typeDescription,
    super.status,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory ItemsTypesModel.fromJson(Map<String, dynamic> json) =>
      _$ItemsTypesModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemsTypesModelToJson(this);

  factory ItemsTypesModel.fromEntity(ItemsTypesEntity entity) {
    return ItemsTypesModel(
      id: entity.id,
      typyName: entity.typyName,
      typeCode: entity.typeCode,
      typeDescription: entity.typeDescription,
      status: entity.status,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
    );
  }

  ItemsTypesTableCompanion toCompanion() {
    return ItemsTypesTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      typyName: Value(typyName),
      typeCode: Value(typeCode),
      typeDescription: Value(typeDescription),
      status: Value(status ?? false),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
      isDeleted: Value(isDeleted ?? false),
    );
  }
}
