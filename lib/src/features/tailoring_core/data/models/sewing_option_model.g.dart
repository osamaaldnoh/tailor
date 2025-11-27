// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sewing_option_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SewingOptionModel _$SewingOptionModelFromJson(Map<String, dynamic> json) =>
    SewingOptionModel(
      id: (json['id'] as num?)?.toInt(),
      optionName: json['optionName'] as String,
      notes: json['notes'] as String?,
      status: json['status'] as bool,
      createdAt: json['createdAt'] as String,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] as String?,
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      deletedAt: json['deletedAt'] as String?,
      isDeleted: json['isDeleted'] as bool?,
    );

Map<String, dynamic> _$SewingOptionModelToJson(SewingOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'optionName': instance.optionName,
      'notes': instance.notes,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
      'isDeleted': instance.isDeleted,
    };
