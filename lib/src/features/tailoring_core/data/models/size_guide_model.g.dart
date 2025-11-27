// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'size_guide_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SizeGuideModel _$SizeGuideModelFromJson(Map<String, dynamic> json) =>
    SizeGuideModel(
      id: (json['id'] as num?)?.toInt(),
      sizeName: json['sizeName'] as String,
      notes: json['notes'] as String?,
      status: json['status'] as bool,
      sizeGroupId: (json['sizeGroupId'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
      isDeleted: json['isDeleted'] as bool?,
    );

Map<String, dynamic> _$SizeGuideModelToJson(SizeGuideModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sizeName': instance.sizeName,
      'sizeGroupId': instance.sizeGroupId,
      'notes': instance.notes,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
      'isDeleted': instance.isDeleted,
    };
