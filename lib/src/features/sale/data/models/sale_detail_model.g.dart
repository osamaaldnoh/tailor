// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sale_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaleDetailModel _$SaleDetailModelFromJson(Map<String, dynamic> json) =>
    SaleDetailModel(
      id: (json['id'] as num?)?.toInt(),
      billId: (json['billId'] as num).toInt(),
      qty: (json['qty'] as num).toDouble(),
      unitPrice: (json['unitPrice'] as num).toDouble(),
      rowTotal: (json['rowTotal'] as num).toDouble(),
      status: (json['status'] as num).toInt(),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String?,
      deletedAt: json['deletedAt'] as String?,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      itemId: (json['itemId'] as num).toInt(),
    );

Map<String, dynamic> _$SaleDetailModelToJson(SaleDetailModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'billId': instance.billId,
      'qty': instance.qty,
      'unitPrice': instance.unitPrice,
      'rowTotal': instance.rowTotal,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'deletedAt': instance.deletedAt,
      'createdBy': instance.createdBy,
      'updatedBy': instance.updatedBy,
      'itemId': instance.itemId,
    };
