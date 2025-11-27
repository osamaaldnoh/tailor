import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/size_guide_model.dart';

abstract class SizeGuidesLocalDataSource {
  Future<List<SizeGuideModel>> fetchAllSizeGuides();
  Future<int> addSizeGuide(SizeGuideModel model);
  Future<bool> updateSizeGuide(SizeGuideModel model);
  Future<int> deleteSizeGuide(int id);
}

class SizeGuidesLocalDataSourceImpl implements SizeGuidesLocalDataSource {
  @override
  Future<int> addSizeGuide(SizeGuideModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.sizeGuideTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteSizeGuide(int id) async {
    try {
      final db = AppDatabase();

      // التحقق من وجود عمليات مرتبطة قبل الحذف
      final items = await db.fetchAll(db.itemTable);
      if (items.any((item) => item.id == id)) {
        throw LocalDBException(
          "لا يمكن حذف دليل المقاسات لوجود أصناف مرتبطة به",
        );
      }

      return db.deleteSingleById(db.sizeGuideTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<SizeGuideModel>> fetchAllSizeGuides() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.sizeGuideTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateSizeGuide(SizeGuideModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.sizeGuideTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
