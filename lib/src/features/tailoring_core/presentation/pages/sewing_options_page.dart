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
import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/sewing_options/sewing_options_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/sewing_options/add_sewing_options_widget.dart';

class SewingOptionsPage extends StatelessWidget {
  const SewingOptionsPage({super.key});

  void _openAddSewingOption() {
    Get.bottomSheet(
      const AddSewingOptionsWidget(isEditing: false),
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBarWidget(
        title: "خيارات الخياطة",
      ), // تم التصحيح من "القياسات"
      body: GetBuilder<SewingOptionsController>(
        builder: (controller) {
          // عرض loading بسيط
          if (controller.isLoading) {
            return const Center(child: DSLoadingIndicator());
          }

          // عرض حالة فارغة
          if (controller.sewingOptions.isEmpty) {
            return const EmptyWidget(
              imageName: AssetConstants.add,
              label: "اضغط لإضافة خيار جديد",
            );
          }

          // عرض القائمة
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 12),
            separatorBuilder:
                (context, index) => const DividerWidget(height: 18),
            itemCount: controller.sewingOptions.length,
            itemBuilder: (context, index) {
              final sewingOption = controller.sewingOptions[index];
              return _SimpleSewingOptionItem(sewingOption: sewingOption);
            },
          );
        },
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddSewingOption,
        icon: AppIcons.add,
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
    );
  }
}

class _SimpleSewingOptionItem extends StatelessWidget {
  final SewingOptionEntity sewingOption;

  const _SimpleSewingOptionItem({required this.sewingOption});

  void _openEditSewingOption() {
    Get.bottomSheet(
      AddSewingOptionsWidget(isEditing: true, sewingOption: sewingOption),
      isScrollControlled: true,
    );
  }

  void _deleteSewingOption() {
    final controller = Get.find<SewingOptionsController>();
    Get.defaultDialog(
      title: "حذف الخيار",
      middleText: "هل أنت متأكد من حذف ${sewingOption.optionName}؟",
      textConfirm: "نعم",
      textCancel: "لا",
      onConfirm: () {
        controller.deleteSewingOption(sewingOption.id!);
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
            child: Text(sewingOption.optionName, style: context.bodyMedium),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: _openEditSewingOption,
                  child: CustomIconWidget(
                    icon: FontAwesomeIcons.edit,
                    color: context.primaryColor,
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: _deleteSewingOption,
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
// import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/widgets/sewing_options/add_sewing_options_widget.dart';

// class SewingOptionsPage extends StatelessWidget {
//   SewingOptionsPage({super.key});

//   final List<SewingOptionEntity> units = [
//     SewingOptionEntity(
//       optionName: "جيب قلم",
//       status: true,
//       createdAt: "2024-01-01",
//     ),

//     SewingOptionEntity(
//       optionName: "جيب جوال",
//       status: true,
//       createdAt: "2024-02-01",
//     ),
//     SewingOptionEntity(
//       optionName: "زرار مرفوع فوق الجبزور",
//       status: false,
//       createdAt: "2024-03-01",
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
//                       units[index].optionName,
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
//           Get.bottomSheet(AddSewingOptionsWidget(), isScrollControlled: true);
//         },
//         icon: AppIcons.add,
//       ),

//       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
//         context,
//       ),
//     );
//   }
// }
