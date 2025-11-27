import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/unit_guides_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/unit_guides_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/unit_guides_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/unit_guides_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';

class UnitGuidesBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UnitGuidesLocalDataSource>(
      () => UnitGuidesLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<UnitGuidesRepository>(
      () => UnitGuidesRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllUnitGuidesUseCase>(
      () => FetchAllUnitGuidesUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddUnitGuideUseCase>(
      () => AddUnitGuideUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateUnitGuideUseCase>(
      () => UpdateUnitGuideUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteUnitGuideUseCase>(
      () => DeleteUnitGuideUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => UnitGuidesController(
        fetchUnitGuidesUseCase: Get.find(),
        addUnitGuideUseCase: Get.find(),
        updateUnitGuideUseCase: Get.find(),
        deleteUnitGuideUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
