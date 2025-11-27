import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/items_types_model.dart';

@UseRowClass(ItemsTypesModel)
class ItemsTypesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get typyName => text()();
  TextColumn get typeCode => text().nullable()();
  TextColumn get typeDescription => text().nullable()();
  BoolColumn get status => boolean().nullable()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}
