import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/clothing_type_entity.dart';

part 'clothing_type_model.g.dart';

@JsonSerializable()
class ClothingTypeModel extends ClothingTypeEntity {
  const ClothingTypeModel({
    super.id,
    required super.typeName,
    super.notes,
    required super.status,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory ClothingTypeModel.fromJson(Map<String, dynamic> json) =>
      _$ClothingTypeModelFromJson(json);

  Map<String, dynamic> toJson() => _$ClothingTypeModelToJson(this);

  factory ClothingTypeModel.fromEntity(ClothingTypeEntity entity) {
    return ClothingTypeModel(
      id: entity.id,
      typeName: entity.typeName,
      notes: entity.notes,
      status: entity.status,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
    );
  }

  ClothingTypeTableCompanion toCompanion() {
    return ClothingTypeTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      typeName: Value(typeName),
      notes: Value(notes),
      status: Value(status),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
      isDeleted: Value(isDeleted ?? false),
    );
  }
}
