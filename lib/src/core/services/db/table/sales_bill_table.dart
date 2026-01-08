import 'package:drift/drift.dart';
import 'package:tailoring/src/features/sale/data/models/sales_bill_model.dart';

@UseRowClass(SalesBillModel)
class SalesBillTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get customerId => integer()();
  TextColumn get invoiceDate => text()();
  RealColumn get subTotal => real()();
  RealColumn get totalTax => real()();
  IntColumn get paymentMethodId => integer()();
  RealColumn get totalDiscount => real()();
  RealColumn get grandTotal => real()();
  TextColumn get notes => text()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text().nullable()();
  TextColumn get deletedAt => text().nullable()();
  IntColumn get createdBy => integer().nullable()();
  IntColumn get updatedBy => integer().nullable()();
}
