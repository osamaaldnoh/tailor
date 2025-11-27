import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';

part 'sewing_option_model.g.dart';

@JsonSerializable()
class SewingOptionModel extends SewingOptionEntity {
  const SewingOptionModel({
    super.id,
    required super.optionName,
    super.notes,
    required super.status,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory SewingOptionModel.fromJson(Map<String, dynamic> json) =>
      _$SewingOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$SewingOptionModelToJson(this);

  factory SewingOptionModel.fromEntity(SewingOptionEntity entity) {
    return SewingOptionModel(
      id: entity.id,
      optionName: entity.optionName,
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

  SewingOptionTableCompanion toCompanion() {
    return SewingOptionTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      optionName: Value(optionName),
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
