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
        itemUnits = data;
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
}
