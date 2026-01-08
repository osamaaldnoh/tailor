import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/fabric_category_model.dart';

@UseRowClass(FabricCategoryModel)
class FabricCategoryTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get note => text().nullable()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}
