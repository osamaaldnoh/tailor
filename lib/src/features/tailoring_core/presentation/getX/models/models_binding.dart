import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/models_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/models_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/models_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/models_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';

class ModelsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ModelsLocalDataSource>(
      () => ModelsLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<ModelsRepository>(
      () => ModelsRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllModelsUseCase>(
      () => FetchAllModelsUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddModelUseCase>(
      () => AddModelUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateModelUseCase>(
      () => UpdateModelUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteModelUseCase>(
      () => DeleteModelUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => ModelsController(
        fetchModelsUseCase: Get.find(),
        addModelUseCase: Get.find(),
        updateModelUseCase: Get.find(),
        deleteModelUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
