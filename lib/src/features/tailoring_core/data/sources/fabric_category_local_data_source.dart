import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/fabric_category_model.dart';

abstract class FabricCategoryLocalDataSource {
  Future<List<FabricCategoryModel>> fetchAllFabricCategories();
  Future<int> addFabricCategory(FabricCategoryModel model);
  Future<bool> updateFabricCategory(FabricCategoryModel model);
  Future<int> deleteFabricCategory(int id);
  Future<FabricCategoryModel?> getFabricCategoryById(int id);
}

class FabricCategoryLocalDataSourceImpl
    implements FabricCategoryLocalDataSource {
  @override
  Future<int> addFabricCategory(FabricCategoryModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.fabricCategoryTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteFabricCategory(int id) async {
    try {
      final db = AppDatabase();

      // التحقق من وجود أقمشة مرتبطة قبل الحذف
      final fabrics = await db.fetchAll(db.fabricsTable);
      if (fabrics.any((fabric) => fabric.fabricCategoryId == id)) {
        throw LocalDBException("لا يمكن حذف الفئة لوجود أقمشة مرتبطة بها");
      }

      return db.deleteSingleById(db.fabricCategoryTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<FabricCategoryModel>> fetchAllFabricCategories() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.fabricCategoryTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateFabricCategory(FabricCategoryModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.fabricCategoryTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<FabricCategoryModel?> getFabricCategoryById(int id) async {
    try {
      final db = AppDatabase();
      return db.fetchSingle(db.fabricCategoryTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
