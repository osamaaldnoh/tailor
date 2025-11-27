import 'package:dartz/dartz.dart';
import 'package:drift/drift.dart';
import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_unit_model.dart';

abstract class ItemsLocalDataSource {
  // Future<List<ItemGroupModel>> fetchItemGroups();
  Future<int> fetchItemCode(int? itemGroup);
  Future<List<ItemModel>> fetchAllItems();
  Future<Unit> addItemUnit(List<ItemUnitModel> models);
  Future<int> addItem(ItemModel model);
  // Future<int> addItemGroup(ItemGroupModel model);
  Future<bool> updateItem(ItemModel item);
  // Future<bool> updateItemGroup(ItemGroupModel model);
  // Future<int> deletItemGroup(int id);
  Future<int> deleteItem(int id);
}

class ItemsLocalDataSourceImpl implements ItemsLocalDataSource {
  @override
  Future<int> fetchItemCode(int? itemGroup) async {
    try {
      if (itemGroup == null) {
        throw LocalDBException("itemGroup cannot be null");
      }

      final db = AppDatabase();

      final result =
          await db
              .customSelect(
                '''
      SELECT COALESCE(MAX(item_code), 0) AS max_code 
      FROM item_table 
      WHERE item_group_id = ?
      ''',
                variables: [Variable<int>(itemGroup)],
              )
              .getSingle();

      final maxCode = result.readNullable<int>('max_code') ?? 0;

      int nextItemCode;
      if (maxCode == 0) {
        nextItemCode = itemGroup * 10000 + 1;
      } else {
        nextItemCode = maxCode + 1;
      }

      print("Next Item Code: $nextItemCode");
      return nextItemCode;
    } catch (e) {
      print("Error in fetchItemCode: ${e.toString()}");
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<Unit> addItemUnit(List<ItemUnitModel> models) async {
    try {
      final db = AppDatabase();
      await db.saveAll(
        db.itemUnitTable,
        models.map((unit) => unit.toCompanion()).toList(),
      );
      return unit;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> addItem(ItemModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(db.itemTable, model.toCompanion());
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  // @override
  // Future<int> addItemGroup(ItemGroupModel model) async {
  //   try {
  //     final db = AppDatabase();
  //     final response = await db.saveSingle(
  //       db.itemGroupTable,
  //       model.toCompanion(),
  //     );
  //     return response;
  //   } catch (e) {
  //     throw LocalDBException(e.toString());
  //   }
  // }

  // @override
  // Future<int> deletItemGroup(int id) async {
  //   try {
  //     final db = AppDatabase();

  //     // التحقق من وجود أصناف مرتبطة قبل الحذف
  //     final items = await db.fetchAll(db.itemTable);
  //     if (items.any((item) => item.itemGroupId == id)) {
  //       throw LocalDBException(
  //         "لا يمكن حذف مجموعة الأصناف لوجود أصناف مرتبطة بها",
  //       );
  //     }

  //     return db.deleteSingleById(db.itemGroupTable, (tbl) => tbl.id, id);
  //   } catch (e) {
  //     throw LocalDBException(e.toString());
  //   }
  // }

  @override
  Future<int> deleteItem(int id) async {
    try {
      final db = AppDatabase();
      return db.deleteSingleById(db.itemTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  // @override
  // Future<List<ItemGroupModel>> fetchItemGroups() async {
  //   try {
  //     final db = AppDatabase();
  //     return await db.fetchAll(db.itemGroupTable);
  //   } catch (e) {
  //     throw LocalDBException(e.toString());
  //   }
  // }

  @override
  Future<List<ItemModel>> fetchAllItems() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.itemTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateItem(ItemModel item) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.itemTable, item.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  // @override
  // Future<bool> updateItemGroup(ItemGroupModel model) async {
  //   try {
  //     final db = AppDatabase();
  //     return db.updateSingle(db.itemGroupTable, model.toCompanion());
  //   } catch (e) {
  //     throw LocalDBException(e.toString());
  //   }
  // }
}
