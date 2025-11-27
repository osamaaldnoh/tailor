import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavController extends GetxController {
  final pageController = PageController();
  RxInt currentIndex = 0.obs;

  void onPageChanged(int index) {
    currentIndex(index);
  }
}
