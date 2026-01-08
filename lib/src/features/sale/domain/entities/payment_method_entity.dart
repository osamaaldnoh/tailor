import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

class PaymentMethodEntity extends Equatable {
  final int? id;
  final String methodName;

  const PaymentMethodEntity({this.id, required this.methodName});

  factory PaymentMethodEntity.empty() {
    return const PaymentMethodEntity(id: null, methodName: '');
  }

  PaymentMethodEntity copyWith({int? id, String? methodName}) {
    return PaymentMethodEntity(
      id: id ?? this.id,
      methodName: methodName ?? this.methodName,
    );
  }

  @override
  List<Object?> get props => [id, methodName];
}
