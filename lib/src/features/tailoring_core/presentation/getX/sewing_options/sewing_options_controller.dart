import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/sewing_options_usecases.dart';

class SewingOptionsController extends GetxController {
  final FetchAllSewingOptionsUseCase _fetchSewingOptionsUseCase;
  final AddSewingOptionUseCase _addSewingOptionUseCase;
  final UpdateSewingOptionUseCase _updateSewingOptionUseCase;
  final DeleteSewingOptionUseCase _deleteSewingOptionUseCase;

  SewingOptionsController({
    required FetchAllSewingOptionsUseCase fetchSewingOptionsUseCase,
    required AddSewingOptionUseCase addSewingOptionUseCase,
    required UpdateSewingOptionUseCase updateSewingOptionUseCase,
    required DeleteSewingOptionUseCase deleteSewingOptionUseCase,
  }) : _fetchSewingOptionsUseCase = fetchSewingOptionsUseCase,
       _addSewingOptionUseCase = addSewingOptionUseCase,
       _updateSewingOptionUseCase = updateSewingOptionUseCase,
       _deleteSewingOptionUseCase = deleteSewingOptionUseCase;

  // متغير بسيط بدون Rx - أقل استهلاكاً للذاكرة
  List<SewingOptionEntity> sewingOptions = [];
  bool isLoading = false;

  @override
  void onReady() {
    fetchSewingOptions();
    super.onReady();
  }

  Future<void> fetchSewingOptions() async {
    isLoading = true;
    update();

    final response = await _fetchSewingOptionsUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل خيارات الخياطة",
          toastType: ToastType.error,
        );
      },
      (data) {
        sewingOptions = data;
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateSewingOption({
    required bool isEditing,
    required SewingOptionEntity sewingOption,
  }) async {
    final isExist = sewingOptions.any((existingOption) {
      final sameName =
          existingOption.optionName.trim().toLowerCase() ==
          sewingOption.optionName.trim().toLowerCase();
      final isSameOption = isEditing && existingOption.id == sewingOption.id;
      return sameName && !isSameOption;
    });

    if (isExist) {
      MessageServiceProvider.snackBar(
        message: "خيار الخياطة موجود مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    final response =
        isEditing
            ? await _updateSewingOptionUseCase.call(sewingOption)
            : await _addSewingOptionUseCase.call(sewingOption);

    return response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchSewingOptions(); // إعادة تحميل البيانات
        return true;
      },
    );
  }

  Future<void> deleteSewingOption(int id) async {
    final response = await _deleteSewingOptionUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في الحذف",
        );
      },
      (_) {
        fetchSewingOptions(); // إعادة تحميل البيانات
      },
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/constants/app_messages_string.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/usecases/no_params.dart';
// import 'package:tailoring/src/core/utils/utils.dart';
// import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/usecases/sewing_options_usecases.dart';

// class SewingOptionsController extends GetxController {
//   final FetchAllSewingOptionsUseCase _fetchSewingOptionsUseCase;
//   final AddSewingOptionUseCase _addSewingOptionUseCase;
//   final UpdateSewingOptionUseCase _updateSewingOptionUseCase;
//   final DeleteSewingOptionUseCase _deleteSewingOptionUseCase;

//   SewingOptionsController({
//     required FetchAllSewingOptionsUseCase fetchSewingOptionsUseCase,
//     required AddSewingOptionUseCase addSewingOptionUseCase,
//     required UpdateSewingOptionUseCase updateSewingOptionUseCase,
//     required DeleteSewingOptionUseCase deleteSewingOptionUseCase,
//   }) : _fetchSewingOptionsUseCase = fetchSewingOptionsUseCase,
//        _addSewingOptionUseCase = addSewingOptionUseCase,
//        _updateSewingOptionUseCase = updateSewingOptionUseCase,
//        _deleteSewingOptionUseCase = deleteSewingOptionUseCase;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchSewingOptions();
//   }

//   final RxInt refreshKey = 0.obs;
//   RxList<SewingOptionEntity> sewingOptions = RxList<SewingOptionEntity>([]);
//   Rxn<SewingOptionEntity> selectedSewingOption = Rxn<SewingOptionEntity>();

//   Future<List<SewingOptionEntity>> fetchSewingOptions() async {
//     final response = await _fetchSewingOptionsUseCase(NoParams());
//     return response.fold(
//       (failure) {
//         print("Error: $failure");
//         return [];
//       },
//       (data) {
//         sewingOptions.value = data;
//         selectedSewingOption.value =
//             sewingOptions.isNotEmpty ? sewingOptions.first : null;
//         return data;
//       },
//     );
//   }

//   Future<bool> addOrUpdateSewingOption({
//     required bool isEditing,
//     required SewingOptionEntity sewingOption,
//   }) async {
//     final isExist = sewingOptions.any((existingOption) {
//       final sameName =
//           existingOption.optionName.trim().toLowerCase() ==
//           sewingOption.optionName.trim().toLowerCase();
//       final isSameOption = isEditing && existingOption.id == sewingOption.id;
//       return sameName && !isSameOption;
//     });

//     if (isExist) {
//       MessageServiceProvider.snackBar(
//         message: "خيار الخياطة موجود مسبقاً",
//         toastType: ToastType.error,
//       );
//       return false;
//     } else {
//       final response =
//           isEditing
//               ? await _updateSewingOptionUseCase.call(sewingOption)
//               : await _addSewingOptionUseCase.call(sewingOption);
//       return response.fold(
//         (failure) {
//           MessageServiceProvider.toast(
//             toastType: ToastType.error,
//             message: failure.message,
//           );
//           return false;
//         },
//         (_) {
//           fetchSewingOptions();
//           Get.back();
//           return true;
//         },
//       );
//     }
//   }

//   Future<void> deleteSewingOption(int id) async {
//     final response = await _deleteSewingOptionUseCase.call(id);
//     response.fold((failure) => print("Error: $failure"), (_) {
//       refreshKey.value--;
//       fetchSewingOptions();
//     });
//   }

//   SewingOptionEntity findById(int id) {
//     return sewingOptions.firstWhere(
//       (option) => option.id == id,
//       orElse: () => SewingOptionEntity.empty(),
//     );
//   }

//   SewingOptionEntity findByName(String name) {
//     return sewingOptions.firstWhere(
//       (option) => option.optionName == name,
//       orElse: () => SewingOptionEntity.empty(),
//     );
//   }
// }
