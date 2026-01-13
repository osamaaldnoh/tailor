import 'package:drift/drift.dart';
import 'package:tailoring/src/features/orders/data/models/order_detail_model.dart';

@UseRowClass(OrderDetailModel)
class OrderDetailTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get billId => integer()();
  IntColumn get fabricId => integer()();
  RealColumn get qty => real()();
  RealColumn get unitPrice => real()();
  RealColumn get rowTotal => real()();
  IntColumn get status => integer()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
}
