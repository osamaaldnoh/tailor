import 'package:get/get.dart';
import 'order_controller.dart';

class orderBinding implements Bindings {
  @override
  void dependencies() =>
      Get.lazyPut(() => CategorySelectionController(), fenix: true);
}
