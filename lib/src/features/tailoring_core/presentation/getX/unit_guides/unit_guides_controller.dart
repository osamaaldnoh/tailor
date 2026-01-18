import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/unit_guides_usecases.dart';

class UnitGuidesController extends GetxController {
  final FetchAllUnitGuidesUseCase _fetchUnitGuidesUseCase;
  final AddUnitGuideUseCase _addUnitGuideUseCase;
  final UpdateUnitGuideUseCase _updateUnitGuideUseCase;
  final DeleteUnitGuideUseCase _deleteUnitGuideUseCase;

  UnitGuidesController({
    required FetchAllUnitGuidesUseCase fetchUnitGuidesUseCase,
    required AddUnitGuideUseCase addUnitGuideUseCase,
    required UpdateUnitGuideUseCase updateUnitGuideUseCase,
    required DeleteUnitGuideUseCase deleteUnitGuideUseCase,
  }) : _fetchUnitGuidesUseCase = fetchUnitGuidesUseCase,
       _addUnitGuideUseCase = addUnitGuideUseCase,
       _updateUnitGuideUseCase = updateUnitGuideUseCase,
       _deleteUnitGuideUseCase = deleteUnitGuideUseCase;

  // متغير بسيط بدون Rx - أقل استهلاكاً للذاكرة
  List<UnitGuideEntity> unitGuides = [];
  bool isLoading = false;

  @override
  void onReady() {
    fetchUnitGuides();
    super.onReady();
  }

  Future<void> fetchUnitGuides() async {
    isLoading = true;
    update();

    final response = await _fetchUnitGuidesUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل الوحدات",
          toastType: ToastType.error,
        );
      },
      (data) {
        unitGuides.assignAll(data);
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateUnitGuide({
    required bool isEditing,
    required UnitGuideEntity unitGuide,
  }) async {
    final isExist = unitGuides.any((existingGuide) {
      final sameName =
          existingGuide.unitName.trim().toLowerCase() ==
          unitGuide.unitName.trim().toLowerCase();
      final isSameGuide = isEditing && existingGuide.id == unitGuide.id;
      return sameName && !isSameGuide;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "دليل الوحدات موجود مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }
    print("unitGuide :::$unitGuide");

    final response =
        isEditing
            ? await _updateUnitGuideUseCase.call(unitGuide)
            : await _addUnitGuideUseCase.call(unitGuide);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchUnitGuides(); // إعادة تحميل البيانات
        return true;
      },
    );
  }

  Future<void> deleteUnitGuide(int id) async {
    final response = await _deleteUnitGuideUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في الحذف",
        );
      },
      (_) {
        fetchUnitGuides(); // إعادة تحميل البيانات
      },
    );
  }

  UnitGuideEntity findById(int id) {
    return unitGuides.firstWhere(
      (guide) => guide.id == id,
      orElse: () => UnitGuideEntity.empty(),
    );
  }

  UnitGuideEntity findByName(String name) {
    return unitGuides.firstWhere(
      (guide) => guide.unitName == name,
      orElse: () => UnitGuideEntity.empty(),
    );
  }
}

// import 'package:get/get.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/usecases/no_params.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/usecases/unit_guides_usecases.dart';

// class UnitGuidesController extends GetxController {
//   final FetchAllUnitGuidesUseCase _fetchUnitGuidesUseCase;
//   final AddUnitGuideUseCase _addUnitGuideUseCase;
//   final UpdateUnitGuideUseCase _updateUnitGuideUseCase;
//   final DeleteUnitGuideUseCase _deleteUnitGuideUseCase;

//   UnitGuidesController({
//     required FetchAllUnitGuidesUseCase fetchUnitGuidesUseCase,
//     required AddUnitGuideUseCase addUnitGuideUseCase,
//     required UpdateUnitGuideUseCase updateUnitGuideUseCase,
//     required DeleteUnitGuideUseCase deleteUnitGuideUseCase,
//   }) : _fetchUnitGuidesUseCase = fetchUnitGuidesUseCase,
//        _addUnitGuideUseCase = addUnitGuideUseCase,
//        _updateUnitGuideUseCase = updateUnitGuideUseCase,
//        _deleteUnitGuideUseCase = deleteUnitGuideUseCase;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchUnitGuides();
//   }

//   final RxInt refreshKey = 0.obs;
//   RxList<UnitGuideEntity> unitGuides = RxList<UnitGuideEntity>([]);
//   Rxn<UnitGuideEntity> selectedUnitGuide = Rxn<UnitGuideEntity>();

//   Future<List<UnitGuideEntity>> fetchUnitGuides() async {
//     final response = await _fetchUnitGuidesUseCase(NoParams());
//     return response.fold(
//       (failure) {
//         print("Error: $failure");
//         return [];
//       },
//       (data) {
//         unitGuides.value = data;
//         selectedUnitGuide.value =
//             unitGuides.isNotEmpty ? unitGuides.first : null;
//         return data;
//       },
//     );
//   }

//   Future<bool> addOrUpdateUnitGuide({
//     required bool isEditing,
//     required UnitGuideEntity unitGuide,
//   }) async {
//     final isExist = unitGuides.any((existingGuide) {
//       final sameName =
//           existingGuide.unitName.trim().toLowerCase() ==
//           unitGuide.unitName.trim().toLowerCase();
//       final isSameGuide = isEditing && existingGuide.id == unitGuide.id;
//       return sameName && !isSameGuide;
//     });

//     if (isExist) {
//       MessageServiceProvider.snackBar(
//         message: "دليل الوحدات موجود مسبقاً",
//         toastType: ToastType.error,
//       );
//       return false;
//     } else {
//       final response =
//           isEditing
//               ? await _updateUnitGuideUseCase.call(unitGuide)
//               : await _addUnitGuideUseCase.call(unitGuide);
//       return response.fold(
//         (failure) {
//           MessageServiceProvider.toast(
//             toastType: ToastType.error,
//             message: failure.message,
//           );
//           return false;
//         },
//         (_) {
//           fetchUnitGuides();
//           // Get.back();
//           return true;
//         },
//       );
//     }
//   }

//   Future<void> deleteUnitGuide(int id) async {
//     final response = await _deleteUnitGuideUseCase.call(id);
//     response.fold((failure) => print("Error: $failure"), (_) {
//       refreshKey.value--;
//       fetchUnitGuides();
//     });
//   }

//   UnitGuideEntity findById(int id) {
//     return unitGuides.firstWhere(
//       (guide) => guide.id == id,
//       orElse: () => UnitGuideEntity.empty(),
//     );
//   }

//   UnitGuideEntity findByName(String name) {
//     return unitGuides.firstWhere(
//       (guide) => guide.unitName == name,
//       orElse: () => UnitGuideEntity.empty(),
//     );
//   }
// }
