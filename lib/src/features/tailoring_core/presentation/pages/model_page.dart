import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_icons.dart';
import 'package:tailoring/src/core/constants/asset_constants.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/utils/direction_utils.dart';
import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/core/widgets/indicators/ds_loading_indicator.dart';
import 'package:tailoring/src/core/widgets/indicators/empty_widget.dart';
import 'package:tailoring/src/core/widgets/media/custom_image.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/models/add_model_widget.dart';

class ModelsPage extends StatelessWidget {
  const ModelsPage({super.key});

  void _openAddModel() {
    Get.bottomSheet(
      const AddModelWidget(isEditing: false),
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    // تحميل التصنيفات مسبقاً
    final categoriesController = Get.find<ModelCategoriesController>();

    return Scaffold(
      appBar: customAppBarWidget(title: "الموديلات"),
      body: GetBuilder<ModelsController>(
        builder: (controller) {
          // عرض loading بسيط
          if (controller.isLoading) {
            return const Center(child: DSLoadingIndicator());
          }

          // عرض حالة فارغة
          if (controller.models.isEmpty) {
            return const EmptyWidget(
              imageName: AssetConstants.add,
              label: "اضغط لإضافة موديل جديد",
            );
          }

          // عرض القائمة
          return ListView.separated(
            separatorBuilder: (_, __) => const DividerWidget(height: 18),
            itemCount: controller.models.length,
            itemBuilder: (context, index) {
              final model = controller.models[index];
              return _SimpleModelItem(
                model: model,
                categoriesController: categoriesController,
              );
            },
          );
        },
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddModel,
        icon: AppIcons.add,
      ),
    );
  }
}

class _SimpleModelItem extends StatelessWidget {
  final ModelEntity model;
  final ModelCategoriesController categoriesController;

  const _SimpleModelItem({
    required this.model,
    required this.categoriesController,
  });

  void _openEditModel() {
    Get.bottomSheet(
      AddModelWidget(isEditing: true, model: model),
      isScrollControlled: true,
    );
  }

  void _deleteModel() {
    final controller = Get.find<ModelsController>();
    Get.defaultDialog(
      title: "حذف الموديل",
      middleText: "هل أنت متأكد من حذف ${model.modelName}؟",
      textConfirm: "نعم",
      textCancel: "لا",
      onConfirm: () {
        controller.deleteModel(model.id!);
        Get.back();
      },
    );
  }

  // الحصول على اسم التصنيف من الـ ID
  String _getCategoryName(int? categoryId) {
    if (categoryId == null) return 'غير محدد';
    try {
      final category = categoriesController.findById(categoryId);
      return category.mcName;
    } catch (e) {
      return 'غير محدد';
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryName = _getCategoryName(model.mcId);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // صورة الموديل
          CustomImage(width: 70, height: 70, imageMemory: model.modelProfile),
          const SizedBox(width: 12),

          // اسم ومعلومات
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        model.modelName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: _openEditModel,
                          child: CustomIconWidget(
                            icon: FontAwesomeIcons.edit,
                            color: context.primaryColor,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 16),
                        GestureDetector(
                          onTap: _deleteModel,
                          child: CustomIconWidget(
                            icon: FontAwesomeIcons.trashCan,
                            size: 18,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: context.outlineColor,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            color: context.primaryColor,
                            FontAwesomeIcons.layerGroup,
                            size: 12,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            categoryName,
                            style: context.xsSubLabelSmall.apply(
                              color: context.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Icon(FontAwesomeIcons.sortNumericDown, size: 12),
                        const SizedBox(width: 6),
                        Text(
                          "الترتيب: ${model.modelOrdering ?? '-'}",
                          style: context.subLabelSmall,
                        ),
                      ],
                    ),
                  ],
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
// import 'package:tailoring/src/core/constants/app_icons.dart';
// import 'package:tailoring/src/core/constants/asset_constants.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/utils/direction_utils.dart';
// import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// import 'package:tailoring/src/core/widgets/divider_widget.dart';
// import 'package:tailoring/src/core/widgets/indicators/ds_loading_indicator.dart';
// import 'package:tailoring/src/core/widgets/indicators/empty_widget.dart';
// import 'package:tailoring/src/core/widgets/media/custom_image.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/widgets/models/add_model_widget.dart';

// class ModelsPage extends StatelessWidget {
//   const ModelsPage({super.key});

//   void _openAddModel() {
//     Get.bottomSheet(
//       const AddModelWidget(isEditing: false),
//       isDismissible: true,
//       isScrollControlled: true,
//     );
//   }

  

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: customAppBarWidget(title: "الموديلات"),
//       body: GetBuilder<ModelsController>(
//         builder: (controller) {
//           // عرض loading بسيط
//           if (controller.isLoading) {
//             return const Center(child: DSLoadingIndicator());
//           }

//           // عرض حالة فارغة
//           if (controller.models.isEmpty) {
//             return const EmptyWidget(
//               imageName: AssetConstants.add,
//               label: "اضغط لإضافة موديل جديد",
//             );
//           }

//           // عرض القائمة
//           return ListView.separated(
//             separatorBuilder: (_, __) => const DividerWidget(height: 18),
//             itemCount: controller.models.length,
//             itemBuilder: (context, index) {
//               final model = controller.models[index];
//               return _SimpleModelItem(model: model);
//             },
//           );
//         },
//       ),
//       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
//         context,
//       ),
//       floatingActionButton: CustomFloatingActionButton(
//         onPressed: _openAddModel,
//         icon: AppIcons.add,
//       ),
//     );
//   }
// }

// class _SimpleModelItem extends StatelessWidget {
//   final ModelEntity model;

//   const _SimpleModelItem({required this.model});

//   void _openEditModel() {
//     Get.bottomSheet(
//       AddModelWidget(isEditing: true, model: model),
//       isScrollControlled: true,
//     );
//   }

//   void _deleteModel() {
//     final controller = Get.find<ModelsController>();
//     Get.defaultDialog(
//       title: "حذف الموديل",
//       middleText: "هل أنت متأكد من حذف ${model.modelName}؟",
//       textConfirm: "نعم",
//       textCancel: "لا",
//       onConfirm: () {
//         controller.deleteModel(model.id!);
//         Get.back();
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         children: [
//           // صورة الموديل
//           CustomImage(width: 70, height: 70, imageMemory: model.modelProfile),
//           const SizedBox(width: 12),

//           // اسم ومعلومات
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         model.modelName,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         GestureDetector(
//                           onTap: _openEditModel,
//                           child: CustomIconWidget(
//                             icon: FontAwesomeIcons.edit,
//                             color: context.primaryColor,
//                             size: 18,
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                         GestureDetector(
//                           onTap: _deleteModel,
//                           child: CustomIconWidget(
//                             icon: FontAwesomeIcons.trashCan,
//                             size: 18,
//                             color: Colors.redAccent,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 6),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 4,
//                       ),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(6),
//                         border: Border.all(
//                           color: context.outlineColor,
//                           width: 1,
//                         ),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             color: context.primaryColor,
//                             FontAwesomeIcons.layerGroup,
//                             size: 12,
//                           ),
//                           const SizedBox(width: 6),
//                           Text(
//                             "المجموعة: #${model.mcId}",
//                             style: context.xsSubLabelSmall.apply(
//                               color: context.primaryColor,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         Icon(FontAwesomeIcons.sortNumericDown, size: 12),
//                         const SizedBox(width: 6),
//                         Text(
//                           "الترتيب: ${model.modelOrdering ?? '-'}",
//                           style: context.subLabelSmall,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// // import 'package:flutter/material.dart';
// // import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/core/constants/app_icons.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/extensions/style_context.dart';
// // import 'package:tailoring/src/core/utils/direction_utils.dart';
// // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// // import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
// // import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// // import 'package:tailoring/src/core/widgets/divider_widget.dart';
// // import 'package:tailoring/src/core/widgets/media/custom_image.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';

// // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/widgets/models/add_model_widget.dart';

// // class ModelPage extends StatelessWidget {
// //   ModelPage({super.key});

// //   final List<ModelEntity> models = [
// //     ModelEntity(
// //       createdAt: "2023-10-01",
// //       status: true,
// //       mcId: 1,
// //       modelName: "Osama",
// //       modelOrdering: 1,
// //     ),
// //     ModelEntity(
// //       createdAt: "2023-10-01",
// //       status: true,
// //       mcId: 2,
// //       modelName: "Elegant Dress",
// //       modelOrdering: 2,
// //     ),
// //     ModelEntity(
// //       createdAt: "2023-10-01",
// //       status: true,
// //       mcId: 3,
// //       modelName: "Classic Style",
// //       modelOrdering: 3,
// //     ),
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: customAppBarWidget(title: "الموديلات"),

// //       body: ListView.separated(
// //         // padding: const EdgeInsets.all(16),
// //         separatorBuilder: (_, __) => DividerWidget(height: 18),
// //         itemCount: models.length,
// //         itemBuilder: (context, index) {
// //           final model = models[index];

// //           return Padding(
// //             padding: const EdgeInsets.symmetric(horizontal: 16),
// //             child: Row(
// //               children: [
// //                 // صورة الموديل
// //                 CustomImage(
// //                   width: 70,
// //                   height: 70,
// //                   // borderRadius: BorderRadius.circular(28),
// //                   imageMemory: model.modelProfile,
// //                 ),

// //                 // CircleAvatar(
// //                 //   radius: 26,
// //                 //   backgroundColor: Colors.grey.shade100,
// //                 //   backgroundImage:
// //                 //       model.modelProfile != null
// //                 //           ? MemoryImage(model.modelProfile!)
// //                 //           : null,
// //                 //   child:
// //                 //       model.modelProfile == null
// //                 //           ? const Icon(
// //                 //             FontAwesomeIcons.image,
// //                 //             size: 18,
// //                 //             color: Color(0xFFB0B0B0),
// //                 //           )
// //                 //           : null,
// //                 // ),
// //                 const SizedBox(width: 12),

// //                 // اسم ومعلومات
// //                 Expanded(
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Row(
// //                         children: [
// //                           Expanded(
// //                             child: Text(
// //                               model.modelName,
// //                               style: const TextStyle(
// //                                 fontSize: 16,
// //                                 fontWeight: FontWeight.w700,
// //                               ),
// //                             ),
// //                           ),

// //                           Row(
// //                             mainAxisAlignment: MainAxisAlignment.center,
// //                             children: [
// //                               CustomIconWidget(
// //                                 icon: FontAwesomeIcons.edit,
// //                                 color: context.primaryColor,
// //                                 size: 18,
// //                               ),

// //                               const SizedBox(width: 16),

// //                               CustomIconWidget(
// //                                 icon: FontAwesomeIcons.trashCan,
// //                                 size: 18,
// //                                 color: Colors.redAccent,
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //                       const SizedBox(height: 6),
// //                       Row(
// //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                         children: [
// //                           Container(
// //                             padding: const EdgeInsets.symmetric(
// //                               horizontal: 8,
// //                               vertical: 4,
// //                             ),
// //                             decoration: BoxDecoration(
// //                               // color: context.primaryColor.withOpacity(.1),
// //                               borderRadius: BorderRadius.circular(6),
// //                               border: Border.all(
// //                                 color: context.outlineColor,
// //                                 width: 1,
// //                               ),
// //                             ),
// //                             child: Row(
// //                               children: [
// //                                 Icon(
// //                                   color: context.primaryColor,
// //                                   FontAwesomeIcons.layerGroup,
// //                                   size: 12,
// //                                 ),
// //                                 const SizedBox(width: 6),
// //                                 Text(
// //                                   "المجموعة: #${model.mcId}",
// //                                   style: context.xsSubLabelSmall.apply(
// //                                     color: context.primaryColor,
// //                                     // sfontWeightDelta: 500,
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                           Row(
// //                             children: [
// //                               Icon(FontAwesomeIcons.sortNumericDown, size: 12),
// //                               const SizedBox(width: 6),
// //                               Text(
// //                                 "الترتيب: ${model.modelOrdering ?? '-'}",
// //                                 style: context.subLabelSmall,
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           );
// //         },
// //       ),

// //       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
// //         context,
// //       ),
// //       floatingActionButton: CustomFloatingActionButton(
// //         onPressed: () {
// //           Get.bottomSheet(AddModelWidget(), isScrollControlled: true);
// //         },
// //         icon: AppIcons.add,
// //       ),
// //     );
// //   }
// // }
