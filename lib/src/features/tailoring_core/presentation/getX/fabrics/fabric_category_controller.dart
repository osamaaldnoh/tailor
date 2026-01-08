import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabric_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/fabric_category_usecase.dart';

class FabricCategoryController extends GetxController {
  final FetchAllFabricCategoriesUseCase _fetchAllFabricCategoriesUseCase;
  final AddFabricCategoryUseCase _addFabricCategoryUseCase;
  final UpdateFabricCategoryUseCase _updateFabricCategoryUseCase;
  final DeleteFabricCategoryUseCase _deleteFabricCategoryUseCase;

  FabricCategoryController({
    required FetchAllFabricCategoriesUseCase fetchAllFabricCategoriesUseCase,
    required AddFabricCategoryUseCase addFabricCategoryUseCase,
    required UpdateFabricCategoryUseCase updateFabricCategoryUseCase,
    required DeleteFabricCategoryUseCase deleteFabricCategoryUseCase,
  }) : _fetchAllFabricCategoriesUseCase = fetchAllFabricCategoriesUseCase,
       _addFabricCategoryUseCase = addFabricCategoryUseCase,
       _updateFabricCategoryUseCase = updateFabricCategoryUseCase,
       _deleteFabricCategoryUseCase = deleteFabricCategoryUseCase;

  List<FabricCategoryEntity> fabricCategories = [];
  bool isLoading = false;

  @override
  void onReady() {
    fetchAllFabricCategories();
    super.onReady();
  }

  Future<void> fetchAllFabricCategories() async {
    isLoading = true;
    update();

    final response = await _fetchAllFabricCategoriesUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل فئات الأقمشة",
          toastType: ToastType.error,
        );
      },
      (data) {
        fabricCategories.assignAll(data);
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateFabricCategory({
    required bool isEditing,
    required FabricCategoryEntity fabricCategory,
  }) async {
    final isExist = fabricCategories.any((existingCategory) {
      final sameName =
          existingCategory.name.trim().toLowerCase() ==
          fabricCategory.name.trim().toLowerCase();
      final isSameCategory =
          isEditing && existingCategory.id == fabricCategory.id;
      return sameName && !isSameCategory;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "فئة القماش موجودة مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateFabricCategoryUseCase.call(fabricCategory)
            : await _addFabricCategoryUseCase.call(fabricCategory);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchAllFabricCategories();
        return true;
      },
    );
  }

  Future<void> deleteFabricCategory(int id) async {
    final response = await _deleteFabricCategoryUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في حذف فئة القماش",
        );
      },
      (_) {
        fetchAllFabricCategories();
      },
    );
  }

  FabricCategoryEntity findById(int id) {
    return fabricCategories.firstWhere(
      (category) => category.id == id,
      orElse: () => FabricCategoryEntity.empty(),
    );
  }

  FabricCategoryEntity findByName(String name) {
    return fabricCategories.firstWhere(
      (category) => category.name == name,
      orElse: () => FabricCategoryEntity.empty(),
    );
  }

  List<FabricCategoryEntity> getActiveFabricCategories() {
    return fabricCategories
        .where((category) => category.isDeleted != true)
        .toList();
  }
}
