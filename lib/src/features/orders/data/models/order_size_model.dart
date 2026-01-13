import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';

part 'order_size_model.g.dart';

@JsonSerializable()
class OrderSizeModel extends OrderSizeEntity {
  const OrderSizeModel({
    super.sizeDetailsId,
    required super.billId,
    required super.itemId,
    required super.sizeId,
    required super.sizeValue,
    required super.sizeGuideId,
    required super.createdAt,
    required super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
  });

  factory OrderSizeModel.fromJson(Map<String, dynamic> json) =>
      _$OrderSizeModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderSizeModelToJson(this);

  factory OrderSizeModel.fromEntity(OrderSizeEntity entity) {
    return OrderSizeModel(
      sizeDetailsId: entity.sizeDetailsId,
      billId: entity.billId,
      itemId: entity.itemId,
      sizeId: entity.sizeId,
      sizeValue: entity.sizeValue,
      sizeGuideId: entity.sizeGuideId,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
    );
  }

  OrderSizeTableCompanion toCompanion() {
    return OrderSizeTableCompanion(
      sizeDetailsId:
          sizeDetailsId == null ? const Value.absent() : Value(sizeDetailsId!),
      billId: Value(billId),
      itemId: Value(itemId),
      sizeId: Value(sizeId),
      sizeValue: Value(sizeValue),
      sizeGuideId: Value(sizeGuideId),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
    );
  }
}
