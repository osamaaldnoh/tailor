import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/utils/image_convert.dart';

class ModelCategoryEntity extends Equatable {
  final int? id;
  final String mcName;
  final String? notes;
  final bool status;
  final String? description;
  @Uint8ListConverter()
  @JsonKey(name: 'mc_image')
  final Uint8List? mcImage;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;
  final bool? isFeatured;

  const ModelCategoryEntity({
    this.id,
    required this.mcName,
    this.notes,
    this.description,
    this.mcImage,
    this.isDeleted,
    this.isFeatured,
    required this.status,
    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
  });

  factory ModelCategoryEntity.empty() {
    return const ModelCategoryEntity(
      id: null,
      mcName: '',
      notes: null,
      status: false,
      createdAt: '',
      createdBy: null,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
      description: '',
      mcImage: null,
      isDeleted: false,
      isFeatured: false,
    );
  }

  ModelCategoryEntity copyWith({
    int? id,
    String? mcName,
    String? notes,
    bool? status,
    Uint8List? mcImage,
    String? description,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
    bool? isDeleted,
    bool? isFeatured,
  }) {
    return ModelCategoryEntity(
      id: id ?? this.id,
      mcName: mcName ?? this.mcName,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      mcImage: mcImage ?? this.mcImage,
      description: description ?? this.description,
      isDeleted: isDeleted ?? this.isDeleted,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    mcName,
    notes,
    status,
    mcImage,
    description,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
    isFeatured,
  ];
}
