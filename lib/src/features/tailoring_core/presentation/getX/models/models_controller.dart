import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/models_usecases.dart';

class ModelsController extends GetxController {
  final FetchAllModelsUseCase _fetchModelsUseCase;
  final AddModelUseCase _addModelUseCase;
  final UpdateModelUseCase _updateModelUseCase;
  final DeleteModelUseCase _deleteModelUseCase;

  ModelsController({
    required FetchAllModelsUseCase fetchModelsUseCase,
    required AddModelUseCase addModelUseCase,
    required UpdateModelUseCase updateModelUseCase,
    required DeleteModelUseCase deleteModelUseCase,
  }) : _fetchModelsUseCase = fetchModelsUseCase,
       _addModelUseCase = addModelUseCase,
       _updateModelUseCase = updateModelUseCase,
       _deleteModelUseCase = deleteModelUseCase;

  // متغير بسيط بدون Rx - أقل استهلاكاً للذاكرة
  List<ModelEntity> models = [];
  bool isLoading = false;

  @override
  void onReady() {
    fetchModels();
    super.onReady();
  }

  Future<void> fetchModels() async {
    isLoading = true;
    update();

    final response = await _fetchModelsUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل الموديلات",
          toastType: ToastType.error,
        );
      },
      (data) {
        models = data;
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateModel({
    required bool isEditing,
    required ModelEntity model,
  }) async {
    final isExist = models.any((existingModel) {
      final sameName =
          existingModel.modelName.trim().toLowerCase() ==
          model.modelName.trim().toLowerCase();
      final isSameModel = isEditing && existingModel.id == model.id;
      return sameName && !isSameModel;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "الموديل موجود مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateModelUseCase.call(model)
            : await _addModelUseCase.call(model);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchModels(); // إعادة تحميل البيانات
        return true;
      },
    );
  }

  Future<void> deleteModel(int id) async {
    final response = await _deleteModelUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في الحذف",
        );
      },
      (_) {
        fetchModels(); // إعادة تحميل البيانات
      },
    );
  }

  List<ModelEntity> findByClothingTypeId(int clothingTypeId) {
    return clothingTypeId == 0
        ? models.isEmpty
            ? []
            : models
        : models.where((model) => model.mcId == clothingTypeId).toList();
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/constants/app_messages_string.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/usecases/no_params.dart';
// import 'package:tailoring/src/core/utils/utils.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/usecases/models_usecases.dart';

// class ModelsController extends GetxController {
//   final FetchAllModelsUseCase _fetchModelsUseCase;
//   final AddModelUseCase _addModelUseCase;
//   final UpdateModelUseCase _updateModelUseCase;
//   final DeleteModelUseCase _deleteModelUseCase;

//   ModelsController({
//     required FetchAllModelsUseCase fetchModelsUseCase,
//     required AddModelUseCase addModelUseCase,
//     required UpdateModelUseCase updateModelUseCase,
//     required DeleteModelUseCase deleteModelUseCase,
//   }) : _fetchModelsUseCase = fetchModelsUseCase,
//        _addModelUseCase = addModelUseCase,
//        _updateModelUseCase = updateModelUseCase,
//        _deleteModelUseCase = deleteModelUseCase;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchModels();
//   }

//   final RxInt refreshKey = 0.obs;
//   RxList<ModelEntity> models = RxList<ModelEntity>([]);
//   Rxn<ModelEntity> selectedModel = Rxn<ModelEntity>();

//   Future<List<ModelEntity>> fetchModels() async {
//     final response = await _fetchModelsUseCase(NoParams());
//     return response.fold(
//       (failure) {
//         print("Error: $failure");
//         return [];
//       },
//       (data) {
//         models.value = data;
//         selectedModel.value = models.isNotEmpty ? models.first : null;
//         return data;
//       },
//     );
//   }

//   Future<bool> addOrUpdateModel({
//     required bool isEditing,
//     required ModelEntity model,
//   }) async {
//     final isExist = models.any((existingModel) {
//       final sameName =
//           existingModel.modelName.trim().toLowerCase() ==
//           model.modelName.trim().toLowerCase();
//       final isSameModel = isEditing && existingModel.id == model.id;
//       return sameName && !isSameModel;
//     });

//     if (isExist) {
//       MessageServiceProvider.snackBar(
//         message: "الموديل موجود مسبقاً",
//         toastType: ToastType.error,
//       );
//       return false;
//     } else {
//       final response =
//           isEditing
//               ? await _updateModelUseCase.call(model)
//               : await _addModelUseCase.call(model);
//       return response.fold(
//         (failure) {
//           MessageServiceProvider.toast(
//             toastType: ToastType.error,
//             message: failure.message,
//           );
//           return false;
//         },
//         (_) {
//           fetchModels();
//           Get.back();
//           return true;
//         },
//       );
//     }
//   }

//   Future<void> deleteModel(int id) async {
//     final response = await _deleteModelUseCase.call(id);
//     response.fold((failure) => print("Error: $failure"), (_) {
//       refreshKey.value--;
//       fetchModels();
//     });
//   }

//   ModelEntity findById(int id) {
//     return models.firstWhere(
//       (model) => model.id == id,
//       orElse: () => ModelEntity.empty(),
//     );
//   }

//   ModelEntity findByName(String name) {
//     return models.firstWhere(
//       (model) => model.modelName == name,
//       orElse: () => ModelEntity.empty(),
//     );
//   }

//   List<ModelEntity> findByClothingTypeId(int clothingTypeId) {
//     return clothingTypeId == 0
//         ? models.isEmpty
//             ? []
//             : models
//         : models.where((model) => model.mcId == clothingTypeId).toList();
//   }
// }
