import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/clothing_type_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/clothing_types_usecases.dart';

class ClothingTypesController extends GetxController {
  final FetchAllClothingTypesUseCase _fetchClothingTypesUseCase;
  final AddClothingTypeUseCase _addClothingTypeUseCase;
  final UpdateClothingTypeUseCase _updateClothingTypeUseCase;
  final DeleteClothingTypeUseCase _deleteClothingTypeUseCase;

  ClothingTypesController({
    required FetchAllClothingTypesUseCase fetchClothingTypesUseCase,
    required AddClothingTypeUseCase addClothingTypeUseCase,
    required UpdateClothingTypeUseCase updateClothingTypeUseCase,
    required DeleteClothingTypeUseCase deleteClothingTypeUseCase,
  }) : _fetchClothingTypesUseCase = fetchClothingTypesUseCase,
       _addClothingTypeUseCase = addClothingTypeUseCase,
       _updateClothingTypeUseCase = updateClothingTypeUseCase,
       _deleteClothingTypeUseCase = deleteClothingTypeUseCase;

  // متغير بسيط بدون Rx - أقل استهلاكاً للذاكرة
  List<ClothingTypeEntity> clothingTypes = [];
  bool isLoading = false;

  @override
  void onReady() {
    fetchClothingTypes();
    super.onReady();
  }

  Future<void> fetchClothingTypes() async {
    isLoading = true;
    update();

    final response = await _fetchClothingTypesUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل أنواع الملابس",
          toastType: ToastType.error,
        );
      },
      (data) {
        clothingTypes = data;
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateClothingType({
    required bool isEditing,
    required ClothingTypeEntity clothingType,
  }) async {
    final isExist = clothingTypes.any((existingClothingType) {
      final sameName =
          existingClothingType.typeName.trim().toLowerCase() ==
          clothingType.typeName.trim().toLowerCase();
      final isSameClothingType =
          isEditing && existingClothingType.id == clothingType.id;
      return sameName && !isSameClothingType;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "نوع الملابس موجود مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateClothingTypeUseCase.call(clothingType)
            : await _addClothingTypeUseCase.call(clothingType);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchClothingTypes(); // إعادة تحميل البيانات
        return true;
      },
    );
  }

  Future<void> deleteClothingType(int id) async {
    final response = await _deleteClothingTypeUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في الحذف",
        );
      },
      (_) {
        fetchClothingTypes(); // إعادة تحميل البيانات
      },
    );
  }
}
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/usecases/no_params.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/clothing_type_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/usecases/clothing_types_usecases.dart';

// class ClothingTypesController extends GetxController {
//   final FetchAllClothingTypesUseCase _fetchClothingTypesUseCase;
//   final AddClothingTypeUseCase _addClothingTypeUseCase;
//   final UpdateClothingTypeUseCase _updateClothingTypeUseCase;
//   final DeleteClothingTypeUseCase _deleteClothingTypeUseCase;

//   ClothingTypesController({
//     required FetchAllClothingTypesUseCase fetchClothingTypesUseCase,
//     required AddClothingTypeUseCase addClothingTypeUseCase,
//     required UpdateClothingTypeUseCase updateClothingTypeUseCase,
//     required DeleteClothingTypeUseCase deleteClothingTypeUseCase,
//   }) : _fetchClothingTypesUseCase = fetchClothingTypesUseCase,
//        _addClothingTypeUseCase = addClothingTypeUseCase,
//        _updateClothingTypeUseCase = updateClothingTypeUseCase,
//        _deleteClothingTypeUseCase = deleteClothingTypeUseCase;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchClothingTypes();
//   }

//   final RxInt refreshKey = 0.obs;
//   RxList<ClothingTypeEntity> clothingTypes = RxList<ClothingTypeEntity>([]);
//   Rxn<ClothingTypeEntity> selectedClothingType = Rxn<ClothingTypeEntity>();

//   Future<List<ClothingTypeEntity>> fetchClothingTypes() async {
//     final response = await _fetchClothingTypesUseCase(NoParams());
//     return response.fold(
//       (failure) {
//         print("Error: $failure");
//         return [];
//       },
//       (data) {
//         clothingTypes.value = data;
//         selectedClothingType.value =
//             clothingTypes.isNotEmpty ? clothingTypes.first : null;
//         return data;
//       },
//     );
//   }

//   Future<bool> addOrUpdateClothingType({
//     required bool isEditing,
//     required ClothingTypeEntity clothingType,
//   }) async {
//     final isExist = clothingTypes.any((existingClothingType) {
//       final sameName =
//           existingClothingType.typeName.trim().toLowerCase() ==
//           clothingType.typeName.trim().toLowerCase();
//       final isSameClothingType =
//           isEditing && existingClothingType.id == clothingType.id;
//       return sameName && !isSameClothingType;
//     });

//     if (isExist) {
//       MessageServiceProvider.snackBar(
//         message: "نوع الملابس موجود مسبقاً",
//         toastType: ToastType.error,
//       );
//       return false;
//     } else {
//       final response =
//           isEditing
//               ? await _updateClothingTypeUseCase.call(clothingType)
//               : await _addClothingTypeUseCase.call(clothingType);
//       return response.fold(
//         (failure) {
//           MessageServiceProvider.toast(
//             toastType: ToastType.error,
//             message: failure.message,
//           );
//           return false;
//         },
//         (_) {
//           fetchClothingTypes();
//           Get.back();
//           return true;
//         },
//       );
//     }
//   }

//   Future<void> deleteClothingType(int id) async {
//     final response = await _deleteClothingTypeUseCase.call(id);
//     response.fold((failure) => print("Error: $failure"), (_) {
//       refreshKey.value--;
//       fetchClothingTypes();
//     });
//   }

//   ClothingTypeEntity findById(int id) {
//     return clothingTypes.firstWhere(
//       (clothingType) => clothingType.id == id,
//       orElse: () => ClothingTypeEntity.empty(),
//     );
//   }

//   ClothingTypeEntity findByName(String name) {
//     return clothingTypes.firstWhere(
//       (clothingType) => clothingType.typeName == name,
//       orElse: () => ClothingTypeEntity.empty(),
//     );
//   }
// }
