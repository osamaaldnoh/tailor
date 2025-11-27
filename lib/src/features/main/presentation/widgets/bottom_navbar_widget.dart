import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/routes/app_routes.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/features/main/presentation/getX/bottomnav_controller.dart';

class BottomNavBarWidget extends StatelessWidget {
  const BottomNavBarWidget({
    super.key,
    required this.controller,
    required this.pageController,
    required this.bottomNavBarDataList,
  });

  final BottomNavController controller;
  final PageController pageController;
  final List<Map<String, dynamic>> bottomNavBarDataList;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,

      children: [
        Container(
          width: 170,
          // width: 240,
          // padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          height: 60,
          // padding: const EdgeInsets.symmetric(horizontal: 10),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: context.background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: context.lightIconColors.withOpacity(.2),
              width: 1.5,
            ),
            // borderRadius: BorderRadius.circular(RadiusManager.r10),
            // boxShadow: [
            //   BoxShadow(
            //     color: context.outlineColor.withOpacity(.1),
            //     blurRadius: 15,
            //     spreadRadius: 0,
            //     offset: const Offset(1, 1),
            //   ),
            // ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              bottomNavBarDataList.length,
              (index) => Obx(
                () => GestureDetector(
                  onTap: () {
                    controller.onPageChanged(index);
                    pageController.animateToPage(
                      controller.currentIndex.value,
                      duration: const Duration(microseconds: 300),
                      curve: Curves.fastOutSlowIn,
                    );
                  },
                  child: Container(
                    alignment: Alignment.center,
                    // // height: SizeManager.s50,
                    // // width: SizeManager.s50,
                    width: 44,
                    height: 44,
                    // height: 40,
                    // width: 40,
                    // alignment: Alignment.center,
                    // padding: const EdgeInsets.all(PaddingManager.p2),
                    decoration: BoxDecoration(
                      // color:
                      //     controller.currentIndex.value == index
                      //         ? context.primaryColor
                      //         : Colors.transparent,
                      border: Border.all(
                        color:
                            controller.currentIndex.value == index
                                ? context.primaryColor.withOpacity(.2)
                                : Colors.transparent,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: FaIcon(
                        bottomNavBarDataList[index]['icon'], // size: 20,
                        color:
                            controller.currentIndex.value == index
                                ? context.primaryColor
                                : context.lightIconColors,
                        size: 27,
                      ),
                    ),
                    // CustomIconWidget(
                    //   icon: bottomNavBarDataList[index]['icon'],
                    //   iconColor: controller.currentIndex.value == index
                    //       ? AppColor.bgColor
                    //       : AppColor.labelColor,
                    //   iconSize: SizeManager.s22,
                    //   // size: SizeManager.s20,
                    // ),
                  ),
                ),
              ),
            ),
          ),
        ),

        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.bottomNavBar),
          child: Container(
            // height: SizeManager.s70,
            // width: SizeManager.s70,
            width: 60,
            height: 60,
            margin: const EdgeInsets.symmetric(horizontal: 30),

            // alignment: Alignment.center,
            // padding: const EdgeInsets.symmetric(
            //     horizontal: PaddingManager.p12, vertical: PaddingManager.p10),
            decoration: BoxDecoration(
              color: context.background,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: context.lightIconColors.withOpacity(.2),
                width: 1.5,
              ),
            ),
            // decoration: BoxDecoration(
            //   color: context.bgLight,

            //   // shape: BoxShape.circle,
            //   borderRadius: BorderRadius.circular(16),
            //   boxShadow: [
            //     BoxShadow(
            //       color: context.outlineColor.withOpacity(.1),
            //       blurRadius: 15,
            //       spreadRadius: 0,
            //       offset: const Offset(1, 1),
            //     ),
            //   ],
            // ),
            child: Center(
              child: CustomIconWidget(
                icon: FontAwesomeIcons.gear,
                color: context.lightIconColors,
                // : AppColor.labelColor,
                // iconSize: 25,
                // iconSize: SizeManager.s26,
                // size: SizeManager.s20,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
