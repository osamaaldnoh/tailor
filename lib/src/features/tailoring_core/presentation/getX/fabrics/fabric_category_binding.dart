import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/fabric_category_repository_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/fabric_category_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/fabric_category_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/fabric_category_usecase.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabric_category_controller.dart';

class FabricCategoryBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FabricCategoryLocalDataSource>(
      () => FabricCategoryLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<FabricCategoryRepository>(
      () => FabricCategoryRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllFabricCategoriesUseCase>(
      () => FetchAllFabricCategoriesUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddFabricCategoryUseCase>(
      () => AddFabricCategoryUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateFabricCategoryUseCase>(
      () => UpdateFabricCategoryUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteFabricCategoryUseCase>(
      () => DeleteFabricCategoryUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => FabricCategoryController(
        fetchAllFabricCategoriesUseCase: Get.find(),
        addFabricCategoryUseCase: Get.find(),
        updateFabricCategoryUseCase: Get.find(),
        deleteFabricCategoryUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
