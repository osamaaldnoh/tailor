import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/sewing_options_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/sewing_options_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/sewing_options_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/sewing_options_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/sewing_options/sewing_options_controller.dart';

class SewingOptionsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SewingOptionsLocalDataSource>(
      () => SewingOptionsLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<SewingOptionsRepository>(
      () => SewingOptionsRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllSewingOptionsUseCase>(
      () => FetchAllSewingOptionsUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddSewingOptionUseCase>(
      () => AddSewingOptionUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateSewingOptionUseCase>(
      () => UpdateSewingOptionUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteSewingOptionUseCase>(
      () => DeleteSewingOptionUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => SewingOptionsController(
        fetchSewingOptionsUseCase: Get.find(),
        addSewingOptionUseCase: Get.find(),
        updateSewingOptionUseCase: Get.find(),
        deleteSewingOptionUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
