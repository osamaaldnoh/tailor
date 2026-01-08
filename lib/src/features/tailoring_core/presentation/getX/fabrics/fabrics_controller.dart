import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabrics_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/fabrics_usecase.dart';

class FabricsController extends GetxController {
  final FetchAllFabricsUseCase _fetchAllFabricsUseCase;
  final AddFabricUseCase _addFabricUseCase;
  final UpdateFabricUseCase _updateFabricUseCase;
  final DeleteFabricUseCase _deleteFabricUseCase;
  final CheckFabricCodeExistsUseCase _checkFabricCodeExistsUseCase;

  FabricsController({
    required FetchAllFabricsUseCase fetchAllFabricsUseCase,
    required AddFabricUseCase addFabricUseCase,
    required UpdateFabricUseCase updateFabricUseCase,
    required DeleteFabricUseCase deleteFabricUseCase,
    required CheckFabricCodeExistsUseCase checkFabricCodeExistsUseCase,
  }) : _fetchAllFabricsUseCase = fetchAllFabricsUseCase,
       _addFabricUseCase = addFabricUseCase,
       _updateFabricUseCase = updateFabricUseCase,
       _deleteFabricUseCase = deleteFabricUseCase,
       _checkFabricCodeExistsUseCase = checkFabricCodeExistsUseCase;

  List<FabricsEntity> fabrics = [];
  List<FabricsEntity> searchResults = [];
  List<Color> availableColors = [];
  bool isLoading = false;
  bool isSearching = false;

  @override
  void onReady() {
    fetchAllFabrics();
    // getAvailableColors();
    super.onReady();
  }

  Future<void> fetchAllFabrics() async {
    isLoading = true;
    update();

    final response = await _fetchAllFabricsUseCase(NoParams());

    response.fold(
      (failure) {
        MessageServiceProvider.snackBar(
          message: "فشل في تحميل الأقمشة",
          toastType: ToastType.error,
        );
      },
      (data) {
        fabrics = data;
      },
    );

    isLoading = false;
    update();
  }

  Future<bool> addOrUpdateFabric({
    required bool isEditing,
    required FabricsEntity fabric,
  }) async {
    // التحقق من عدم تكرار كود القماش
    final response = await _checkFabricCodeExistsUseCase.call(
      fabric.fabricCode,
      isEditing ? fabric.id : null,
    );

    final exists = response.fold((failure) {
      MessageServiceProvider.toast(
        toastType: ToastType.error,
        message: failure.message,
      );
      return true;
    }, (exists) => exists);

    if (exists) {
      MessageServiceProvider.snackBar(
        message: "كود القماش موجود مسبقاً",
        toastType: ToastType.error,
      );
      return false;
    }

    // إضافة أو تحديث القماش
    final addOrUpdateResponse =
        isEditing
            ? await _updateFabricUseCase.call(fabric)
            : await _addFabricUseCase.call(fabric);

    return addOrUpdateResponse.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: failure.message,
        );
        return false;
      },
      (_) {
        fetchAllFabrics();
        // getAvailableColors();
        return true;
      },
    );
  }

  Future<void> deleteFabric(int id) async {
    final response = await _deleteFabricUseCase.call(id);

    response.fold(
      (failure) {
        MessageServiceProvider.toast(
          toastType: ToastType.error,
          message: "فشل في حذف القماش",
        );
      },
      (_) {
        fetchAllFabrics();
        // getAvailableColors();
      },
    );
  }

  Future<bool> checkFabricCodeExists(String code, {int? excludeId}) async {
    final result = await _checkFabricCodeExistsUseCase.call(code, excludeId);

    return result.fold((failure) {
      MessageServiceProvider.toast(
        toastType: ToastType.error,
        message: failure.message,
      );
      return true;
    }, (exists) => exists);
  }

  // Future<void> getAvailableColors() async {
  //   final colorsSet = <Color>{};

  //   for (var fabric in fabrics) {
  //     colorsSet.addAll(fabric.colors);
  //   }

  //   availableColors = colorsSet.toList();
  // }

  FabricsEntity findById(int id) {
    return fabrics.firstWhere(
      (fabric) => fabric.id == id,
      orElse: () => FabricsEntity.empty(),
    );
  }

  FabricsEntity findByCode(String fabricCode) {
    return fabrics.firstWhere(
      (fabric) => fabric.fabricCode == fabricCode,
      orElse: () => FabricsEntity.empty(),
    );
  }

  List<FabricsEntity> getActiveFabrics() {
    return fabrics.where((fabric) => fabric.isDeleted != true).toList();
  }

  List<FabricsEntity> getFabricsByColors(List<Color> colors) {
    return fabrics.where((fabric) {
      return fabric.colors.any((color) => colors.contains(color));
    }).toList();
  }

  void clearSearch() {
    searchResults = [];
    isSearching = false;
    update();
  }
}
