import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/payment_method_model.dart';

@UseRowClass(PaymentMethodModel)
class PaymentMethodTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get methodName => text()();
}
