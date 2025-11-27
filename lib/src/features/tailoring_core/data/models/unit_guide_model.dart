import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';

part 'unit_guide_model.g.dart';

@JsonSerializable()
class UnitGuideModel extends UnitGuideEntity {
  const UnitGuideModel({
    super.id,
    required super.unitName,
    required super.status,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory UnitGuideModel.fromJson(Map<String, dynamic> json) =>
      _$UnitGuideModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnitGuideModelToJson(this);

  factory UnitGuideModel.fromEntity(UnitGuideEntity entity) {
    return UnitGuideModel(
      id: entity.id,
      unitName: entity.unitName,
      status: entity.status,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
    );
  }

  UnitGuideTableCompanion toCompanion() {
    return UnitGuideTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      unitName: Value(unitName),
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
