import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:json_annotation/json_annotation.dart';
import 'package:flutter/material.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/core/utils/image_convert.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabrics_entity.dart';

part 'fabrics_model.g.dart';

@JsonSerializable()
class FabricsModel extends FabricsEntity {
  @override
  @JsonKey(fromJson: _colorsFromJson, toJson: _colorsToJson)
  List<Color> get colors => super.colors;

  const FabricsModel({
    super.id,
    required super.fabricCode,
    required super.fabricName,
    super.image,
    required super.fabricCategoryId,
    required super.colors,
    required super.createdAt,
    required super.createdBy,
    super.updatedAt,
    super.updatedBy,
    super.deletedAt,
    super.isDeleted,
  });

  factory FabricsModel.fromJson(Map<String, dynamic> json) =>
      _$FabricsModelFromJson(json);

  Map<String, dynamic> toJson() => _$FabricsModelToJson(this);

  factory FabricsModel.fromEntity(FabricsEntity entity) {
    return FabricsModel(
      id: entity.id,
      fabricCode: entity.fabricCode,
      fabricName: entity.fabricName,
      image: entity.image,
      fabricCategoryId: entity.fabricCategoryId,
      colors: entity.colors,
      createdAt: entity.createdAt,
      createdBy: entity.createdBy,
      updatedAt: entity.updatedAt,
      updatedBy: entity.updatedBy,
      deletedAt: entity.deletedAt,
      isDeleted: entity.isDeleted,
    );
  }

  // تحويل List<Color> إلى JSON String
  static String _colorsToJson(List<Color> colors) {
    return colors.map((color) => color.value.toRadixString(16)).join(',');
  }

  // تحويل JSON String إلى List<Color>
  static List<Color> _colorsFromJson(String colorsString) {
    if (colorsString.isEmpty) return [];
    return colorsString.split(',').map((hex) {
      return Color(int.parse(hex, radix: 16));
    }).toList();
  }

  // هذان الدالتان مهمتان لـ UseRowClass
  FabricsTableCompanion toCompanion() {
    return FabricsTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      fabricCode: Value(fabricCode),
      fabricName: Value(fabricName),
      image: Value(image),
      fabricCategoryId: Value(fabricCategoryId),
      colors: Value(colors),
      createdAt: Value(createdAt),
      createdBy: Value(createdBy),
      updatedAt: Value(updatedAt),
      updatedBy: Value(updatedBy),
      deletedAt: Value(deletedAt),
      isDeleted: Value(isDeleted ?? false),
    );
  }

  factory FabricsModel.fromData(
    int id,
    String fabricCode,
    String fabricName,
    Uint8List? image,
    int fabricCategoryId,
    String colors,
    String createdAt,
    int createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
    bool isDeleted,
  ) {
    return FabricsModel(
      id: id,
      fabricCode: fabricCode,
      fabricName: fabricName,
      image: image,
      fabricCategoryId: fabricCategoryId,
      colors: _colorsFromJson(colors),
      createdAt: createdAt,
      createdBy: createdBy,
      updatedAt: updatedAt,
      updatedBy: updatedBy,
      deletedAt: deletedAt,
      isDeleted: isDeleted,
    );
  }
}
