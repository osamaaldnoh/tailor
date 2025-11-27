// ItemUnitBinding
import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/item_unit_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/item_unit_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/item_unit_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/item_unit_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_unit/item_unit_controller.dart';

class ItemUnitBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemUnitsLocalDataSource>(
      () => ItemUnitsLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<ItemUnitRepository>(
      () => ItemUnitRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllItemUnitUseCase>(
      () => FetchAllItemUnitUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddItemUnitUseCase>(
      () => AddItemUnitUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateItemUnitUseCase>(
      () => UpdateItemUnitUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteItemUnitUseCase>(
      () => DeleteItemUnitUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => ItemUnitController(
        fetchItemUnitsUseCase: Get.find(),
        addItemUnitUseCase: Get.find(),
        updateItemUnitUseCase: Get.find(),
        deleteItemUnitUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
