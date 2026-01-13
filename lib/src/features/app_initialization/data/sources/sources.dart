import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/items_types_model.dart';

abstract class AppInitializationLocalDataSource {
  Future<Unit> initializeDefaultItemTypes(List<ItemsTypesModel> models);
}

class AppInitializationLocalDataSourceImpl
    implements AppInitializationLocalDataSource {
  @override
  Future<Unit> initializeDefaultItemTypes(List<ItemsTypesModel> models) async {
    try {
      final db = AppDatabase();
      await db.saveAll(
        db.itemsTypesTable,
        models.map((model) => model.toCompanion()).toList(),
      );
      return unit;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
