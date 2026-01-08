import 'package:drift/drift.dart';
import 'package:tailoring/src/features/sale/data/models/sale_detail_model.dart';

@UseRowClass(SaleDetailModel)
class SaleDetailTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get billId => integer()();
  RealColumn get qty => real()();
  RealColumn get unitPrice => real()();
  RealColumn get rowTotal => real()();
  IntColumn get status => integer()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text().nullable()();
  TextColumn get deletedAt => text().nullable()();
  IntColumn get createdBy => integer().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  IntColumn get itemId => integer()();
}
