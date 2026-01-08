// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fabric_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FabricCategoryModel _$FabricCategoryModelFromJson(Map<String, dynamic> json) =>
    FabricCategoryModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String,
      note: json['note'] as String?,
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num).toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
      isDeleted: json['isDeleted'] as bool?,
    );

Map<String, dynamic> _$FabricCategoryModelToJson(
  FabricCategoryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'note': instance.note,
  'createdAt': instance.createdAt,
  'createdBy': instance.createdBy,
  'updatedAt': instance.updatedAt,
  'updatedBy': instance.updatedBy,
  'deletedAt': instance.deletedAt,
  'isDeleted': instance.isDeleted,
};
