// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_bill_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderBillModel _$OrderBillModelFromJson(Map<String, dynamic> json) =>
    OrderBillModel(
      id: (json['id'] as num?)?.toInt(),
      customerId: (json['customerId'] as num).toInt(),
      invoiceDate: json['invoiceDate'] as String,
      paymentMethodId: (json['paymentMethodId'] as num).toInt(),
      subTotal: (json['subTotal'] as num).toDouble(),
      totalTax: (json['totalTax'] as num).toDouble(),
      totalDiscount: (json['totalDiscount'] as num).toDouble(),
      grandTotal: (json['grandTotal'] as num).toDouble(),
      referenseNo: (json['referenseNo'] as num?)?.toInt(),
      orderType: (json['orderType'] as num).toInt(),
      orderStatus: (json['orderStatus'] as num).toInt(),
      notes: json['notes'] as String?,
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num).toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
    );

Map<String, dynamic> _$OrderBillModelToJson(OrderBillModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'invoiceDate': instance.invoiceDate,
      'paymentMethodId': instance.paymentMethodId,
      'subTotal': instance.subTotal,
      'totalTax': instance.totalTax,
      'totalDiscount': instance.totalDiscount,
      'grandTotal': instance.grandTotal,
      'referenseNo': instance.referenseNo,
      'orderType': instance.orderType,
      'orderStatus': instance.orderStatus,
      'notes': instance.notes,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
    };
