import 'package:drift/drift.dart';
import 'package:tailoring/src/features/orders/data/models/order_model_model.dart';

@UseRowClass(OrderModelModel)
class OrderModelTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get billId => integer()();
  IntColumn get itemId => integer()();
  IntColumn get modelId => integer()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text().nullable()();
}
