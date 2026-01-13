// ItemGroupController
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/item_group_usecases.dart';

class ItemGroupController extends GetxController {
  final FetchAllItemGroupsUseCase _fetchItemGroupsUseCase;
  final AddItemGroupUseCase _addItemGroupUseCase;
  final UpdateItemGroupUseCase _updateItemGroupUseCase;
  final DeleteItemGroupUseCase _deleteItemGroupUseCase;

  ItemGroupController({
    required FetchAllItemGroupsUseCase fetchItemGroupsUseCase,
    required AddItemGroupUseCase addItemGroupUseCase,
    required UpdateItemGroupUseCase updateItemGroupUseCase,
    required DeleteItemGroupUseCase deleteItemGroupUseCase,
  }) : _fetchItemGroupsUseCase = fetchItemGroupsUseCase,
       _addItemGroupUseCase = addItemGroupUseCase,
       _updateItemGroupUseCase = updateItemGroupUseCase,
       _deleteItemGroupUseCase = deleteItemGroupUseCase;

  List<ItemGroupEntity> itemGroups = [];
  bool isLoading = false;

  List<String> get groupNames =>
      itemGroups
          .where((group) => group.status == true)
          .map((group) => group.name)
          .toList();

  @override
  void onReady() {
    fetchItemGroups();
    super.onReady();
  }

  Future<void> fetchItemGroups() async {
    isLoading = true;
    update();

    final response = await _fetchItemGroupsUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل مجموعات الأصناف",
          toastType: ToastType.error,
        );
      },
      (data) {
        itemGroups.assignAll(data);
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateItemGroup({
    required bool isEditing,
    required ItemGroupEntity itemGroup,
  }) async {
    final isExist = itemGroups.any((existingItemGroup) {
      final sameName =
          existingItemGroup.name.trim().toLowerCase() ==
          itemGroup.name.trim().toLowerCase();
      final isSameItemGroup = isEditing && existingItemGroup.id == itemGroup.id;
      return sameName && !isSameItemGroup;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "مجموعة الأصناف موجودة مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateItemGroupUseCase.call(itemGroup)
            : await _addItemGroupUseCase.call(itemGroup);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchItemGroups();
        return true;
      },
    );
  }

  Future<void> deleteItemGroup(int id) async {
    final response = await _deleteItemGroupUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في حذف مجموعة الأصناف",
        );
      },
      (_) {
        fetchItemGroups();
      },
    );
  }

  ItemGroupEntity findById(int id) {
    return itemGroups.firstWhere(
      (itemGroup) => itemGroup.id == id,
      orElse: () => ItemGroupEntity.empty(),
    );
  }

  ItemGroupEntity findByName(String name) {
    return itemGroups.firstWhere(
      (itemGroup) => itemGroup.name == name,
      orElse: () => ItemGroupEntity.empty(),
    );
  }
}
