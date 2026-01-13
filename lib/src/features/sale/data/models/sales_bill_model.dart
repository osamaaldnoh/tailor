import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/sale/domain/entities/sales_bill_entity.dart';

part 'sales_bill_model.g.dart';

@JsonSerializable()
class SalesBillModel extends SalesBillEntity {
  const SalesBillModel({
    super.id,
    required super.customerId,
    required super.invoiceDate,
    required super.subTotal,
    required super.totalTax,
    required super.paymentMethodId,
    required super.totalDiscount,
    required super.grandTotal,
    super.notes,
    required super.createdAt,
    super.updatedAt,
    super.deletedAt,
    super.createdBy,
    super.updatedBy,
  });

  factory SalesBillModel.fromJson(Map<String, dynamic> json) =>
      _$SalesBillModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesBillModelToJson(this);

  factory SalesBillModel.fromEntity(SalesBillEntity entity) {
    return SalesBillModel(
      id: entity.id,
      customerId: entity.customerId,
      invoiceDate: entity.invoiceDate,
      subTotal: entity.subTotal,
      totalTax: entity.totalTax,
      paymentMethodId: entity.paymentMethodId,
      totalDiscount: entity.totalDiscount,
      grandTotal: entity.grandTotal,
      notes: entity.notes,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      deletedAt: entity.deletedAt,
      createdBy: entity.createdBy,
      updatedBy: entity.updatedBy,
    );
  }

  // SalesBillTableCompanion toCompanion() {
  //   return SalesBillTableCompanion(
  //     id: id == null ? const Value.absent() : Value(id!),
  //     customerId: Value(customerId),
  //     invoiceDate: Value(invoiceDate),
  //     subTotal: Value(subTotal),
  //     totalTax: Value(totalTax),
  //     paymentMethodId: Value(paymentMethodId),
  //     totalDiscount: Value(totalDiscount),
  //     grandTotal: Value(grandTotal),
  //     notes: Value(notes ?? ""),
  //     createdAt: Value(createdAt),
  //     updatedAt: Value(updatedAt),
  //     deletedAt: Value(deletedAt),
  //     createdBy: Value(createdBy),
  //     updatedBy: Value(updatedBy),
  //   );
  // }
}
