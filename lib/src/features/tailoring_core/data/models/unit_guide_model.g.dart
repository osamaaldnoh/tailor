// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unit_guide_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnitGuideModel _$UnitGuideModelFromJson(Map<String, dynamic> json) =>
    UnitGuideModel(
      id: (json['id'] as num?)?.toInt(),
      unitName: json['unitName'] as String,
      status: json['status'] as bool,
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
      isDeleted: json['isDeleted'] as bool?,
    );

Map<String, dynamic> _$UnitGuideModelToJson(UnitGuideModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'unitName': instance.unitName,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
      'isDeleted': instance.isDeleted,
    };
