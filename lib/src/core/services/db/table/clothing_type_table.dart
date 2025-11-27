import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/clothing_type_model.dart';

@UseRowClass(ClothingTypeModel)
class ClothingTypeTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get typeName => text()();
  TextColumn get notes => text().nullable()();
  BoolColumn get status => boolean()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}
