// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModelCategoryModel _$ModelCategoryModelFromJson(Map<String, dynamic> json) =>
    ModelCategoryModel(
      id: (json['id'] as num?)?.toInt(),
      mcName: json['mcName'] as String,
      notes: json['notes'] as String?,
      status: json['status'] as bool,
      description: json['description'] as String?,
      mcImage: const Uint8ListConverter().fromJson(json['mc_image'] as String?),
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
      isDeleted: json['isDeleted'] as bool?,
      isFeatured: json['isFeatured'] as bool?,
    );

Map<String, dynamic> _$ModelCategoryModelToJson(ModelCategoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mcName': instance.mcName,
      'notes': instance.notes,
      'status': instance.status,
      'description': instance.description,
      'mc_image': const Uint8ListConverter().toJson(instance.mcImage),
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
      'isDeleted': instance.isDeleted,
      'isFeatured': instance.isFeatured,
    };
