import 'package:drift/drift.dart';
import 'package:tailoring/src/features/orders/data/models/order_option_model.dart';

@UseRowClass(OrderOptionModel)
class OrderOptionTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get billId => integer()();
  IntColumn get itemId => integer()();
  IntColumn get sewingOptionsId => integer()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text().nullable()();
}
