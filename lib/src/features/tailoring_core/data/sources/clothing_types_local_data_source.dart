import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/clothing_type_model.dart';

abstract class ClothingTypesLocalDataSource {
  Future<List<ClothingTypeModel>> fetchAllClothingTypes();
  Future<int> addClothingType(ClothingTypeModel model);
  Future<bool> updateClothingType(ClothingTypeModel model);
  Future<int> deleteClothingType(int id);
}

class ClothingTypesLocalDataSourceImpl implements ClothingTypesLocalDataSource {
  @override
  Future<int> addClothingType(ClothingTypeModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.clothingTypeTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteClothingType(int id) async {
    try {
      final db = AppDatabase();

      // التحقق من وجود عمليات مرتبطة قبل الحذف
      final models = await db.fetchAll(db.modelTable);
      if (models.any((model) => model.id == id)) {
        throw LocalDBException(
          "لا يمكن حذف نوع الملابس لوجود موديلات مرتبطة به",
        );
      }

      return db.deleteSingleById(db.clothingTypeTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ClothingTypeModel>> fetchAllClothingTypes() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.clothingTypeTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateClothingType(ClothingTypeModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.clothingTypeTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
