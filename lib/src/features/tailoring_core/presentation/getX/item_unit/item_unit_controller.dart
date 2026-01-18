// ItemUnitController
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/item_unit_usecases.dart';

class ItemUnitController extends GetxController {
  final FetchAllItemUnitUseCase _fetchItemUnitsUseCase;
  final AddItemUnitUseCase _addItemUnitUseCase;
  final UpdateItemUnitUseCase _updateItemUnitUseCase;
  final DeleteItemUnitUseCase _deleteItemUnitUseCase;

  ItemUnitController({
    required FetchAllItemUnitUseCase fetchItemUnitsUseCase,
    required AddItemUnitUseCase addItemUnitUseCase,
    required UpdateItemUnitUseCase updateItemUnitUseCase,
    required DeleteItemUnitUseCase deleteItemUnitUseCase,
  }) : _fetchItemUnitsUseCase = fetchItemUnitsUseCase,
       _addItemUnitUseCase = addItemUnitUseCase,
       _updateItemUnitUseCase = updateItemUnitUseCase,
       _deleteItemUnitUseCase = deleteItemUnitUseCase;

  List<ItemUnitEntity> itemUnits = [];
  bool isLoading = false;

  @override
  void onReady() {
    fetchItemUnits();
    super.onReady();
  }

  Future<void> fetchItemUnits() async {
    isLoading = true;
    update();

    final response = await _fetchItemUnitsUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل وحدات القياس",
          toastType: ToastType.error,
        );
      },
      (data) {
        itemUnits.assignAll(data);
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateItemUnit({
    required bool isEditing,
    required ItemUnitEntity itemUnit,
  }) async {
    final isExist = itemUnits.any((existingItemUnit) {
      final sameName = existingItemUnit.itemUnitId == itemUnit.itemUnitId;
      final isSameItemUnit = isEditing && existingItemUnit.id == itemUnit.id;
      return sameName && !isSameItemUnit;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "وحدة القياس موجودة مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateItemUnitUseCase.call(itemUnit)
            : await _addItemUnitUseCase.call(itemUnit);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchItemUnits();
        return true;
      },
    );
  }

  Future<void> deleteItemUnit(int id) async {
    final response = await _deleteItemUnitUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في حذف وحدة القياس",
        );
      },
      (_) {
        fetchItemUnits();
      },
    );
  }

  // الحصول على سعر التجزئة للوحدة
  int getRetailPrice(int itemId) {
    final unit = itemUnits.firstWhere(
      (unit) => unit.itemId == itemId && unit.unitorders == true,
      orElse: () => ItemUnitEntity.empty(),
    );

    return unit.retailPrice;
  }

  ItemUnitEntity findUnitById(int id) {
    return itemUnits.firstWhere(
      (unit) => unit.id == id,
      orElse: () => ItemUnitEntity.empty(),
    );
  }

  ItemUnitEntity findUnitByItemId(int itemId) {
    return itemUnits.firstWhere(
      (unit) => unit.itemId == itemId,
      orElse: () => ItemUnitEntity.empty(),
    );
  }

  // // ========== دوال الاستعلام ==========

  // // الحصول على وحدات صنف معين
  // List<ItemUnitEntity> getUnitsByItemId(int itemId) {
  //   return itemUnits.where((unit) => unit.itemId == itemId).toList();
  // }

  // // الحصول على الوحدة الرئيسية للصنف
  // ItemUnitEntity? getMainUnitForItem(int itemId) {
  //   return itemUnits.firstWhereOrNull(
  //     (unit) => unit.itemId == itemId && unit.unitFactor == 1,
  //   );
  // }

  // // الحصول على وحدات القياس المتاحة للطلب
  // List<ItemUnitEntity> getAvailableUnitsForOrder(int itemId) {
  //   return getUnitsByItemId(itemId).where((unit) => unit.isAvailableForOrder()).toList();
  // }

  // // الحصول على وحدات القياس المتاحة للبيع
  // List<ItemUnitEntity> getAvailableUnitsForSale(int itemId) {
  //   return getUnitsByItemId(itemId).where((unit) => unit.isAvailableForSale()).toList();
  // }

  // // الحصول على سعر الوحدة للطلب
  // int getUnitPriceForOrder(int itemId, int unitId) {
  //   final unit = itemUnits.firstWhereOrNull(
  //     (unit) => unit.itemId == itemId && unit.itemUnitId == unitId,
  //   );

  //   return unit?.getPriceForOrder() ?? 0;
  // }

  // // الحصول على سعر التجزئة للوحدة
  // int getRetailPrice(int itemId, int unitId) {
  //   final unit = itemUnits.firstWhereOrNull(
  //     (unit) => unit.itemId == itemId && unit.itemUnitId == unitId,
  //   );

  //   return unit?.retailPrice ?? 0;
  // }

  // // الحصول على السعر بعد الخصم
  // double getPriceAfterDiscount(int itemId, int unitId) {
  //   final unit = itemUnits.firstWhereOrNull(
  //     (unit) => unit.itemId == itemId && unit.itemUnitId == unitId,
  //   );

  //   return unit?.getPriceAfterDiscount() ?? 0.0;
  // }

  // // التحقق من وجود وحدات للصنف
  // bool hasUnitsForItem(int itemId) {
  //   return getUnitsByItemId(itemId).isNotEmpty;
  // }

  // // الحصول على الوحدة بواسطة الباركود
  // ItemUnitEntity? getUnitByBarcode(String barcode) {
  //   return itemUnits.firstWhereOrNull((unit) => unit.unitBarcode == barcode);
  // }

  // // الحصول على أفضل سعر متاح للصنف
  // double getBestPriceForItem(int itemId) {
  //   final availableUnits = getAvailableUnitsForOrder(itemId);
  //   if (availableUnits.isEmpty) return 0.0;

  //   double bestPrice = double.infinity;
  //   for (var unit in availableUnits) {
  //     final price = unit.getPriceForOrder();
  //     if (price < bestPrice) {
  //       bestPrice = price.toDouble();
  //     }
  //   }

  //   return bestPrice == double.infinity ? 0.0 : bestPrice;
  // }

  // // الحصول على معلومات الوحدة
  // String getUnitInfo(ItemUnitEntity unit) {
  //   return '${unit.wholeordersprice} ر.س (جملة) - ${unit.retailPrice} ر.س (تجزئة)${unit.spacialPrice != null ? ' - ${unit.spacialPrice} ر.س (خاص)' : ''}';
  // }

  // // الحصول على عامل التحويل بين وحدتين
  // double? getConversionFactor(int itemId, int fromUnitId, int toUnitId) {
  //   final fromUnit = itemUnits.firstWhereOrNull(
  //     (unit) => unit.itemId == itemId && unit.itemUnitId == fromUnitId,
  //   );

  //   final toUnit = itemUnits.firstWhereOrNull(
  //     (unit) => unit.itemId == itemId && unit.itemUnitId == toUnitId,
  //   );

  //   if (fromUnit == null || toUnit == null || fromUnit.unitFactor == null || toUnit.unitFactor == null) {
  //     return null;
  //   }

  //   return toUnit.unitFactor! / fromUnit.unitFactor!;
  // }
}
