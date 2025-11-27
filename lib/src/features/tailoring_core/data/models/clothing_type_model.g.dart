// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clothing_type_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClothingTypeModel _$ClothingTypeModelFromJson(Map<String, dynamic> json) =>
    ClothingTypeModel(
      id: (json['id'] as num?)?.toInt(),
      typeName: json['typeName'] as String,
      notes: json['notes'] as String?,
      status: json['status'] as bool,
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
      isDeleted: json['isDeleted'] as bool?,
    );

Map<String, dynamic> _$ClothingTypeModelToJson(ClothingTypeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'typeName': instance.typeName,
      'notes': instance.notes,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
      'isDeleted': instance.isDeleted,
    };
