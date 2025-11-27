import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/core/utils/image_convert.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

part 'model_category_model.g.dart';

@JsonSerializable()
class ModelCategoryModel extends ModelCategoryEntity {
  const ModelCategoryModel({
    super.id,
    required super.mcName,
    super.notes,
    required super.status,
    super.description,
    super.mcImage,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
    super.isFeatured,
  });

  factory ModelCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ModelCategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$ModelCategoryModelToJson(this);

  factory ModelCategoryModel.fromEntity(ModelCategoryEntity entity) {
    return ModelCategoryModel(
      id: entity.id,
      mcName: entity.mcName,
      notes: entity.notes,
      status: entity.status,
      description: entity.description,
      mcImage: entity.mcImage,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
      isFeatured: entity.isFeatured,
    );
  }

  ModelCategoryTableCompanion toCompanion() {
    return ModelCategoryTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      mcName: Value(mcName),
      notes: Value(notes),
      status: Value(status),
      description: Value(description),
      mcImage: Value(mcImage),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
      isDeleted: Value(isDeleted ?? false),
      isFeatured: Value(isFeatured ?? false),
    );
  }
}
