import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_model.dart';

@UseRowClass(ModelModel)
class ModelTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get mcId => integer()();
  TextColumn get modelName => text()();
  BlobColumn get modelProfile => blob().nullable()();
  IntColumn get modelOrdering => integer().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get status => boolean()();
  TextColumn get description => text().nullable()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get videoUrl => text().nullable()();
  BoolColumn get isFeatured => boolean().withDefault(const Constant(false))();
}
