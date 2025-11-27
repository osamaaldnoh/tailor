import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';

part 'item_group_model.g.dart';

@JsonSerializable()
class ItemGroupModel extends ItemGroupEntity {
  const ItemGroupModel({
    super.id,
    super.code,
    required super.name,
    super.type,
    super.parent,
    required super.note,
    required super.status,
    required super.createdAt,
    super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory ItemGroupModel.fromJson(Map<String, dynamic> json) =>
      _$ItemGroupModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemGroupModelToJson(this);

  factory ItemGroupModel.fromEntity(ItemGroupEntity entity) {
    return ItemGroupModel(
      id: entity.id,
      code: entity.code,
      name: entity.name,
      type: entity.type,
      parent: entity.parent,
      note: entity.note,
      status: entity.status,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
    );
  }

  ItemGroupTableCompanion toCompanion() {
    return ItemGroupTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      code: Value(code),
      name: Value(name),
      type: Value(type),
      parent: Value(parent),
      note: Value(note),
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
