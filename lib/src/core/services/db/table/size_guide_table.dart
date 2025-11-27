import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/size_guide_model.dart';

@UseRowClass(SizeGuideModel)
class SizeGuideTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sizeName => text()();
  TextColumn get notes => text().nullable()();
  BoolColumn get status => boolean()();
  IntColumn get sizeGroupId => integer().nullable()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}
