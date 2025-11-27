import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/sewing_option_model.dart';

abstract class SewingOptionsLocalDataSource {
  Future<List<SewingOptionModel>> fetchAllSewingOptions();
  Future<int> addSewingOption(SewingOptionModel model);
  Future<bool> updateSewingOption(SewingOptionModel model);
  Future<int> deleteSewingOption(int id);
}

class SewingOptionsLocalDataSourceImpl implements SewingOptionsLocalDataSource {
  @override
  Future<int> addSewingOption(SewingOptionModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.sewingOptionTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteSewingOption(int id) async {
    try {
      final db = AppDatabase();

      // التحقق من وجود عمليات مرتبطة قبل الحذف
      final items = await db.fetchAll(db.itemTable);
      if (items.any((item) => item.id == id)) {
        throw LocalDBException(
          "لا يمكن حذف خياطة الخيار لوجود أصناف مرتبطة بها",
        );
      }

      return db.deleteSingleById(db.sewingOptionTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<SewingOptionModel>> fetchAllSewingOptions() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.sewingOptionTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateSewingOption(SewingOptionModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.sewingOptionTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
