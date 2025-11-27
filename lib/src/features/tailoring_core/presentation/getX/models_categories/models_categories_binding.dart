import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/model_categories_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/model_categories_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/models_categories_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/models_categories_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

class ModelCategoriesBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ModelCategoriesLocalDataSource>(
      () => ModelCategoriesLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<ModelsCategoriesRepository>(
      () => ModelCategoriesRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllModelCategoriesUseCase>(
      () => FetchAllModelCategoriesUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddModelCategoryUseCase>(
      () => AddModelCategoryUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateModelCategoryUseCase>(
      () => UpdateModelCategoryUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteModelCategoryUseCase>(
      () => DeleteModelCategoryUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => ModelCategoriesController(
        fetchModelCategoriesUseCase: Get.find(),
        addModelCategoryUseCase: Get.find(),
        updateModelCategoryUseCase: Get.find(),
        deleteModelCategoryUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
