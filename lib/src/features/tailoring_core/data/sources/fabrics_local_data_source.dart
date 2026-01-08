import 'package:drift/drift.dart';
import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/fabrics_model.dart';

abstract class FabricsLocalDataSource {
  Future<List<FabricsModel>> fetchAllFabrics();
  Future<List<FabricsModel>> fetchFabricsByCategory(int categoryId);
  Future<int> addFabric(FabricsModel model);
  Future<bool> updateFabric(FabricsModel model);
  Future<int> deleteFabric(int id);
  Future<FabricsModel?> getFabricById(int id);
  Future<List<FabricsModel>> searchFabrics(String query);

  // أضف هذه الدوال إلى الواجهة
  Future<bool> checkFabricCodeExists(String fabricCode, {int? excludeId});
  Future<List<FabricsModel>> fetchActiveFabrics();
  Future<int> countFabricsByCategory(int categoryId);
}

class FabricsLocalDataSourceImpl implements FabricsLocalDataSource {
  @override
  Future<int> addFabric(FabricsModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.fabricsTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteFabric(int id) async {
    try {
      final db = AppDatabase();
      return db.deleteSingleById(db.fabricsTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<FabricsModel>> fetchAllFabrics() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.fabricsTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<FabricsModel>> fetchFabricsByCategory(int categoryId) async {
    try {
      final db = AppDatabase();
      final query =
          db.select(db.fabricsTable)
            ..where((tbl) => tbl.fabricCategoryId.equals(categoryId))
            ..where((tbl) => tbl.isDeleted.equals(false));
      final List<FabricsModel> results = await query.get();
      return results;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<bool> updateFabric(FabricsModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.fabricsTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<FabricsModel?> getFabricById(int id) async {
    try {
      final db = AppDatabase();
      return db.fetchSingle(db.fabricsTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<FabricsModel>> searchFabrics(String query) async {
    try {
      final db = AppDatabase();
      final searchTerm = '%$query%';
      final searchQuery =
          db.select(db.fabricsTable)
            ..where(
              (tbl) =>
                  tbl.fabricCode.like(searchTerm) |
                  tbl.fabricName.like(searchTerm),
            )
            ..where((tbl) => tbl.isDeleted.equals(false));
      return await searchQuery.get();
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  // دوال إضافية مفيدة
  Future<List<FabricsModel>> fetchActiveFabrics() async {
    try {
      final db = AppDatabase();
      final query = db.select(db.fabricsTable)
        ..where((tbl) => tbl.isDeleted.equals(false));
      return await query.get();
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  Future<int> countFabricsByCategory(int categoryId) async {
    try {
      final db = AppDatabase();
      final query =
          db.select(db.fabricsTable)
            ..where((tbl) => tbl.fabricCategoryId.equals(categoryId))
            ..where((tbl) => tbl.isDeleted.equals(false));
      return await query.get().then((list) => list.length);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  Future<bool> checkFabricCodeExists(
    String fabricCode, {
    int? excludeId,
  }) async {
    try {
      final db = AppDatabase();
      var query =
          db.select(db.fabricsTable)
            ..where((tbl) => tbl.fabricCode.equals(fabricCode))
            ..where((tbl) => tbl.isDeleted.equals(false));

      if (excludeId != null) {
        query = query..where((tbl) => tbl.id.equals(excludeId));
      }

      final result = await query.getSingleOrNull();
      return result != null;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
