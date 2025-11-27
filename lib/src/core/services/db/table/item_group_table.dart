import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_group_model.dart';

@UseRowClass(ItemGroupModel)
class ItemGroupTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get code => integer().nullable()();
  TextColumn get name => text()();
  IntColumn get type => integer().nullable()();
  IntColumn get parent => integer().nullable()();
  TextColumn get note => text()();
  BoolColumn get status => boolean()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}
