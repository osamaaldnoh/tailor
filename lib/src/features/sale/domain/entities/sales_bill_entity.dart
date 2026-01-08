import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

class SalesBillEntity extends Equatable {
  final int? id;
  final int customerId;
  final String invoiceDate;
  final double subTotal;
  final double totalTax;
  final int paymentMethodId;
  final double totalDiscount;
  final double grandTotal;
  final String? notes;
  final String createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final int? createdBy;
  final int? updatedBy;

  const SalesBillEntity({
    this.id,
    required this.customerId,
    required this.invoiceDate,
    required this.subTotal,
    required this.totalTax,
    required this.paymentMethodId,
    required this.totalDiscount,
    required this.grandTotal,
    this.notes,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.createdBy,
    this.updatedBy,
  });

  factory SalesBillEntity.empty() {
    return const SalesBillEntity(
      id: null,
      customerId: 0,
      invoiceDate: '',
      subTotal: 0.0,
      totalTax: 0.0,
      paymentMethodId: 0,
      totalDiscount: 0.0,
      grandTotal: 0.0,
      notes: '',
      createdAt: '',
      updatedAt: null,
      deletedAt: null,
      createdBy: null,
      updatedBy: null,
    );
  }

  SalesBillEntity copyWith({
    int? id,
    int? customerId,
    String? invoiceDate,
    double? subTotal,
    double? totalTax,
    int? paymentMethodId,
    double? totalDiscount,
    double? grandTotal,
    String? notes,
    String? createdAt,
    String? updatedAt,
    String? deletedAt,
    int? createdBy,
    int? updatedBy,
  }) {
    return SalesBillEntity(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      invoiceDate: invoiceDate ?? this.invoiceDate,
      subTotal: subTotal ?? this.subTotal,
      totalTax: totalTax ?? this.totalTax,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      totalDiscount: totalDiscount ?? this.totalDiscount,
      grandTotal: grandTotal ?? this.grandTotal,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  @override
  List<Object?> get props => [
    id,
    customerId,
    invoiceDate,
    subTotal,
    totalTax,
    paymentMethodId,
    totalDiscount,
    grandTotal,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
    createdBy,
    updatedBy,
  ];
}
