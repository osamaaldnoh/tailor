// ItemController
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_strings.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_with_units_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/item_usecases.dart';

class ItemController extends GetxController {
  final FetchAllItemsUseCase _fetchItemsUseCase;
  final AddItemUseCase _addItemUseCase;
  final UpdateItemUseCase _updateItemUseCase;
  final DeleteItemUseCase _deleteItemUseCase;
  final FetchItemCodeUsecases _fetchItemCodeUsecases;

  ItemController({
    required FetchAllItemsUseCase fetchItemsUseCase,
    required AddItemUseCase addItemUseCase,
    required UpdateItemUseCase updateItemUseCase,
    required DeleteItemUseCase deleteItemUseCase,
    required FetchItemCodeUsecases fetchItemCodeUsecases,
  }) : _fetchItemsUseCase = fetchItemsUseCase,
       _addItemUseCase = addItemUseCase,
       _updateItemUseCase = updateItemUseCase,
       _deleteItemUseCase = deleteItemUseCase,
       _fetchItemCodeUsecases = fetchItemCodeUsecases;

  List<ItemEntity> items = [];
  List<ItemEntity> get fabrics =>
      items.where((item) => item.type == AppKeys.fabricsId).toList();
  bool isLoading = false;

  @override
  void onReady() {
    fetchItems();
    super.onReady();
  }

  Future<void> fetchItems() async {
    isLoading = true;
    update();

    final response = await _fetchItemsUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل الأصناف",
          toastType: ToastType.error,
        );
      },
      (data) {
        items = data;
      },
    );

    isLoading = false;
    update();
  }

  Future<int> fetchItemCode(int itemGroupId) async {
    final response = await _fetchItemCodeUsecases(itemGroupId);

    return response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في جلب كود الصنف",
          toastType: ToastType.error,
        );
        return 0;
      },
      (itemCode) {
        return itemCode;
      },
    );
  }

  Future<bool> addOrUpdateItem({
    required bool isEditing,
    required ItemWithUnits itemWithUnits,
  }) async {
    final isExist = items.any((existingItem) {
      final sameName =
          existingItem.name.trim().toLowerCase() ==
          itemWithUnits.item.name.trim().toLowerCase();
      final isSameItem = isEditing && existingItem.id == itemWithUnits.item.id;
      return sameName && !isSameItem;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "الصنف موجود مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateItemUseCase.call(itemWithUnits.item)
            : await _addItemUseCase.call(itemWithUnits);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchItems();
        return true;
      },
    );
  }

  Future<void> deleteItem(int id) async {
    final response = await _deleteItemUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في حذف الصنف",
        );
      },
      (_) {
        fetchItems();
      },
    );
  }

  ItemEntity findById(int id) {
    return items.firstWhere(
      (item) => item.id == id,
      orElse: () => ItemEntity.empty(),
    );
  }

  List<ItemEntity> findItemsByType(int type) {
    return items.where((item) => item.type == type).toList();
  }

  ItemEntity findByName(String name) {
    return items.firstWhere(
      (item) => item.name == name,
      orElse: () => ItemEntity.empty(),
    );
  }

  var expandedStates = <int, bool>{}.obs;

  // تبديل حالة التوسيع لوحدة محددة
  void toggleUnitExpansion(int unitId) {
    expandedStates[unitId] = !(expandedStates[unitId] ?? false);
    update();
  }

  // التحقق إذا كانت الوحدة موسعة
  bool isUnitExpanded(int unitId) {
    return expandedStates[unitId] ?? false;
  }
}
