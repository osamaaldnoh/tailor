import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';

part 'order_option_model.g.dart';

@JsonSerializable()
class OrderOptionModel extends OrderOptionEntity {
  const OrderOptionModel({
    super.id,
    required super.billId,
    required super.itemId,
    required super.sewingOptionsId,
    required super.createdAt,
    super.updatedAt,
  });

  factory OrderOptionModel.fromJson(Map<String, dynamic> json) =>
      _$OrderOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderOptionModelToJson(this);

  factory OrderOptionModel.fromEntity(OrderOptionEntity entity) {
    return OrderOptionModel(
      id: entity.id,
      billId: entity.billId,
      itemId: entity.itemId,
      sewingOptionsId: entity.sewingOptionsId,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  OrderOptionTableCompanion toCompanion() {
    return OrderOptionTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      billId: Value(billId),
      itemId: Value(itemId),
      sewingOptionsId: Value(sewingOptionsId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }
}
