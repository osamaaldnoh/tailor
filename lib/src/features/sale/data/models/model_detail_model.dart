import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/sale/domain/entities/model_detail_entity.dart';

part 'model_detail_model.g.dart';

@JsonSerializable()
class ModelDetailModel extends ModelDetailEntity {
  const ModelDetailModel({
    super.id,
    required super.billId,
    required super.itemId,
    required super.createdAt,
    super.updatedAt,
    required super.modelId,
  });

  factory ModelDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ModelDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$ModelDetailModelToJson(this);

  factory ModelDetailModel.fromEntity(ModelDetailEntity entity) {
    return ModelDetailModel(
      id: entity.id,
      billId: entity.billId,
      itemId: entity.itemId,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      modelId: entity.modelId,
    );
  }

  // ModelDetailTableCompanion toCompanion() {
  //   return ModelDetailTableCompanion(
  //     id: id == null ? const Value.absent() : Value(id!),
  //     billId: Value(billId),
  //     itemId: Value(itemId),
  //     createdAt: Value(createdAt),
  //     updatedAt: Value(updatedAt),
  //     modelId: Value(modelId),
  //   );
  // }
}
