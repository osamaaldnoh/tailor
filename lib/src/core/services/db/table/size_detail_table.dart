import 'package:drift/drift.dart';
import 'package:tailoring/src/features/sale/data/models/size_detail_model.dart';

@UseRowClass(SizeDetailModel)
class SizeDetailTable extends Table {
  IntColumn get billId => integer()();
  IntColumn get createdBy => integer().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  IntColumn get itemId => integer()();
  IntColumn get sizeDetailsId => integer().autoIncrement()();
  IntColumn get sizeId => integer()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text().nullable()();
  TextColumn get deletedAt => text().nullable()();
}
