import 'dart:io';
import 'dart:ui';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:drift_dev/api/migrations.dart';
import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/services/db/table/clothing_type_table.dart';
import 'package:tailoring/src/core/services/db/table/fabric_category_table.dart';
import 'package:tailoring/src/core/services/db/table/fabrics_table.dart';
import 'package:tailoring/src/core/services/db/table/item_group_table.dart';
import 'package:tailoring/src/core/services/db/table/item_table.dart';
import 'package:tailoring/src/core/services/db/table/item_unit_table.dart';
import 'package:tailoring/src/core/services/db/table/items_types_table.dart';
import 'package:tailoring/src/core/services/db/table/model_category_table.dart';
import 'package:tailoring/src/core/services/db/table/order_model_table.dart';
import 'package:tailoring/src/core/services/db/table/model_table.dart';
import 'package:tailoring/src/core/services/db/table/order_option_table.dart';
import 'package:tailoring/src/core/services/db/table/payment_method_table.dart';
import 'package:tailoring/src/core/services/db/table/order_detail_table.dart';
import 'package:tailoring/src/core/services/db/table/order_bill_table.dart';
import 'package:tailoring/src/core/services/db/table/sewing_option_table.dart';
import 'package:tailoring/src/core/services/db/table/order_size_table.dart';
import 'package:tailoring/src/core/services/db/table/size_guide_table.dart';
import 'package:tailoring/src/core/services/db/table/unit_guide_table.dart';
import 'package:tailoring/src/core/utils/color_converter.dart';
import 'package:tailoring/src/features/orders/data/models/order_bill_model.dart';
import 'package:tailoring/src/features/orders/data/models/order_detail_model.dart';
import 'package:tailoring/src/features/orders/data/models/order_model_model.dart';
import 'package:tailoring/src/features/orders/data/models/order_option_model.dart';
import 'package:tailoring/src/features/orders/data/models/order_size_model.dart';
import 'package:tailoring/src/features/sale/data/models/model_detail_model.dart';
import 'package:tailoring/src/features/sale/data/models/payment_method_model.dart';
import 'package:tailoring/src/features/sale/data/models/sale_detail_model.dart';
import 'package:tailoring/src/features/sale/data/models/sales_bill_model.dart';
import 'package:tailoring/src/features/sale/data/models/size_detail_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/clothing_type_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/fabric_category_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/fabrics_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_group_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_unit_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/items_types_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_category_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/sewing_option_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/size_guide_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/unit_guide_model.dart';

part 'app_db.g.dart';

@DriftDatabase(
  tables: [
    ClothingTypeTable,
    ItemTable,
    ItemGroupTable,
    ModelCategoryTable,
    ModelTable,
    SewingOptionTable,
    SizeGuideTable,
    UnitGuideTable,
    ItemUnitTable,
    ItemsTypesTable,
    FabricCategoryTable,
    FabricsTable,
    OrderBillTable,
    OrderDetailTable,
    OrderModelTable,
    OrderOptionTable,
    OrderSizeTable,
    PaymentMethodTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  static final AppDatabase _instance = AppDatabase._();

  // استخدام factory لإنشاء المثيل
  factory AppDatabase() {
    return _instance;
  }

  // تأكد من أن هذه هي الدالة الخاصة بفتح الاتصال
  AppDatabase._() : super(_openConnection());

  // رقم النسخة الخاصة بقاعدة البيانات
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      // عند إنشاء قاعدة البيانات لأول مرة
      onCreate: (Migrator m) async {
        await m.createAll();
      },

      // عند ترقية النسخة
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          // يمكنك إضافة كود للترقية هنا إذا كان لديك جداول جديدة
          //await m.addColumn(artist, artist.isActive);
        }
      },

      // للتحقق من هيكلية قاعدة البيانات خلال مرحلة التطوير
      beforeOpen: (details) async {
        if (kDebugMode) {
          await validateDatabaseSchema();
        }
      },
    );
  }

  Future<void> saveAll<T extends Table, D>(
    TableInfo<T, D> table,
    List<Insertable<D>> models,
  ) async {
    try {
      final db = AppDatabase();
      await db.batch((batch) {
        batch.insertAllOnConflictUpdate(table, models);
      });
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  Future<void> updateOrInsertAll<T extends Table, D>(
    TableInfo<T, D> table,
    List<Insertable<D>> models,
  ) async {
    try {
      final db = AppDatabase();
      await db.batch((batch) {
        batch.insertAllOnConflictUpdate(table, models);
      });
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  Future<D?> fetchSingle<T extends Table, D>(
    TableInfo<T, D> table,
    Expression<int> Function(T) idSelector,
    int id,
  ) async {
    try {
      D? model =
          await (select(table)
            ..where((tbl) => idSelector(tbl).equals(id))).getSingleOrNull();

      return model;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  Future<int> saveSingle<T extends Table, D>(
    TableInfo<T, D> table,
    Insertable<D> model,
  ) async {
    try {
      AppDatabase db = AppDatabase();
      var id = await db.into(table).insertOnConflictUpdate(model);
      return id;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  Future<List<D>> fetchAll<T extends Table, D>(TableInfo<T, D> table) async {
    try {
      final db = AppDatabase();
      return await db.select(table).get();
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  Future<List<D>> fetchAllWhereID<T extends Table, D>(
    TableInfo<T, D> table,
    Expression<int> Function(T) idSelector,
    int id,
  ) async {
    try {
      final db = AppDatabase();
      return await (db.select(table)
        ..where((tbl) => idSelector(tbl).equals(id))).get();
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  // update
  Future<bool> updateSingle<T extends Table, D>(
    TableInfo<T, D> table,
    Insertable<D> model,
  ) async {
    try {
      AppDatabase db = AppDatabase();
      var response = await db.update(table).replace(model);
      return response;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }

  // deleted
  Future<int> deleteSingleById<T extends Table, D>(
    TableInfo<T, D> table,
    Expression<int> Function(T) idSelector,
    int id,
  ) async {
    try {
      AppDatabase db = AppDatabase();
      var deletedRowsCount =
          await (db.delete(table)
            ..where((tbl) => idSelector(tbl).equals(id))).go();
      return deletedRowsCount;
    } catch (e) {
      throw LocalDBException(e.toString());
    }
  }
}

// فتح الاتصال بقاعدة البيانات
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
