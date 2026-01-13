import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/orders/domain/entities/orders_bill_entity%20.dart';

part 'order_bill_model.g.dart'; // تم تغيير اسم الملف المولد

@JsonSerializable()
class OrderBillModel extends OrderBillEntity {
  // تغيير الاسم إلى OrderBillModel
  const OrderBillModel({
    super.id,
    required super.customerId,
    required super.invoiceDate,
    required super.paymentMethodId,
    required super.subTotal,
    required super.totalTax,
    required super.totalDiscount,
    required super.grandTotal,
    super.referenseNo,
    required super.orderType,
    required super.orderStatus,
    super.notes,
    required super.createdAt,
    required super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
  });

  factory OrderBillModel.fromJson(Map<String, dynamic> json) =>
      _$OrderBillModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderBillModelToJson(this);

  factory OrderBillModel.fromEntity(OrderBillEntity entity) {
    // تغيير نوع المعلمة
    return OrderBillModel(
      id: entity.id,
      customerId: entity.customerId,
      invoiceDate: entity.invoiceDate,
      paymentMethodId: entity.paymentMethodId,
      subTotal: entity.subTotal,
      totalTax: entity.totalTax,
      totalDiscount: entity.totalDiscount,
      grandTotal: entity.grandTotal,
      referenseNo: entity.referenseNo,
      orderType: entity.orderType,
      orderStatus: entity.orderStatus,
      notes: entity.notes,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
    );
  }

  OrderBillTableCompanion toCompanion() {
    // تغيير اسم الدالة والكائن المرجع
    return OrderBillTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      customerId: Value(customerId),
      invoiceDate: Value(invoiceDate),
      paymentMethodId: Value(paymentMethodId),
      subTotal: Value(subTotal),
      totalTax: Value(totalTax),
      totalDiscount: Value(totalDiscount),
      grandTotal: Value(grandTotal),
      referenseNo: Value(referenseNo),
      orderType: Value(orderType),
      orderStatus: Value(orderStatus),
      notes: Value(notes ?? ""),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
    );
  }
}
