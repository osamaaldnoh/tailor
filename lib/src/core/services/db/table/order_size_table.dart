import 'package:drift/drift.dart';
import 'package:tailoring/src/features/orders/data/models/order_size_model.dart';

@UseRowClass(OrderSizeModel)
class OrderSizeTable extends Table {
  IntColumn get sizeDetailsId => integer().autoIncrement()();
  IntColumn get billId => integer()();
  IntColumn get itemId => integer()();
  IntColumn get sizeId => integer()();
  RealColumn get sizeValue => real()();
  IntColumn get sizeGuideId => integer()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
}
