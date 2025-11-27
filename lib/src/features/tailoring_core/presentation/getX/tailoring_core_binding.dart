import 'package:get/get.dart';
import 'tailoring_core_controller.dart';

class tailoringCoreBinding implements Bindings {
  @override
  void dependencies() => Get.lazyPut(() => tailoringCoreController());
}
