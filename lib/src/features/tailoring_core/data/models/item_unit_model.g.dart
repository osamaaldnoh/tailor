// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_unit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemUnitModel _$ItemUnitModelFromJson(Map<String, dynamic> json) =>
    ItemUnitModel(
      id: (json['id'] as num?)?.toInt(),
      itemId: (json['itemId'] as num).toInt(),
      itemUnitId: (json['itemUnitId'] as num).toInt(),
      unitFactor: (json['unitFactor'] as num?)?.toInt(),
      wholeordersprice: (json['wholeordersprice'] as num).toInt(),
      retailPrice: (json['retailPrice'] as num).toInt(),
      spacialPrice: (json['spacialPrice'] as num?)?.toInt(),
      intialCost: (json['intialCost'] as num).toInt(),
      itemDiscount: (json['itemDiscount'] as num).toInt(),
      unitBarcode: json['unitBarcode'] as String,
      stopBarcode: json['stopBarcode'] as bool?,
      unitBuy: json['unitBuy'] as bool?,
      unitorders: json['unitorders'] as bool?,
      unitStop: json['unitStop'] as bool?,
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
      isDeleted: json['isDeleted'] as bool?,
    );

Map<String, dynamic> _$ItemUnitModelToJson(ItemUnitModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'itemUnitId': instance.itemUnitId,
      'unitFactor': instance.unitFactor,
      'wholeordersprice': instance.wholeordersprice,
      'retailPrice': instance.retailPrice,
      'spacialPrice': instance.spacialPrice,
      'intialCost': instance.intialCost,
      'itemDiscount': instance.itemDiscount,
      'unitBarcode': instance.unitBarcode,
      'stopBarcode': instance.stopBarcode,
      'unitBuy': instance.unitBuy,
      'unitorders': instance.unitorders,
      'unitStop': instance.unitStop,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
      'isDeleted': instance.isDeleted,
    };
