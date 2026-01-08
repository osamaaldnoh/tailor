import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

class SizeDetailEntity extends Equatable {
  final int billId;
  final int? createdBy;
  final int? updatedBy;
  final int itemId;
  final int? sizeDetailsId;
  final int sizeId;
  final String createdAt;
  final String? updatedAt;
  final String? deletedAt;

  const SizeDetailEntity({
    required this.billId,
    this.createdBy,
    this.updatedBy,
    required this.itemId,
    this.sizeDetailsId,
    required this.sizeId,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory SizeDetailEntity.empty() {
    return const SizeDetailEntity(
      billId: 0,
      createdBy: null,
      updatedBy: null,
      itemId: 0,
      sizeDetailsId: null,
      sizeId: 0,
      createdAt: '',
      updatedAt: null,
      deletedAt: null,
    );
  }

  SizeDetailEntity copyWith({
    int? billId,
    int? createdBy,
    int? updatedBy,
    int? itemId,
    int? sizeDetailsId,
    int? sizeId,
    String? createdAt,
    String? updatedAt,
    String? deletedAt,
  }) {
    return SizeDetailEntity(
      billId: billId ?? this.billId,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      itemId: itemId ?? this.itemId,
      sizeDetailsId: sizeDetailsId ?? this.sizeDetailsId,
      sizeId: sizeId ?? this.sizeId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  @override
  List<Object?> get props => [
    billId,
    createdBy,
    updatedBy,
    itemId,
    sizeDetailsId,
    sizeId,
    createdAt,
    updatedAt,
    deletedAt,
  ];
}
