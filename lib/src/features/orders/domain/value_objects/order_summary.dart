import 'package:equatable/equatable.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/orders_bill_entity.dart';

class OrderSummary extends Equatable {
  final OrderBillEntity? bill;
  final List<OrderDetailEntity> details;
  final List<OrderSizeEntity> sizes;
  final List<OrderModelEntity> models;
  final List<OrderOptionEntity> options;
  final double subTotal;
  final double tax;
  final double grandTotal;
  final DateTime createdAt;

  const OrderSummary({
    this.bill,
    required this.details,
    required this.sizes,
    required this.models,
    required this.options,
    required this.subTotal,
    required this.tax,
    required this.grandTotal,
    required this.createdAt,
  });

  factory OrderSummary.empty() {
    return OrderSummary(
      bill: null,
      details: [],
      sizes: [],
      models: [],
      options: [],
      subTotal: 0.0,
      tax: 0.0,
      grandTotal: 0.0,
      createdAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bill': bill?.toJson(),
      'details': details.map((e) => e.toJson()).toList(),
      'sizes': sizes.map((e) => e.toJson()).toList(),
      'models': models.map((e) => e.toJson()).toList(),
      'options': options.map((e) => e.toJson()).toList(),
      'subTotal': subTotal,
      'tax': tax,
      'grandTotal': grandTotal,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    bill,
    details,
    sizes,
    models,
    options,
    subTotal,
    tax,
    grandTotal,
    createdAt,
  ];
}
