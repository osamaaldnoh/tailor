import 'package:get/get.dart';
import 'order_controller.dart';

class orderBinding implements Bindings {
  @override
  void dependencies() {
    //       Get.lazyPut<OrderLocalDataSource>(() => OrderLocalDataSourceImpl(
    //       sharedPreferences: Get.find(),
    //     ));

    // // Repository
    //     Get.lazyPut<OrderRepository>(() => OrderRepositoryImpl(
    //       remoteDataSource: Get.find(),
    //       localDataSource: Get.find(),
    //       networkInfo: Get.find(),
    //     ));

    //       // Use Cases
    //     Get.lazyPut(() => CreateOrderUseCase(Get.find()));
    //     Get.lazyPut(() => GetOrdersUseCase(Get.find()));
    //     Get.lazyPut(() => UpdateOrderStatusUseCase(Get.find()));

    Get.lazyPut(
      () => OrderController(
        // createOrderUseCase: Get.find(),
        // getOrdersUseCase: Get.find(),
        // updateOrderStatusUseCase: Get.find(),
      ),
    );
  }
}
