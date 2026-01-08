// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fabrics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FabricsModel _$FabricsModelFromJson(Map<String, dynamic> json) => FabricsModel(
  id: (json['id'] as num?)?.toInt(),
  fabricCode: json['fabricCode'] as String,
  fabricName: json['fabricName'] as String,
  image: const Uint8ListConverter().fromJson(json['image'] as String?),
  fabricCategoryId: (json['fabricCategoryId'] as num).toInt(),
  colors: FabricsModel._colorsFromJson(json['colors'] as String),
  createdAt: json['createdAt'] as String,
  createdBy: (json['createdBy'] as num).toInt(),
  updatedAt: json['updatedAt'] as String?,
  updatedBy: (json['updatedBy'] as num?)?.toInt(),
  deletedAt: json['deletedAt'] as String?,
  isDeleted: json['isDeleted'] as bool?,
);

Map<String, dynamic> _$FabricsModelToJson(FabricsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fabricCode': instance.fabricCode,
      'fabricName': instance.fabricName,
      'image': const Uint8ListConverter().toJson(instance.image),
      'fabricCategoryId': instance.fabricCategoryId,
      'createdAt': instance.createdAt,
      'createdBy': instance.createdBy,
      'updatedAt': instance.updatedAt,
      'updatedBy': instance.updatedBy,
      'deletedAt': instance.deletedAt,
      'isDeleted': instance.isDeleted,
      'colors': FabricsModel._colorsToJson(instance.colors),
    };
