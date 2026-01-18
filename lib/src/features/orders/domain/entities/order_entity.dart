import 'package:equatable/equatable.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/orders_bill_entity.dart';

class OrderEntity extends Equatable {
  final OrderBillEntity bill;
  final List<OrderDetailEntity> details;
  final List<OrderSizeEntity> sizes;
  final List<OrderModelEntity> models;
  final List<OrderOptionEntity> options;

  const OrderEntity({
    required this.bill,
    required this.details,
    required this.sizes,
    required this.models,
    required this.options,
  });

  factory OrderEntity.empty() {
    return OrderEntity(
      bill: OrderBillEntity.empty(),
      details: [],
      sizes: [],
      models: [],
      options: [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bill': bill.toString(),
      'details': details.map((e) => e.toJson()).toList(),
      'sizes': sizes.map((e) => e.toJson()).toList(),
      'models': models.map((e) => e.toJson()).toList(),
      'options': options.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [bill, details, sizes, models, options];
}
