import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_category_model.dart';

@UseRowClass(ModelCategoryModel)
class ModelCategoryTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get mcName => text()();
  TextColumn get notes => text().nullable()();
  BoolColumn get status => boolean()();
  TextColumn get description => text().nullable()();
  BlobColumn get mcImage => blob().nullable()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isFeatured => boolean().withDefault(const Constant(false))();
}
