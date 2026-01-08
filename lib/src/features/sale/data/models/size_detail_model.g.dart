// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'size_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SizeDetailModel _$SizeDetailModelFromJson(Map<String, dynamic> json) =>
    SizeDetailModel(
      billId: (json['billId'] as num).toInt(),
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      itemId: (json['itemId'] as num).toInt(),
      sizeDetailsId: (json['sizeDetailsId'] as num?)?.toInt(),
      sizeId: (json['sizeId'] as num).toInt(),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String?,
      deletedAt: json['deletedAt'] as String?,
    );

Map<String, dynamic> _$SizeDetailModelToJson(SizeDetailModel instance) =>
    <String, dynamic>{
      'billId': instance.billId,
      'createdBy': instance.createdBy,
      'updatedBy': instance.updatedBy,
      'itemId': instance.itemId,
      'sizeDetailsId': instance.sizeDetailsId,
      'sizeId': instance.sizeId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'deletedAt': instance.deletedAt,
    };
