import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/asset_constants.dart';
import 'package:tailoring/src/core/constants/constants.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/utils/direction_utils.dart';
import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/core/widgets/indicators/ds_loading_indicator.dart';
import 'package:tailoring/src/core/widgets/indicators/empty_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/size_guide/size_guidecontroller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/size_guide/add_size_guide_widget.dart';

class SizeGuidePage extends StatelessWidget {
  const SizeGuidePage({super.key});

  void _openAddSizeGuide() {
    Get.bottomSheet(
      const AddSizeGuideWidget(isEditing: false),
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBarWidget(title: "القياسات"),
      body: GetBuilder<SizeGuidesController>(
        builder: (controller) {
          // عرض loading بسيط
          if (controller.isLoading.value) {
            return const Center(child: DSLoadingIndicator());
          }

          // عرض حالة فارغة
          if (controller.sizeGuides.isEmpty) {
            return const EmptyWidget(
              imageName: AssetConstants.add,
              label: "اضغط لإضافة قياس جديد",
            );
          }

          // عرض القائمة
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12),
            separatorBuilder:
                (context, index) => const DividerWidget(height: 18),
            itemCount: controller.sizeGuides.length,
            itemBuilder: (context, index) {
              final sizeGuide = controller.sizeGuides[index];
              return _SimpleSizeGuideItem(sizeGuide: sizeGuide);
            },
          );
        },
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddSizeGuide,
        icon: AppIcons.add,
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
    );
  }
}

class _SimpleSizeGuideItem extends StatelessWidget {
  final SizeGuideEntity sizeGuide;

  const _SimpleSizeGuideItem({required this.sizeGuide});

  void _openEditSizeGuide() {
    Get.bottomSheet(
      AddSizeGuideWidget(isEditing: true, sizeGuide: sizeGuide),
      isScrollControlled: true,
    );
  }

  void _deleteSizeGuide() {
    final controller = Get.find<SizeGuidesController>();
    Get.defaultDialog(
      title: "حذف القياس",
      middleText: "هل أنت متأكد من حذف ${sizeGuide.sizeName}؟",
      textConfirm: "نعم",
      textCancel: "لا",
      onConfirm: () {
        controller.deleteSizeGuide(sizeGuide.id!);
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(sizeGuide.sizeName, style: context.bodyMedium),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: _openEditSizeGuide,
                  child: CustomIconWidget(
                    icon: FontAwesomeIcons.edit,
                    color: context.primaryColor,
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: _deleteSizeGuide,
                  child: CustomIconWidget(
                    icon: FontAwesomeIcons.trashCan,
                    color: context.errorColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/constants/constants.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/utils/direction_utils.dart';
// import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// import 'package:tailoring/src/core/widgets/divider_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/widgets/size_guide/add_size_guide_widget.dart';

// class SizeGuidePage extends StatelessWidget {
//   SizeGuidePage({super.key});

//   final List<SizeGuideEntity> units = [
//     SizeGuideEntity(
//       sizeName: "طول امام",
//       status: true,
//       createdAt: "2024-01-01",
//     ),

//     SizeGuideEntity(sizeName: "طول خلف", status: true, createdAt: "2024-02-01"),
//     SizeGuideEntity(sizeName: "الكتف", status: false, createdAt: "2024-03-01"),
//     SizeGuideEntity(
//       sizeName: "طول اليد",
//       status: true,
//       createdAt: "2024-04-01",
//     ),

//     SizeGuideEntity(sizeName: "الوسع", status: false, createdAt: "2024-05-01"),

//     SizeGuideEntity(
//       sizeName: "وسع الصدر",
//       status: true,
//       createdAt: "2024-06-01",
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: customAppBarWidget(title: "القياسات"),
//       body: ListView.separated(
//         padding: EdgeInsets.symmetric(vertical: 12),
//         shrinkWrap: true,
//         itemCount: units.length,
//         separatorBuilder: (context, index) => DividerWidget(height: 18),
//         itemBuilder:
//             (context, index) => Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Row(
//                 spacing: 20,
//                 children: [
//                   Expanded(
//                     flex: 2,
//                     child: Text(
//                       units[index].sizeName,
//                       style: context.bodyMedium,
//                     ),
//                   ),

//                   Expanded(
//                     flex: 1,
//                     child: Row(
//                       spacing: 20,
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         CustomIconWidget(icon: FontAwesomeIcons.edit),

//                         CustomIconWidget(
//                           icon: FontAwesomeIcons.trashCan,
//                           color: context.errorColor,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//       ),

//       floatingActionButton: CustomFloatingActionButton(
//         onPressed: () {
//           Get.bottomSheet(AddSizeGuideWidget(), isScrollControlled: true);
//         },
//         icon: AppIcons.add,
//       ),

//       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
//         context,
//       ),
//     );
//   }
// }
