import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_unit_model.dart';

abstract class ItemUnitsLocalDataSource {
  Future<List<ItemUnitModel>> fetchAllItemUnits();
  Future<int> addItemUnit(ItemUnitModel model);
  Future<bool> updateItemUnit(ItemUnitModel model);
  Future<int> deleteItemUnit(int id);
}

class ItemUnitsLocalDataSourceImpl implements ItemUnitsLocalDataSource {
  @override
  Future<int> addItemUnit(ItemUnitModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.itemUnitTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteItemUnit(int id) async {
    try {
      final db = AppDatabase();

      return db.deleteSingleById(db.itemUnitTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ItemUnitModel>> fetchAllItemUnits() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.itemUnitTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateItemUnit(ItemUnitModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.itemUnitTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
