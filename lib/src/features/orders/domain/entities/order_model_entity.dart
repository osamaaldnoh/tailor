import 'package:equatable/equatable.dart';

class OrderModelEntity extends Equatable {
  final int? id;
  final int billId;
  final int itemId;
  final int modelId;
  final String createdAt;
  final String? updatedAt;

  const OrderModelEntity({
    this.id,
    required this.billId,
    required this.itemId,
    required this.modelId,
    required this.createdAt,
    this.updatedAt,
  });

  factory OrderModelEntity.empty() {
    return OrderModelEntity(
      id: null,
      billId: 0,
      itemId: 0,
      modelId: 0,
      createdAt: '',
      updatedAt: null,
    );
  }

  OrderModelEntity copyWith({
    int? id,
    int? billId,
    int? itemId,
    int? modelId,
    String? createdAt,
    String? updatedAt,
  }) {
    return OrderModelEntity(
      id: id ?? this.id,
      billId: billId ?? this.billId,
      itemId: itemId ?? this.itemId,
      modelId: modelId ?? this.modelId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'billId': billId,
      'itemId': itemId,
      'modelId': modelId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  @override
  List<Object?> get props => [
    id,
    billId,
    itemId,
    modelId,
    createdAt,
    updatedAt,
  ];
}
