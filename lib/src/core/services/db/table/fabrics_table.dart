import 'package:drift/drift.dart';
import 'package:tailoring/src/core/utils/color_converter.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/fabrics_model.dart';

@UseRowClass(FabricsModel)
class FabricsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fabricCode => text()();
  TextColumn get fabricName => text()();
  BlobColumn get image => blob().nullable()();
  IntColumn get fabricCategoryId => integer()();
  TextColumn get colors => text().map(const ColorListConverter())();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}
