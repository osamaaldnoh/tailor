import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';

part 'order_detail_model.g.dart';

@JsonSerializable()
class OrderDetailModel extends OrderDetailEntity {
  const OrderDetailModel({
    super.id,
    required super.billId,
    required super.fabricId,
    required super.qty,
    required super.unitPrice,
    required super.rowTotal,
    required super.status,
    required super.createdAt,
    required super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
  });

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailModelToJson(this);

  factory OrderDetailModel.fromEntity(OrderDetailEntity entity) {
    return OrderDetailModel(
      id: entity.id,
      billId: entity.billId,
      fabricId: entity.fabricId,
      qty: entity.qty,
      unitPrice: entity.unitPrice,
      rowTotal: entity.rowTotal,
      status: entity.status,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
    );
  }

  OrderDetailTableCompanion toCompanion() {
    return OrderDetailTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      billId: Value(billId),
      fabricId: Value(fabricId),
      qty: Value(qty),
      unitPrice: Value(unitPrice),
      rowTotal: Value(rowTotal),
      status: Value(status),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
    );
  }
}
