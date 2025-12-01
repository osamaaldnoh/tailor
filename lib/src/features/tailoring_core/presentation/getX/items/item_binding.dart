// ItemBinding
import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/items_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/items_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/item_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/item_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

class ItemBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemsLocalDataSource>(
      () => ItemsLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<ItemRepository>(
      () => ItemsRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllItemsUseCase>(
      () => FetchAllItemsUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddItemUseCase>(() => AddItemUseCase(Get.find()), fenix: true);

    Get.lazyPut<UpdateItemUseCase>(
      () => UpdateItemUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteItemUseCase>(
      () => DeleteItemUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchItemCodeUsecases>(
      () => FetchItemCodeUsecases(repository: Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => ItemController(
        fetchItemsUseCase: Get.find(),
        addItemUseCase: Get.find(),
        updateItemUseCase: Get.find(),
        deleteItemUseCase: Get.find(),
        fetchItemCodeUsecases: Get.find(),
      ),
      fenix: true,
    );
  }
}
