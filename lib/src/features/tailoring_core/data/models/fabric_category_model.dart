import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabric_category_entity.dart';

part 'fabric_category_model.g.dart';

@JsonSerializable()
class FabricCategoryModel extends FabricCategoryEntity {
  const FabricCategoryModel({
    super.id,
    required super.name,
    super.note,
    required super.createdAt,
    required super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory FabricCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$FabricCategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$FabricCategoryModelToJson(this);

  factory FabricCategoryModel.fromEntity(FabricCategoryEntity entity) {
    return FabricCategoryModel(
      id: entity.id,
      name: entity.name,
      note: entity.note,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
    );
  }

  FabricCategoryTableCompanion toCompanion() {
    return FabricCategoryTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      name: Value(name),
      note: Value(note),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
      isDeleted: Value(isDeleted ?? false),
    );
  }

  factory FabricCategoryModel.fromData(
    int id,
    String name,
    String? note,
    String createdAt,
    int createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
    bool isDeleted,
  ) {
    return FabricCategoryModel(
      id: id,
      name: name,
      note: note,
      createdAt: createdAt,
      createdBy: createdBy,
      updatedAt: updatedAt,
      updatedBy: updatedBy,
      deletedAt: deletedAt,
      isDeleted: isDeleted,
    );
  }
}
