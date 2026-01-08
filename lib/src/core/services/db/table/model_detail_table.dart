import 'package:drift/drift.dart';
import 'package:tailoring/src/features/sale/data/models/model_detail_model.dart';

@UseRowClass(ModelDetailModel)
class ModelDetailTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get billId => integer()();
  IntColumn get itemId => integer()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get modelId => integer()();
}
