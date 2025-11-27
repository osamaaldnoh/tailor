import 'dart:typed_data';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/utils/image_convert.dart';

class ModelEntity extends Equatable {
  final int? id;
  final int mcId;
  final String modelName;
  @Uint8ListConverter()
  @JsonKey(name: 'model_profile')
  final Uint8List? modelProfile;
  final String? description;

  final int? modelOrdering;
  final String? notes;
  final bool status;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;
  final String? videoUrl;
  final bool? isFeatured;

  const ModelEntity({
    this.id,
    required this.mcId,
    required this.modelName,
    this.description,
    this.isDeleted,
    this.videoUrl,
    this.isFeatured,
    this.modelProfile,
    this.modelOrdering,
    this.notes,
    required this.status,
    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
  });

  factory ModelEntity.empty() {
    return const ModelEntity(
      id: null,
      mcId: 0,
      modelName: '',
      modelProfile: null,
      modelOrdering: 0,
      notes: null,
      status: false,
      description: '',
      createdAt: '',
      createdBy: null,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
      isDeleted: false,
      isFeatured: false,
      videoUrl: '',
    );
  }

  ModelEntity copyWith({
    int? id,
    int? mcId,
    String? modelName,
    Uint8List? modelProfile,
    int? modelOrdering,
    String? notes,
    bool? status,
    String? description,
    bool? isDeleted,
    String? videoUrl,
    bool? isFeatured,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
  }) {
    return ModelEntity(
      id: id ?? this.id,
      mcId: mcId ?? this.mcId,
      modelName: modelName ?? this.modelName,
      modelProfile: modelProfile ?? this.modelProfile,
      modelOrdering: modelOrdering ?? this.modelOrdering,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      description: description ?? this.description,
      videoUrl: videoUrl ?? this.videoUrl,
      isDeleted: isDeleted ?? this.isDeleted,
      isFeatured: isFeatured ?? this.isFeatured,
    );
  }

  @override
  List<Object?> get props => [
    id,
    mcId,
    modelName,
    modelProfile,
    modelOrdering,
    notes,
    status,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    description,
    videoUrl,
    isDeleted,
    isFeatured,
  ];
}
