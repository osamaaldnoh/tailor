// ItemTypeBinding
import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/item_type_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/item_type_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/items_types_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/item_type_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_type/item_type_controller.dart';

class ItemTypeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemTypesLocalDataSource>(
      () => ItemTypesLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<ItemsTypesRepository>(
      () => ItemTypeRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllItemTypesUseCase>(
      () => FetchAllItemTypesUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddItemTypeUseCase>(
      () => AddItemTypeUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateItemTypeUseCase>(
      () => UpdateItemTypeUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteItemTypeUseCase>(
      () => DeleteItemTypeUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => ItemTypeController(
        fetchItemTypesUseCase: Get.find(),
        addItemTypeUseCase: Get.find(),
        updateItemTypeUseCase: Get.find(),
        deleteItemTypeUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
