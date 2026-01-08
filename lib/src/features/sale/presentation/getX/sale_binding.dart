import 'package:get/get.dart';
import 'sale_controller.dart';

class SaleBinding implements Bindings {
  @override
  void dependencies() =>
      Get.lazyPut(() => CategorySelectionController(), fenix: true);
}
