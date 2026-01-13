// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderModelModel _$OrderModelModelFromJson(Map<String, dynamic> json) =>
    OrderModelModel(
      id: (json['id'] as num?)?.toInt(),
      billId: (json['billId'] as num).toInt(),
      itemId: (json['itemId'] as num).toInt(),
      modelId: (json['modelId'] as num).toInt(),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$OrderModelModelToJson(OrderModelModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'billId': instance.billId,
      'itemId': instance.itemId,
      'modelId': instance.modelId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
