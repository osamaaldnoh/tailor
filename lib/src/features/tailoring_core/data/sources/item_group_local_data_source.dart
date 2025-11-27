import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_group_model.dart';

abstract class ItemGroupLocalDataSource {
  Future<List<ItemGroupModel>> fetchAllItemGroups();
  Future<int> addItemGroup(ItemGroupModel model);
  Future<bool> updateItemGroup(ItemGroupModel model);
  Future<int> deleteItemGroup(int id);
}

class ItemGroupLocalDataSourceImpl implements ItemGroupLocalDataSource {
  @override
  Future<int> addItemGroup(ItemGroupModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.itemGroupTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteItemGroup(int id) async {
    try {
      final db = AppDatabase();

      // التحقق من وجود عمليات مرتبطة قبل الحذف
      final items = await db.fetchAll(db.itemTable);
      if (items.any((item) => item.itemGroupId == id)) {
        throw LocalDBException("لا يمكن حذف المجموعة لوجود أصناف مرتبطة به");
      }

      return db.deleteSingleById(db.itemGroupTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ItemGroupModel>> fetchAllItemGroups() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.itemGroupTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateItemGroup(ItemGroupModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.itemGroupTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
