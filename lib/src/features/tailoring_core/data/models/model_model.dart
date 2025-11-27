import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/core/utils/image_convert.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';

part 'model_model.g.dart';

@JsonSerializable()
class ModelModel extends ModelEntity {
  const ModelModel({
    super.id,
    required super.mcId,
    required super.modelName,
    super.modelProfile,
    super.modelOrdering,
    super.notes,
    required super.status,
    super.description,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
    super.videoUrl,
    super.isFeatured,
  });

  factory ModelModel.fromJson(Map<String, dynamic> json) =>
      _$ModelModelFromJson(json);

  Map<String, dynamic> toJson() => _$ModelModelToJson(this);

  factory ModelModel.fromEntity(ModelEntity entity) {
    return ModelModel(
      id: entity.id,
      mcId: entity.mcId,
      modelName: entity.modelName,
      modelProfile: entity.modelProfile,
      modelOrdering: entity.modelOrdering,
      notes: entity.notes,
      status: entity.status,
      description: entity.description,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
      videoUrl: entity.videoUrl,
      isFeatured: entity.isFeatured,
    );
  }

  ModelTableCompanion toCompanion() {
    return ModelTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      mcId: Value(mcId),
      modelName: Value(modelName),
      modelProfile: Value(modelProfile),
      modelOrdering: Value(modelOrdering),
      notes: Value(notes),
      status: Value(status),
      description: Value(description),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
      isDeleted: Value(isDeleted ?? false),
      videoUrl: Value(videoUrl),
      isFeatured: Value(isFeatured ?? false),
    );
  }
}
