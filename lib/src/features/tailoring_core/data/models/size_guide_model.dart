import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';

part 'size_guide_model.g.dart';

@JsonSerializable()
class SizeGuideModel extends SizeGuideEntity {
  const SizeGuideModel({
    super.id,
    required super.sizeName,
    super.notes,
    required super.status,
    super.sizeGroupId,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory SizeGuideModel.fromJson(Map<String, dynamic> json) =>
      _$SizeGuideModelFromJson(json);

  Map<String, dynamic> toJson() => _$SizeGuideModelToJson(this);

  factory SizeGuideModel.fromEntity(SizeGuideEntity entity) {
    return SizeGuideModel(
      id: entity.id,
      sizeName: entity.sizeName,
      notes: entity.notes,
      status: entity.status,
      sizeGroupId: entity.sizeGroupId,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
    );
  }

  SizeGuideTableCompanion toCompanion() {
    return SizeGuideTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      sizeName: Value(sizeName),
      notes: Value(notes),
      status: Value(status),
      sizeGroupId: Value(sizeGroupId),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
      isDeleted: Value(isDeleted ?? false),
    );
  }
}
