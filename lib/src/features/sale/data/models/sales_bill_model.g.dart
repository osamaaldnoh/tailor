// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_bill_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesBillModel _$SalesBillModelFromJson(Map<String, dynamic> json) =>
    SalesBillModel(
      id: (json['id'] as num?)?.toInt(),
      customerId: (json['customerId'] as num).toInt(),
      invoiceDate: json['invoiceDate'] as String,
      subTotal: (json['subTotal'] as num).toDouble(),
      totalTax: (json['totalTax'] as num).toDouble(),
      paymentMethodId: (json['paymentMethodId'] as num).toInt(),
      totalDiscount: (json['totalDiscount'] as num).toDouble(),
      grandTotal: (json['grandTotal'] as num).toDouble(),
      notes: json['notes'] as String?,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String?,
      deletedAt: json['deletedAt'] as String?,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SalesBillModelToJson(SalesBillModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'invoiceDate': instance.invoiceDate,
      'subTotal': instance.subTotal,
      'totalTax': instance.totalTax,
      'paymentMethodId': instance.paymentMethodId,
      'totalDiscount': instance.totalDiscount,
      'grandTotal': instance.grandTotal,
      'notes': instance.notes,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'deletedAt': instance.deletedAt,
      'createdBy': instance.createdBy,
      'updatedBy': instance.updatedBy,
    };
