// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_size_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderSizeModel _$OrderSizeModelFromJson(Map<String, dynamic> json) =>
    OrderSizeModel(
      sizeDetailsId: (json['sizeDetailsId'] as num?)?.toInt(),
      billId: (json['billId'] as num).toInt(),
      itemId: (json['itemId'] as num).toInt(),
      sizeId: (json['sizeId'] as num).toInt(),
      sizeValue: (json['sizeValue'] as num).toDouble(),
      sizeGuideId: (json['sizeGuideId'] as num).toInt(),
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num).toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
    );

Map<String, dynamic> _$OrderSizeModelToJson(OrderSizeModel instance) =>
    <String, dynamic>{
      'sizeDetailsId': instance.sizeDetailsId,
      'billId': instance.billId,
      'itemId': instance.itemId,
      'sizeId': instance.sizeId,
      'sizeValue': instance.sizeValue,
      'sizeGuideId': instance.sizeGuideId,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
    };
