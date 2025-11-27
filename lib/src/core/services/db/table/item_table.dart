import 'package:drift/drift.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_model.dart';

@UseRowClass(ItemModel)
class ItemTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemGroupId => integer()();
  IntColumn get itemCode => integer()();
  TextColumn get name => text()();
  TextColumn get enName => text().nullable()();
  IntColumn get type => integer()();
  IntColumn get itemLimit => integer()();
  BlobColumn get itemImage => blob().nullable()();
  BoolColumn get isExpire => boolean()();
  IntColumn get notifyBefore => integer()();
  BoolColumn get hasTax => boolean()();
  RealColumn get taxRate => real()();
  BoolColumn get isStopped => boolean()();
  TextColumn get stopDate => text()();
  TextColumn get itemDescription => text()();
  TextColumn get itemCompany => text().nullable()();
  BoolColumn get hasAlternated => boolean()();
  TextColumn get itemBarcode => text()();
  TextColumn get createdAt => text()();
  IntColumn get createdBy => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}
