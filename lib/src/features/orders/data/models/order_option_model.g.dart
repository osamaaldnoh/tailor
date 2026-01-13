// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_option_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderOptionModel _$OrderOptionModelFromJson(Map<String, dynamic> json) =>
    OrderOptionModel(
      id: (json['id'] as num?)?.toInt(),
      billId: (json['billId'] as num).toInt(),
      itemId: (json['itemId'] as num).toInt(),
      sewingOptionsId: (json['sewingOptionsId'] as num).toInt(),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$OrderOptionModelToJson(OrderOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'billId': instance.billId,
      'itemId': instance.itemId,
      'sewingOptionsId': instance.sewingOptionsId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
