// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemModel _$ItemModelFromJson(Map<String, dynamic> json) => ItemModel(
  id: (json['id'] as num?)?.toInt(),
  itemGroupId: (json['itemGroupId'] as num).toInt(),
  itemCode: (json['itemCode'] as num).toInt(),
  name: json['name'] as String,
  enName: json['enName'] as String?,
  type: (json['type'] as num?)?.toInt(),
  itemLimit: (json['itemLimit'] as num?)?.toInt(),
  itemImage: const Uint8ListConverter().fromJson(json['item_image'] as String?),
  isExpire: json['isExpire'] as bool?,
  notifyBefore: (json['notifyBefore'] as num?)?.toInt(),
  hasTax: json['hasTax'] as bool?,
  taxRate: (json['taxRate'] as num?)?.toDouble(),
  isStopped: json['isStopped'] as bool?,
  stopDate: json['stopDate'] as String?,
  itemDescription: json['itemDescription'] as String?,
  itemCompany: json['itemCompany'] as String?,
  hasAlternated: json['hasAlternated'] as bool?,
  itemBarcode: json['itemBarcode'] as String?,
  createdAt: json['createdAt'] as String,
  createdBy: (json['createdBy'] as num?)?.toInt(),
  updatedAt: json['updatedAt'] as String?,
  updatedBy: (json['updatedBy'] as num?)?.toInt(),
  deletedAt: json['deletedAt'] as String?,
  isDeleted: json['isDeleted'] as bool?,
);

Map<String, dynamic> _$ItemModelToJson(ItemModel instance) => <String, dynamic>{
  'id': instance.id,
  'itemGroupId': instance.itemGroupId,
  'itemCode': instance.itemCode,
  'name': instance.name,
  'enName': instance.enName,
  'type': instance.type,
  'itemLimit': instance.itemLimit,
  'item_image': const Uint8ListConverter().toJson(instance.itemImage),
  'isExpire': instance.isExpire,
  'notifyBefore': instance.notifyBefore,
  'hasTax': instance.hasTax,
  'taxRate': instance.taxRate,
  'isStopped': instance.isStopped,
  'stopDate': instance.stopDate,
  'itemDescription': instance.itemDescription,
  'itemCompany': instance.itemCompany,
  'hasAlternated': instance.hasAlternated,
  'itemBarcode': instance.itemBarcode,
  'createdAt': instance.createdAt,
  'createdBy': instance.createdBy,
  'updatedAt': instance.updatedAt,
  'updatedBy': instance.updatedBy,
  'deletedAt': instance.deletedAt,
  'isDeleted': instance.isDeleted,
};
