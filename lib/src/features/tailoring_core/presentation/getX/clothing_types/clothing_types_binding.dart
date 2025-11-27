import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/clothing_types_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/clothing_types_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/clothing_types_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/clothing_types_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/clothing_types/clothing_types_controller.dart';

class ClothingTypesBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClothingTypesLocalDataSource>(
      () => ClothingTypesLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<ClothingTypesRepository>(
      () => ClothingTypesRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllClothingTypesUseCase>(
      () => FetchAllClothingTypesUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddClothingTypeUseCase>(
      () => AddClothingTypeUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateClothingTypeUseCase>(
      () => UpdateClothingTypeUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteClothingTypeUseCase>(
      () => DeleteClothingTypeUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => ClothingTypesController(
        fetchClothingTypesUseCase: Get.find(),
        addClothingTypeUseCase: Get.find(),
        updateClothingTypeUseCase: Get.find(),
        deleteClothingTypeUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
