import 'package:drift/drift.dart';
import 'package:tailoring/src/features/orders/data/models/order_bill_model.dart';

@UseRowClass(OrderBillModel)
// في app_db.dart
class OrderBillTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get customerId => integer()();
  TextColumn get invoiceDate => text()();
  IntColumn get paymentMethodId => integer()();
  RealColumn get subTotal => real()();
  RealColumn get totalTax => real()();
  RealColumn get totalDiscount => real()();
  RealColumn get grandTotal => real()();
  IntColumn get referenseNo => integer().nullable()();
  IntColumn get orderType => integer()();
  IntColumn get orderStatus => integer()();
  TextColumn get notes => text().nullable()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
}
