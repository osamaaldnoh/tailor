// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModelModel _$ModelModelFromJson(Map<String, dynamic> json) => ModelModel(
  id: (json['id'] as num?)?.toInt(),
  mcId: (json['mcId'] as num).toInt(),
  modelName: json['modelName'] as String,
  modelProfile: const Uint8ListConverter().fromJson(
    json['model_profile'] as String?,
  ),
  modelOrdering: (json['modelOrdering'] as num?)?.toInt(),
  notes: json['notes'] as String?,
  status: json['status'] as bool,
  description: json['description'] as String?,
  createdAt: json['createdAt'] as String,
  createdBy: (json['createdBy'] as num?)?.toInt(),
  updatedAt: json['updatedAt'] as String?,
  updatedBy: (json['updatedBy'] as num?)?.toInt(),
  deletedAt: json['deletedAt'] as String?,
  isDeleted: json['isDeleted'] as bool?,
  videoUrl: json['videoUrl'] as String?,
  isFeatured: json['isFeatured'] as bool?,
);

Map<String, dynamic> _$ModelModelToJson(ModelModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mcId': instance.mcId,
      'modelName': instance.modelName,
      'model_profile': const Uint8ListConverter().toJson(instance.modelProfile),
      'description': instance.description,
      'modelOrdering': instance.modelOrdering,
      'notes': instance.notes,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
      'isDeleted': instance.isDeleted,
      'videoUrl': instance.videoUrl,
      'isFeatured': instance.isFeatured,
    };
