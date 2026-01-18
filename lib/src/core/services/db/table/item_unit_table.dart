import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_unit_model.dart';

@UseRowClass(ItemUnitModel)
class ItemUnitTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer()();
  IntColumn get itemUnitId => integer()();
  IntColumn get unitFactor => integer().nullable()();
  IntColumn get wholeordersprice => integer()();
  IntColumn get retailPrice => integer()();
  IntColumn get spacialPrice => integer().nullable()();
  IntColumn get intialCost => integer()();
  IntColumn get itemDiscount => integer()();
  TextColumn get unitBarcode => text()();
  BoolColumn get stopBarcode => boolean().nullable()();
  BoolColumn get unitBuy => boolean().nullable()();
  BoolColumn get unitorders => boolean().nullable()();
  BoolColumn get unitStop => boolean().nullable()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}
