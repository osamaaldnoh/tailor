import 'package:equatable/equatable.dart';

class OrderSizeEntity extends Equatable {
  final int? sizeDetailsId;
  final int billId;
  final int itemId;
  final int sizeId;
  final double sizeValue;
  final int sizeGuideId;
  final String createdAt;
  final int createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;

  const OrderSizeEntity({
    this.sizeDetailsId,
    required this.billId,
    required this.itemId,
    required this.sizeId,
    required this.sizeValue,
    required this.sizeGuideId,
    required this.createdAt,
    required this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
  });

  factory OrderSizeEntity.empty() {
    return OrderSizeEntity(
      sizeDetailsId: null,
      billId: 0,
      itemId: 0,
      sizeId: 0,
      sizeValue: 0.0,
      sizeGuideId: 0,
      createdAt: '',
      createdBy: 0,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
    );
  }

  OrderSizeEntity copyWith({
    int? sizeDetailsId,
    int? billId,
    int? itemId,
    int? sizeId,
    double? sizeValue,
    int? sizeGuideId,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
  }) {
    return OrderSizeEntity(
      sizeDetailsId: sizeDetailsId ?? this.sizeDetailsId,
      billId: billId ?? this.billId,
      itemId: itemId ?? this.itemId,
      sizeId: sizeId ?? this.sizeId,
      sizeValue: sizeValue ?? this.sizeValue,
      sizeGuideId: sizeGuideId ?? this.sizeGuideId,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sizeDetailsId': sizeDetailsId,
      'billId': billId,
      'itemId': itemId,
      'sizeId': sizeId,
      'sizeValue': sizeValue,
      'sizeGuideId': sizeGuideId,
      'createdAt': createdAt,
      'createdBy': createdBy,
      'updatedAt': updatedAt,
      'updatedBy': updatedBy,
      'deletedAt': deletedAt,
    };
  }

  @override
  List<Object?> get props => [
    sizeDetailsId,
    billId,
    itemId,
    sizeId,
    sizeValue,
    sizeGuideId,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
  ];
}
