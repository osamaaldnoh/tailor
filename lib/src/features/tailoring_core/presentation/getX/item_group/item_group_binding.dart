// ItemGroupBinding
import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/data/implements/item_group_impl.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/item_group_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/item_group_repository.dart';
import 'package:tailoring/src/features/tailoring_core/domain/usecases/item_group_usecases.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';

class ItemGroupBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemGroupLocalDataSource>(
      () => ItemGroupLocalDataSourceImpl(),
      fenix: true,
    );

    Get.lazyPut<ItemGroupRepository>(
      () => ItemGroupRepositoryImpl(localDataSource: Get.find()),
      fenix: true,
    );

    Get.lazyPut<FetchAllItemGroupsUseCase>(
      () => FetchAllItemGroupsUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AddItemGroupUseCase>(
      () => AddItemGroupUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<UpdateItemGroupUseCase>(
      () => UpdateItemGroupUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DeleteItemGroupUseCase>(
      () => DeleteItemGroupUseCase(Get.find()),
      fenix: true,
    );

    Get.lazyPut(
      () => ItemGroupController(
        fetchItemGroupsUseCase: Get.find(),
        addItemGroupUseCase: Get.find(),
        updateItemGroupUseCase: Get.find(),
        deleteItemGroupUseCase: Get.find(),
      ),
      fenix: true,
    );
  }
}
