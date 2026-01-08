import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

class SaleDetailEntity extends Equatable {
  final int? id;
  final int billId;
  final double qty;
  final double unitPrice;
  final double rowTotal;
  final int status;
  final String createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final int? createdBy;
  final int? updatedBy;
  final int itemId;

  const SaleDetailEntity({
    this.id,
    required this.billId,
    required this.qty,
    required this.unitPrice,
    required this.rowTotal,
    required this.status,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.createdBy,
    this.updatedBy,
    required this.itemId,
  });

  factory SaleDetailEntity.empty() {
    return const SaleDetailEntity(
      id: null,
      billId: 0,
      qty: 0.0,
      unitPrice: 0.0,
      rowTotal: 0.0,
      status: 0,
      createdAt: '',
      updatedAt: null,
      deletedAt: null,
      createdBy: null,
      updatedBy: null,
      itemId: 0,
    );
  }

  SaleDetailEntity copyWith({
    int? id,
    int? billId,
    double? qty,
    double? unitPrice,
    double? rowTotal,
    int? status,
    String? createdAt,
    String? updatedAt,
    String? deletedAt,
    int? createdBy,
    int? updatedBy,
    int? itemId,
  }) {
    return SaleDetailEntity(
      id: id ?? this.id,
      billId: billId ?? this.billId,
      qty: qty ?? this.qty,
      unitPrice: unitPrice ?? this.unitPrice,
      rowTotal: rowTotal ?? this.rowTotal,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      itemId: itemId ?? this.itemId,
    );
  }

  @override
  List<Object?> get props => [
    id,
    billId,
    qty,
    unitPrice,
    rowTotal,
    status,
    createdAt,
    updatedAt,
    deletedAt,
    createdBy,
    updatedBy,
    itemId,
  ];
}
