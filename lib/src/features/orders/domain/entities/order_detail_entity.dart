import 'package:equatable/equatable.dart';

class OrderDetailEntity extends Equatable {
  final int? id;
  final int billId;
  final int fabricId;
  final double qty;
  final double unitPrice;
  final double rowTotal;
  final int status;
  final String createdAt;
  final int createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;

  const OrderDetailEntity({
    this.id,
    required this.billId,
    required this.fabricId,
    required this.qty,
    required this.unitPrice,
    required this.rowTotal,
    required this.status,
    required this.createdAt,
    required this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
  });

  factory OrderDetailEntity.empty() {
    return OrderDetailEntity(
      id: null,
      billId: 0,
      fabricId: 0,
      qty: 0.0,
      unitPrice: 0.0,
      rowTotal: 0.0,
      status: 0,
      createdAt: '',
      createdBy: 0,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
    );
  }

  OrderDetailEntity copyWith({
    int? id,
    int? billId,
    int? fabricId,
    double? qty,
    double? unitPrice,
    double? rowTotal,
    int? status,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
  }) {
    return OrderDetailEntity(
      id: id ?? this.id,
      billId: billId ?? this.billId,
      fabricId: fabricId ?? this.fabricId,
      qty: qty ?? this.qty,
      unitPrice: unitPrice ?? this.unitPrice,
      rowTotal: rowTotal ?? this.rowTotal,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'billId': billId,
      'fabricId': fabricId,
      'qty': qty,
      'unitPrice': unitPrice,
      'rowTotal': rowTotal,
      'status': status,
      'createdAt': createdAt,
      'createdBy': createdBy,
      'updatedAt': updatedAt,
      'updatedBy': updatedBy,
      'deletedAt': deletedAt,
    };
  }

  @override
  List<Object?> get props => [
    id,
    billId,
    fabricId,
    qty,
    unitPrice,
    rowTotal,
    status,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
  ];
}
