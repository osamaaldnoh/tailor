import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/fabrics_repository_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/fabrics_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/fabrics_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/fabrics_usecase.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/fabrics/fabrics_controller.dart';

class FabricsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FabricsLocalDataSource>(
      () => FabricsLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<FabricsRepository>(
      () => FabricsRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllFabricsUseCase>(
      () => FetchAllFabricsUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<CheckFabricCodeExistsUseCase>(
      () => CheckFabricCodeExistsUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddFabricUseCase>(
      () => AddFabricUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateFabricUseCase>(
      () => UpdateFabricUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteFabricUseCase>(
      () => DeleteFabricUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => FabricsController(
        fetchAllFabricsUseCase: Get.find(),
        addFabricUseCase: Get.find(),
        updateFabricUseCase: Get.find(),
        deleteFabricUseCase: Get.find(),
        checkFabricCodeExistsUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
