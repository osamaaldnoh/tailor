// ItemTypeBinding
import 'package:get/get.dart';
import 'package:tailoring/src/features/app_initialization/data/implements/implements.dart';
import 'package:tailoring/src/features/app_initialization/data/sources/sources.dart';
import 'package:tailoring/src/features/app_initialization/domain/repositories/repositories.dart';
import 'package:tailoring/src/features/app_initialization/domain/usecases/usecases.dart';
import 'package:tailoring/src/features/app_initialization/presentation/getX/app_initialization_controller.dart';

class AppInitializationBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppInitializationLocalDataSource>(
      () => AppInitializationLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<AppInitializationRepository>(
      () => AppInitializationRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<InitializeDefaultItemTypesUseCase>(
      () => InitializeDefaultItemTypesUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(() => AppInitializationController(Get.find()), fenix: true);
  }
}
