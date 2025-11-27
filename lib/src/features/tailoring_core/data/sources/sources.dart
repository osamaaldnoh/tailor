import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/clothing_type_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_group_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_category_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/sewing_option_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/size_guide_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/unit_guide_model.dart';

abstract class TailoringCoreLocalDataSource {
  // --- Get All ---
  Future<List<ClothingTypeModel>> getAllClothingTypes();
  Future<List<ModelModel>> getAllModels();
  Future<List<ModelCategoryModel>> getAllModelCategories();
  Future<List<SizeGuideModel>> getAllSizeGuides();
  Future<List<SewingOptionModel>> getAllSewingOptions();
  Future<List<UnitGuideModel>> getAllUnitGuides();
  Future<List<ItemGroupModel>> getItemGroups();
  Future<List<ItemModel>> getItems();

  // --- Add ---
  Future<int> addItem(ItemModel model);
  Future<int> addItemGroup(ItemGroupModel model);
  Future<int> addClothingType(ClothingTypeModel model);
  Future<int> addModel(ModelModel model);
  Future<int> addModelCategory(ModelCategoryModel model);
  Future<int> addSizeGuide(SizeGuideModel model);
  Future<int> addSewingOption(SewingOptionModel model);
  Future<int> addUnitGuide(UnitGuideModel model);

  // --- Update ---
  Future<bool> updateItem(ItemModel item);
  Future<bool> updateItemGroup(ItemGroupModel model);
  Future<bool> updateClothingType(ClothingTypeModel model);
  Future<bool> updateModel(ModelModel model);
  Future<bool> updateModelCategory(ModelCategoryModel model);
  Future<bool> updateSizeGuide(SizeGuideModel model);
  Future<bool> updateSewingOption(SewingOptionModel model);
  Future<bool> updateUnitGuide(UnitGuideModel model);

  // --- Delete ---
  Future<int> deletItemGroup(int id);
  Future<int> deleteItem(int id);
  Future<int> deleteClothingType(int id);
  Future<int> deleteModel(int id);
  Future<int> deleteModelCategory(int id);
  Future<int> deleteSizeGuide(int id);
  Future<int> deleteSewingOption(int id);
  Future<int> deleteUnitGuide(int id);
}

class TailoringCoreLocalDataSourceImpl implements TailoringCoreLocalDataSource {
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
  Future<List<ClothingTypeModel>> getAllClothingTypes() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.clothingTypeTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ModelCategoryModel>> getAllModelCategories() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.modelCategoryTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ModelModel>> getAllModels() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.modelTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<SewingOptionModel>> getAllSewingOptions() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.sewingOptionTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<SizeGuideModel>> getAllSizeGuides() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.sizeGuideTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<UnitGuideModel>> getAllUnitGuides() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.unitGuideTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ItemGroupModel>> getItemGroups() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.itemGroupTable);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<List<ItemModel>> getItems() async {
    try {
      final db = AppDatabase();
      return await db.fetchAll(db.itemTable);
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

  @override
  Future<bool> updateModel(ModelModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.modelTable, model.toCompanion());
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

  @override
  Future<bool> updateSewingOption(SewingOptionModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.sewingOptionTable, model.toCompanion());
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

  @override
  Future<bool> updateUnitGuide(UnitGuideModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.unitGuideTable, model.toCompanion());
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

  @override
  Future<int> addItemGroup(ItemGroupModel model) async {
    try {
      final db = AppDatabase();
      final response = await db.saveSingle(
        db.itemGroupTable,
        model.toCompanion(),
      );
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deletItemGroup(int id) async {
    try {
      final db = AppDatabase();

      // التحقق من وجود أصناف مرتبطة قبل الحذف
      final items = await db.fetchAll(db.itemTable);
      if (items.any((item) => item.itemGroupId == id)) {
        throw LocalDBException(
          "لا يمكن حذف مجموعة الأصناف لوجود أصناف مرتبطة بها",
        );
      }

      return db.deleteSingleById(db.itemGroupTable, (tbl) => tbl.id, id);
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  @override
  Future<int> deleteItem(int id) async {
    try {
      final db = AppDatabase();

      return db.deleteSingleById(db.itemTable, (tbl) => tbl.id, id);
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

  @override
  Future<bool> updateItemGroup(ItemGroupModel model) async {
    try {
      final db = AppDatabase();
      return db.updateSingle(db.itemGroupTable, model.toCompanion());
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}
