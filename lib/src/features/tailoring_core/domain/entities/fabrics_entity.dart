import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/utils/image_convert.dart';

class FabricsEntity extends Equatable {
  final int? id;
  final String fabricCode;
  final String fabricName;
  @Uint8ListConverter()
  @JsonKey(name: 'image')
  final Uint8List? image;
  final int fabricCategoryId;
  final List<Color> colors; // قائمة تحتوي على ألوان متعددة
  final String createdAt;
  final int createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;

  const FabricsEntity({
    this.id,
    required this.fabricCode,
    required this.fabricName,
    this.image,
    required this.fabricCategoryId,
    required this.colors,
    required this.createdAt,
    required this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.isDeleted,
  });

  factory FabricsEntity.empty() {
    return const FabricsEntity(
      id: null,
      fabricCode: '',
      fabricName: '',
      image: null,
      fabricCategoryId: 0,
      colors: [],
      createdAt: '',
      createdBy: 0,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
      isDeleted: false,
    );
  }

  FabricsEntity copyWith({
    int? id,
    String? fabricCode,
    String? fabricName,
    Uint8List? image,
    int? fabricCategoryId,

    List<Color>? colors,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
    bool? isDeleted,
  }) {
    return FabricsEntity(
      id: id ?? this.id,
      fabricCode: fabricCode ?? this.fabricCode,
      fabricName: fabricName ?? this.fabricName,
      image: image ?? this.image,
      fabricCategoryId: fabricCategoryId ?? this.fabricCategoryId,
      colors: colors ?? this.colors,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  List<Object?> get props => [
    id,
    fabricCode,
    fabricName,
    image,
    fabricCategoryId,
    colors,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
}
