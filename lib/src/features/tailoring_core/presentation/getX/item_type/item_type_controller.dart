// ItemTypeController
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/item_type_usecases.dart';

class ItemTypeController extends GetxController {
  final FetchAllItemTypesUseCase _fetchItemTypesUseCase;
  final AddItemTypeUseCase _addItemTypeUseCase;
  final UpdateItemTypeUseCase _updateItemTypeUseCase;
  final DeleteItemTypeUseCase _deleteItemTypeUseCase;

  ItemTypeController({
    required FetchAllItemTypesUseCase fetchItemTypesUseCase,
    required AddItemTypeUseCase addItemTypeUseCase,
    required UpdateItemTypeUseCase updateItemTypeUseCase,
    required DeleteItemTypeUseCase deleteItemTypeUseCase,
  }) : _fetchItemTypesUseCase = fetchItemTypesUseCase,
       _addItemTypeUseCase = addItemTypeUseCase,
       _updateItemTypeUseCase = updateItemTypeUseCase,
       _deleteItemTypeUseCase = deleteItemTypeUseCase;

  final RxList<ItemsTypesEntity> itemTypes = <ItemsTypesEntity>[].obs;
  bool isLoading = false;

  RxList<String> get typeNames =>
      itemTypes.map((type) => type.typyName).toList().obs;

  @override
  void onReady() {
    fetchItemTypes();
    super.onReady();
  }

  Future<void> fetchItemTypes() async {
    isLoading = true;
    update();

    final response = await _fetchItemTypesUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل أنواع الأصناف",
          toastType: ToastType.error,
        );
      },
      (data) {
        itemTypes.assignAll(data);
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateItemType({
    required bool isEditing,
    required ItemsTypesEntity itemType,
  }) async {
    final isExist = itemTypes.any((existingItemType) {
      final sameName =
          existingItemType.typyName.trim().toLowerCase() ==
          itemType.typyName.trim().toLowerCase();
      final isSameItemType = isEditing && existingItemType.id == itemType.id;
      return sameName && !isSameItemType;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "نوع الصنف موجود مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateItemTypeUseCase.call(itemType)
            : await _addItemTypeUseCase.call(itemType);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchItemTypes();
        return true;
      },
    );
  }

  Future<void> deleteItemType(int id) async {
    final response = await _deleteItemTypeUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في حذف نوع الصنف",
        );
      },
      (_) {
        fetchItemTypes();
      },
    );
  }

  ItemsTypesEntity findByName(String name) {
    return itemTypes.firstWhere(
      (item) => item.typyName.trim().toLowerCase() == name.trim().toLowerCase(),
      orElse: () => ItemsTypesEntity.empty(),
    );
  }
}
