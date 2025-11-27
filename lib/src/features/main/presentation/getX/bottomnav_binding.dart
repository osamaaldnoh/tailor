import 'package:get/get.dart';
import 'bottomnav_controller.dart';

class BottomNavBinding implements Bindings {
  @override
  void dependencies() => Get.lazyPut(() => BottomNavController());
}
