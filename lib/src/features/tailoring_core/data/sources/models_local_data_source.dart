import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_model.dart';

abstract class ModelsLocalDataSource {
  Future<List<ModelModel>> fetchAllModels();
  Future<int> addModel(ModelModel model);
  Future<bool> updateModel(ModelModel model);
  Future<int> deleteModel(int id);
}

class ModelsLocalDataSourceImpl implements ModelsLocalDataSource {
  @override
  Future<int> addModel(ModelModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(db.modelTable, model.toCompanion());
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteModel(int id) async {
    try {
      final db = AppDatabase();

      // التحقق من وجود عمليات مرتبطة قبل الحذف
      final items = await db.fetchAll(db.itemTable);
      if (items.any((item) => item.id == id)) {
        throw LocalDBException("لا يمكن حذف الموديل لوجود أصناف مرتبطة به");
      }

      return db.deleteSingleById(db.modelTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ModelModel>> fetchAllModels() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.modelTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateModel(ModelModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.modelTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
