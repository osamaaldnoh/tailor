import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/size_guides_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/size_guides_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/size_guide_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/size_guide_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/size_guide/size_guidecontroller.dart';

class SizeGuidesBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SizeGuidesLocalDataSource>(
      () => SizeGuidesLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<SizeGuideRepository>(
      () => SizeGuidesRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllSizeGuidesUseCase>(
      () => FetchAllSizeGuidesUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddSizeGuideUseCase>(
      () => AddSizeGuideUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateSizeGuideUseCase>(
      () => UpdateSizeGuideUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteSizeGuideUseCase>(
      () => DeleteSizeGuideUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => SizeGuidesController(
        fetchSizeGuidesUseCase: Get.find(),
        addSizeGuideUseCase: Get.find(),
        updateSizeGuideUseCase: Get.find(),
        deleteSizeGuideUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
