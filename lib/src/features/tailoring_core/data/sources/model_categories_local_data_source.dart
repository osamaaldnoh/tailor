import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_category_model.dart';

abstract class ModelCategoriesLocalDataSource {
  Future<List<ModelCategoryModel>> fetchAllModelCategories();
  Future<int> addModelCategory(ModelCategoryModel model);
  Future<bool> updateModelCategory(ModelCategoryModel model);
  Future<int> deleteModelCategory(int id);
}

class ModelCategoriesLocalDataSourceImpl
    implements ModelCategoriesLocalDataSource {
  @override
  Future<int> addModelCategory(ModelCategoryModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.modelCategoryTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteModelCategory(int id) async {
    try {
      final db = AppDatabase();

      // التحقق من وجود عمليات مرتبطة قبل الحذف
      final models = await db.fetchAll(db.modelTable);
      if (models.any((model) => model.id == id)) {
        throw LocalDBException(
          "لا يمكن حذف فئة الموديل لوجود موديلات مرتبطة بها",
        );
      }

      return db.deleteSingleById(db.modelCategoryTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ModelCategoryModel>> fetchAllModelCategories() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.modelCategoryTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateModelCategory(ModelCategoryModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.modelCategoryTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
