// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderDetailModel _$OrderDetailModelFromJson(Map<String, dynamic> json) =>
    OrderDetailModel(
      id: (json['id'] as num?)?.toInt(),
      billId: (json['billId'] as num).toInt(),
      fabricId: (json['fabricId'] as num).toInt(),
      qty: (json['qty'] as num).toDouble(),
      unitPrice: (json['unitPrice'] as num).toDouble(),
      rowTotal: (json['rowTotal'] as num).toDouble(),
      status: (json['status'] as num).toInt(),
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num).toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
    );

Map<String, dynamic> _$OrderDetailModelToJson(OrderDetailModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'billId': instance.billId,
      'fabricId': instance.fabricId,
      'qty': instance.qty,
      'unitPrice': instance.unitPrice,
      'rowTotal': instance.rowTotal,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
    };
