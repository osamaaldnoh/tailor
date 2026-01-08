import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/models_categories_usecases.dart';

class ModelCategoriesController extends GetxController {
  final FetchAllModelCategoriesUseCase _fetchModelCategoriesUseCase;
  final AddModelCategoryUseCase _addModelCategoryUseCase;
  final UpdateModelCategoryUseCase _updateModelCategoryUseCase;
  final DeleteModelCategoryUseCase _deleteModelCategoryUseCase;

  ModelCategoriesController({
    required FetchAllModelCategoriesUseCase fetchModelCategoriesUseCase,
    required AddModelCategoryUseCase addModelCategoryUseCase,
    required UpdateModelCategoryUseCase updateModelCategoryUseCase,
    required DeleteModelCategoryUseCase deleteModelCategoryUseCase,
  }) : _fetchModelCategoriesUseCase = fetchModelCategoriesUseCase,
       _addModelCategoryUseCase = addModelCategoryUseCase,
       _updateModelCategoryUseCase = updateModelCategoryUseCase,
       _deleteModelCategoryUseCase = deleteModelCategoryUseCase;

  // متغير بسيط بدون Rx - أقل استهلاكاً للذاكرة
  List<ModelCategoryEntity> modelCategories = [];
  bool isLoading = false;

  @override
  void onReady() {
    fetchModelCategories();
    super.onReady();
  }

  Future<void> fetchModelCategories() async {
    isLoading = true;
    update();

    final response = await _fetchModelCategoriesUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل التصنيفات",
          toastType: ToastType.error,
        );
      },
      (data) {
        modelCategories.assignAll(data);
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateModelCategory({
    required bool isEditing,
    required ModelCategoryEntity modelCategory,
  }) async {
    final isExist = modelCategories.any((existingCategory) {
      final sameName =
          existingCategory.mcName.trim().toLowerCase() ==
          modelCategory.mcName.trim().toLowerCase();
      final isSameCategory =
          isEditing && existingCategory.id == modelCategory.id;
      return sameName && !isSameCategory;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "فئة الموديل موجودة مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateModelCategoryUseCase.call(modelCategory)
            : await _addModelCategoryUseCase.call(modelCategory);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchModelCategories(); // إعادة تحميل البيانات
        return true;
      },
    );
  }

  Future<void> deleteModelCategory(int id) async {
    final response = await _deleteModelCategoryUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في الحذف",
        );
      },
      (_) {
        fetchModelCategories(); // إعادة تحميل البيانات
      },
    );
  }

  ModelCategoryEntity findById(int id) {
    return modelCategories.firstWhere(
      (category) => category.id == id,
      orElse: () => ModelCategoryEntity.empty(),
    );
  }

  ModelCategoryEntity findByName(String name) {
    return modelCategories.firstWhere(
      (category) => category.mcName == name,
      orElse: () => ModelCategoryEntity.empty(),
    );
  }

  // دالة لتقسيم التصنيفات إلى خطوات
  List<List<ModelCategoryEntity>> splitCategoriesToSteps(
    List<ModelCategoryEntity> categories, {
    int itemsPerStep = 6,
  }) {
    final List<List<ModelCategoryEntity>> steps = [];

    for (int i = 0; i < categories.length; i += itemsPerStep) {
      final end = i + itemsPerStep;
      steps.add(
        categories.sublist(
          i,
          end > categories.length ? categories.length : end,
        ),
      );
    }

    return steps;
  }

  // الحصول على الخطوة الحالية
  List<ModelCategoryEntity> getStepCategories(
    List<ModelCategoryEntity> allCategories,
    int step,
    int itemsPerStep,
  ) {
    final startIndex = (step - 1) * itemsPerStep;
    if (startIndex >= allCategories.length) return [];

    final endIndex = startIndex + itemsPerStep;
    return allCategories.sublist(
      startIndex,
      endIndex > allCategories.length ? allCategories.length : endIndex,
    );
  }

  // List<List<ModelCategoryEntity>> splitCategoriesToSteps(
  //   List<ModelCategoryEntity> categories, {
  //   int perStep = 6,
  // }) {
  //   final List<List<ModelCategoryEntity>> steps = [];
  //   for (int i = 0; i < categories.length; i += perStep) {
  //     steps.add(
  //       categories.sublist(
  //         i,
  //         (i + perStep > categories.length) ? categories.length : i + perStep,
  //       ),
  //     );
  //   }
  //   return steps;
  // }
}
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/usecases/no_params.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/usecases/models_categories_usecases.dart';

// class ModelCategoriesController extends GetxController {
//   final FetchAllModelCategoriesUseCase _fetchModelCategoriesUseCase;
//   final AddModelCategoryUseCase _addModelCategoryUseCase;
//   final UpdateModelCategoryUseCase _updateModelCategoryUseCase;
//   final DeleteModelCategoryUseCase _deleteModelCategoryUseCase;

//   ModelCategoriesController({
//     required FetchAllModelCategoriesUseCase fetchModelCategoriesUseCase,
//     required AddModelCategoryUseCase addModelCategoryUseCase,
//     required UpdateModelCategoryUseCase updateModelCategoryUseCase,
//     required DeleteModelCategoryUseCase deleteModelCategoryUseCase,
//   }) : _fetchModelCategoriesUseCase = fetchModelCategoriesUseCase,
//        _addModelCategoryUseCase = addModelCategoryUseCase,
//        _updateModelCategoryUseCase = updateModelCategoryUseCase,
//        _deleteModelCategoryUseCase = deleteModelCategoryUseCase;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchModelCategories();
//   }

//   final RxInt refreshKey = 0.obs;
//   RxList<ModelCategoryEntity> modelCategories = RxList<ModelCategoryEntity>([]);
//   Rxn<ModelCategoryEntity> selectedModelCategory = Rxn<ModelCategoryEntity>();

//   Future<List<ModelCategoryEntity>> fetchModelCategories() async {
//     final response = await _fetchModelCategoriesUseCase(NoParams());
//     return response.fold(
//       (failure) {
//         print("Error: $failure");
//         return [];
//       },
//       (data) {
//         modelCategories.value = data;
//         selectedModelCategory.value =
//             modelCategories.isNotEmpty ? modelCategories.first : null;
//         return data;
//       },
//     );
//   }

//   Future<bool> addOrUpdateModelCategory({
//     required bool isEditing,
//     required ModelCategoryEntity modelCategory,
//   }) async {
//     final isExist = modelCategories.any((existingCategory) {
//       final sameName =
//           existingCategory.mcName.trim().toLowerCase() ==
//           modelCategory.mcName.trim().toLowerCase();
//       final isSameCategory =
//           isEditing && existingCategory.id == modelCategory.id;
//       return sameName && !isSameCategory;
//     });

//     if (isExist) {
//       MessageServiceProvider.snackBar(
//         message: "فئة الموديل موجودة مسبقاً",
//         toastType: ToastType.error,
//       );
//       return false;
//     } else {
//       final response =
//           isEditing
//               ? await _updateModelCategoryUseCase.call(modelCategory)
//               : await _addModelCategoryUseCase.call(modelCategory);
//       return response.fold(
//         (failure) {
//           MessageServiceProvider.toast(
//             toastType: ToastType.error,
//             message: failure.message,
//           );
//           return false;
//         },
//         (_) {
//           fetchModelCategories();
//           Get.back();
//           return true;
//         },
//       );
//     }
//   }

//   Future<void> deleteModelCategory(int id) async {
//     final response = await _deleteModelCategoryUseCase.call(id);
//     response.fold((failure) => print("Error: $failure"), (_) {
//       refreshKey.value--;
//       fetchModelCategories();
//     });
//   }

//   ModelCategoryEntity findById(int id) {
//     return modelCategories.firstWhere(
//       (category) => category.id == id,
//       orElse: () => ModelCategoryEntity.empty(),
//     );
//   }

//   ModelCategoryEntity findByName(String name) {
//     return modelCategories.firstWhere(
//       (category) => category.mcName == name,
//       orElse: () => ModelCategoryEntity.empty(),
//     );
//   }
// }
