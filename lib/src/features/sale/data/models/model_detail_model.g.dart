// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModelDetailModel _$ModelDetailModelFromJson(Map<String, dynamic> json) =>
    ModelDetailModel(
      id: (json['id'] as num?)?.toInt(),
      billId: (json['billId'] as num).toInt(),
      itemId: (json['itemId'] as num).toInt(),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String?,
      modelId: (json['modelId'] as num).toInt(),
    );

Map<String, dynamic> _$ModelDetailModelToJson(ModelDetailModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'billId': instance.billId,
      'itemId': instance.itemId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'modelId': instance.modelId,
    };
