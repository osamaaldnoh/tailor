import 'package:equatable/equatable.dart';

class OrderOptionEntity extends Equatable {
  final int? id;
  final int billId;
  final int itemId;
  final int sewingOptionsId;
  final String createdAt;
  final String? updatedAt;

  const OrderOptionEntity({
    this.id,
    required this.billId,
    required this.itemId,
    required this.sewingOptionsId,
    required this.createdAt,
    this.updatedAt,
  });

  factory OrderOptionEntity.empty() {
    return OrderOptionEntity(
      id: null,
      billId: 0,
      itemId: 0,
      sewingOptionsId: 0,
      createdAt: '',
      updatedAt: null,
    );
  }

  OrderOptionEntity copyWith({
    int? id,
    int? billId,
    int? itemId,
    int? sewingOptionsId,
    String? createdAt,
    String? updatedAt,
  }) {
    return OrderOptionEntity(
      id: id ?? this.id,
      billId: billId ?? this.billId,
      itemId: itemId ?? this.itemId,
      sewingOptionsId: sewingOptionsId ?? this.sewingOptionsId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'billId': billId,
      'itemId': itemId,
      'sewingOptionsId': sewingOptionsId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  @override
  List<Object?> get props => [
    id,
    billId,
    itemId,
    sewingOptionsId,
    createdAt,
    updatedAt,
  ];
}
