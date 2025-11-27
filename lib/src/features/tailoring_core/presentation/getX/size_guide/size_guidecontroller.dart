import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/size_guide_usecases.dart';

class SizeGuidesController extends GetxController {
  final FetchAllSizeGuidesUseCase _fetchSizeGuidesUseCase;
  final AddSizeGuideUseCase _addSizeGuideUseCase;
  final UpdateSizeGuideUseCase _updateSizeGuideUseCase;
  final DeleteSizeGuideUseCase _deleteSizeGuideUseCase;

  SizeGuidesController({
    required FetchAllSizeGuidesUseCase fetchSizeGuidesUseCase,
    required AddSizeGuideUseCase addSizeGuideUseCase,
    required UpdateSizeGuideUseCase updateSizeGuideUseCase,
    required DeleteSizeGuideUseCase deleteSizeGuideUseCase,
  }) : _fetchSizeGuidesUseCase = fetchSizeGuidesUseCase,
       _addSizeGuideUseCase = addSizeGuideUseCase,
       _updateSizeGuideUseCase = updateSizeGuideUseCase,
       _deleteSizeGuideUseCase = deleteSizeGuideUseCase;

  // متغير بسيط بدون Rx - أقل استهلاكاً للذاكرة
  List<SizeGuideEntity> sizeGuides = [];
  bool isLoading = false;

  @override
  void onReady() {
    fetchSizeGuides();
    super.onReady();
  }

  Future<void> fetchSizeGuides() async {
    isLoading = true;
    update();

    final response = await _fetchSizeGuidesUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل المقاسات",
          toastType: ToastType.error,
        );
      },
      (data) {
        sizeGuides = data;
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateSizeGuide({
    required bool isEditing,
    required SizeGuideEntity sizeGuide,
  }) async {
    final isExist = sizeGuides.any((existingGuide) {
      final sameName =
          existingGuide.sizeName.trim().toLowerCase() ==
          sizeGuide.sizeName.trim().toLowerCase();
      final isSameGuide = isEditing && existingGuide.id == sizeGuide.id;
      return sameName && !isSameGuide;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "دليل المقاسات موجود مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateSizeGuideUseCase.call(sizeGuide)
            : await _addSizeGuideUseCase.call(sizeGuide);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchSizeGuides(); // إعادة تحميل البيانات
        return true;
      },
    );
  }

  Future<void> deleteSizeGuide(int id) async {
    final response = await _deleteSizeGuideUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في الحذف",
        );
      },
      (_) {
        fetchSizeGuides(); // إعادة تحميل البيانات
      },
    );
  }
}
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/usecases/no_params.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/usecases/size_guide_usecases.dart';

// class SizeGuidesController extends GetxController {
//   final FetchAllSizeGuidesUseCase _fetchSizeGuidesUseCase;
//   final AddSizeGuideUseCase _addSizeGuideUseCase;
//   final UpdateSizeGuideUseCase _updateSizeGuideUseCase;
//   final DeleteSizeGuideUseCase _deleteSizeGuideUseCase;

//   SizeGuidesController({
//     required FetchAllSizeGuidesUseCase fetchSizeGuidesUseCase,
//     required AddSizeGuideUseCase addSizeGuideUseCase,
//     required UpdateSizeGuideUseCase updateSizeGuideUseCase,
//     required DeleteSizeGuideUseCase deleteSizeGuideUseCase,
//   }) : _fetchSizeGuidesUseCase = fetchSizeGuidesUseCase,
//        _addSizeGuideUseCase = addSizeGuideUseCase,
//        _updateSizeGuideUseCase = updateSizeGuideUseCase,
//        _deleteSizeGuideUseCase = deleteSizeGuideUseCase;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchSizeGuides();
//   }

//   final RxInt refreshKey = 0.obs;
//   RxList<SizeGuideEntity> sizeGuides = RxList<SizeGuideEntity>([]);
//   Rxn<SizeGuideEntity> selectedSizeGuide = Rxn<SizeGuideEntity>();

//   Future<List<SizeGuideEntity>> fetchSizeGuides() async {
//     final response = await _fetchSizeGuidesUseCase(NoParams());
//     return response.fold(
//       (failure) {
//         print("Error: $failure");
//         return [];
//       },
//       (data) {
//         sizeGuides.value = data;
//         selectedSizeGuide.value =
//             sizeGuides.isNotEmpty ? sizeGuides.first : null;
//         return data;
//       },
//     );
//   }

//   Future<bool> addOrUpdateSizeGuide({
//     required bool isEditing,
//     required SizeGuideEntity sizeGuide,
//   }) async {
//     final isExist = sizeGuides.any((existingGuide) {
//       final sameName =
//           existingGuide.sizeName.trim().toLowerCase() ==
//           sizeGuide.sizeName.trim().toLowerCase();
//       final isSameGuide = isEditing && existingGuide.id == sizeGuide.id;
//       return sameName && !isSameGuide;
//     });

//     if (isExist) {
//       MessageServiceProvider.snackBar(
//         message: "دليل المقاسات موجود مسبقاً",
//         toastType: ToastType.error,
//       );
//       return false;
//     } else {
//       final response =
//           isEditing
//               ? await _updateSizeGuideUseCase.call(sizeGuide)
//               : await _addSizeGuideUseCase.call(sizeGuide);
//       return response.fold(
//         (failure) {
//           MessageServiceProvider.toast(
//             toastType: ToastType.error,
//             message: failure.message,
//           );
//           return false;
//         },
//         (_) {
//           fetchSizeGuides();
//           Get.back();
//           return true;
//         },
//       );
//     }
//   }

//   Future<void> deleteSizeGuide(int id) async {
//     final response = await _deleteSizeGuideUseCase.call(id);
//     response.fold((failure) => print("Error: $failure"), (_) {
//       refreshKey.value--;
//       fetchSizeGuides();
//     });
//   }

//   SizeGuideEntity findById(int id) {
//     return sizeGuides.firstWhere(
//       (guide) => guide.id == id,
//       orElse: () => SizeGuideEntity.empty(),
//     );
//   }

//   SizeGuideEntity findByName(String name) {
//     return sizeGuides.firstWhere(
//       (guide) => guide.sizeName == name,
//       orElse: () => SizeGuideEntity.empty(),
//     );
//   }
// }
