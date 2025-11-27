// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'items_types_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemsTypesModel _$ItemsTypesModelFromJson(Map<String, dynamic> json) =>
    ItemsTypesModel(
      id: (json['id'] as num?)?.toInt(),
      typyName: json['typyName'] as String,
      typeCode: json['typeCode'] as String?,
      typeDescription: json['typeDescription'] as String?,
      status: json['status'] as bool?,
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
      isDeleted: json['isDeleted'] as bool?,
    );

Map<String, dynamic> _$ItemsTypesModelToJson(ItemsTypesModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'typyName': instance.typyName,
      'typeCode': instance.typeCode,
      'typeDescription': instance.typeDescription,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
      'isDeleted': instance.isDeleted,
    };
