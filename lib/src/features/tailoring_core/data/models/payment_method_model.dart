import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/payment_method_entity.dart';

part 'payment_method_model.g.dart';

@JsonSerializable()
class PaymentMethodModel extends PaymentMethodEntity {
  const PaymentMethodModel({super.id, required super.methodName});

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentMethodModelToJson(this);

  factory PaymentMethodModel.fromEntity(PaymentMethodEntity entity) {
    return PaymentMethodModel(id: entity.id, methodName: entity.methodName);
  }

  PaymentMethodTableCompanion toCompanion() {
    return PaymentMethodTableCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      methodName: Value(methodName),
    );
  }
}
