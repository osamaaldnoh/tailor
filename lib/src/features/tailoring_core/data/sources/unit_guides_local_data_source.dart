import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/unit_guide_model.dart';

abstract class UnitGuidesLocalDataSource {
  Future<List<UnitGuideModel>> fetchAllUnitGuides();
  Future<int> addUnitGuide(UnitGuideModel model);
  Future<bool> updateUnitGuide(UnitGuideModel model);
  Future<int> deleteUnitGuide(int id);
}

class UnitGuidesLocalDataSourceImpl implements UnitGuidesLocalDataSource {
  @override
  Future<int> addUnitGuide(UnitGuideModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.unitGuideTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteUnitGuide(int id) async {
    try {
      final db = AppDatabase();

      // التحقق من وجود عمليات مرتبطة قبل الحذف
      final items = await db.fetchAll(db.itemTable);
      if (items.any((item) => item.id == id)) {
        throw LocalDBException(
          "لا يمكن حذف دليل الوحدات لوجود أصناف مرتبطة به",
        );
      }

      return db.deleteSingleById(db.unitGuideTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<UnitGuideModel>> fetchAllUnitGuides() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.unitGuideTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateUnitGuide(UnitGuideModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.unitGuideTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
