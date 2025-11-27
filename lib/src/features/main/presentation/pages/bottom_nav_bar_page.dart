import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/types/list.dart';
import 'package:tailoring/src/features/main/presentation/getX/bottomnav_controller.dart';
import 'package:tailoring/src/features/main/presentation/widgets/bottom_navbar_widget.dart';

class BottomNavBarPage extends StatelessWidget {
  BottomNavBarPage({super.key});
  final BottomNavController _bottomNavController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _bottomNavController.pageController,
        reverse: false,
        onPageChanged: _bottomNavController.onPageChanged,
        children: List.generate(
          AppList.bottomNavBarRootList.length,
          (index) => AppList.bottomNavBarRootList[index]['page'],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: BottomNavBarWidget(
        controller: _bottomNavController,
        pageController: _bottomNavController.pageController,
        bottomNavBarDataList: AppList.bottomNavBarRootList,
      ),
    );
  }
}
