import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

class ModelDetailEntity extends Equatable {
  final int? id;
  final int billId;
  final int itemId;
  final String createdAt;
  final String? updatedAt;
  final int modelId;

  const ModelDetailEntity({
    this.id,
    required this.billId,
    required this.itemId,
    required this.createdAt,
    this.updatedAt,
    required this.modelId,
  });

  factory ModelDetailEntity.empty() {
    return const ModelDetailEntity(
      id: null,
      billId: 0,
      itemId: 0,
      createdAt: '',
      updatedAt: null,
      modelId: 0,
    );
  }

  ModelDetailEntity copyWith({
    int? id,
    int? billId,
    int? itemId,
    String? createdAt,
    String? updatedAt,
    int? modelId,
  }) {
    return ModelDetailEntity(
      id: id ?? this.id,
      billId: billId ?? this.billId,
      itemId: itemId ?? this.itemId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      modelId: modelId ?? this.modelId,
    );
  }

  @override
  List<Object?> get props => [
    id,
    billId,
    itemId,
    createdAt,
    updatedAt,
    modelId,
  ];
}
