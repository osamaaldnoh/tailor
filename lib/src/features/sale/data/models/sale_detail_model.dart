import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/sale/domain/entities/sale_detail_entity.dart';

part 'sale_detail_model.g.dart';

@JsonSerializable()
class SaleDetailModel extends SaleDetailEntity {
  const SaleDetailModel({
    super.id,
    required super.billId,
    required super.qty,
    required super.unitPrice,
    required super.rowTotal,
    required super.status,
    required super.createdAt,
    super.updatedAt,
    super.deletedAt,
    super.createdBy,
    super.updatedBy,
    required super.itemId,
  });

  factory SaleDetailModel.fromJson(Map<String, dynamic> json) =>
      _$SaleDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$SaleDetailModelToJson(this);

  factory SaleDetailModel.fromEntity(SaleDetailEntity entity) {
    return SaleDetailModel(
      id: entity.id,
      billId: entity.billId,
      qty: entity.qty,
      unitPrice: entity.unitPrice,
      rowTotal: entity.rowTotal,
      status: entity.status,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      deletedAt: entity.deletedAt,
      createdBy: entity.createdBy,
      updatedBy: entity.updatedBy,
      itemId: entity.itemId,
    );
  }

  // SaleDetailTableCompanion toCompanion() {
  //   return SaleDetailTableCompanion(
  //     id: id == null ? const Value.absent() : Value(id!),
  //     billId: Value(billId),
  //     qty: Value(qty),
  //     unitPrice: Value(unitPrice),
  //     rowTotal: Value(rowTotal),
  //     status: Value(status),
  //     createdAt: Value(createdAt),
  //     updatedAt: Value(updatedAt),
  //     deletedAt: Value(deletedAt),
  //     createdBy: Value(createdBy),
  //     updatedBy: Value(updatedBy),
  //     itemId: Value(itemId),
  //   );
  // }
}
