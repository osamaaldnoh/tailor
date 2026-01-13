import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';

part 'order_model_model.g.dart';

@JsonSerializable()
class OrderModelModel extends OrderModelEntity {
  const OrderModelModel({
    super.id,
    required super.billId,
    required super.itemId,
    required super.modelId,
    required super.createdAt,
    super.updatedAt,
  });

  factory OrderModelModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderModelModelToJson(this);

  factory OrderModelModel.fromEntity(OrderModelEntity entity) {
    return OrderModelModel(
      id: entity.id,
      billId: entity.billId,
      itemId: entity.itemId,
      modelId: entity.modelId,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  OrderModelTableCompanion toCompanion() {
    return OrderModelTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      billId: Value(billId),
      itemId: Value(itemId),
      modelId: Value(modelId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }
}
