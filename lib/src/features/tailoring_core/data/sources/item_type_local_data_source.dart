import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/items_types_model.dart';

abstract class ItemTypesLocalDataSource {
  Future<List<ItemsTypesModel>> fetchAllItemTypes();
  Future<int> addItemType(ItemsTypesModel model);
  Future<bool> updateItemType(ItemsTypesModel model);
  Future<int> deleteItemType(int id);
}

class ItemTypesLocalDataSourceImpl implements ItemTypesLocalDataSource {
  @override
  Future<int> addItemType(ItemsTypesModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.itemsTypesTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteItemType(int id) async {
    try {
      final db = AppDatabase();

      return db.deleteSingleById(db.itemsTypesTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ItemsTypesModel>> fetchAllItemTypes() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.itemsTypesTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateItemType(ItemsTypesModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.itemsTypesTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
