import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';
import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';
import 'package:tailoring/src/features/sale/presentation/widgets/customer_measurement_widget.dart';
import 'package:tailoring/src/features/sale/presentation/widgets/build_additional_options_widget.dart';
import 'package:tailoring/src/features/sale/presentation/widgets/build_fabric_selection_widget.dart';
import 'package:tailoring/src/features/sale/presentation/widgets/build_main_stepper_widget.dart';
import 'package:tailoring/src/features/sale/presentation/widgets/build_models_selection_widget.dart';
import 'package:tailoring/src/features/sale/presentation/widgets/build_order_confirmation_widget.dart';
import 'package:tailoring/src/features/sale/presentation/widgets/build_order_info_widget.dart';
import 'package:tailoring/src/features/sale/presentation/widgets/category_selection_appBar_widget.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

class CategorySelectionPage extends StatelessWidget {
  CategorySelectionPage({super.key});

  final modelsCtrl = Get.find<ModelsController>();
  final categoriesCtrl = Get.find<ModelCategoriesController>();
  final selectionCtrl = Get.put(CategorySelectionController());
  final itemsCtrl = Get.find<ItemController>();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });

    return Scaffold(
      extendBody: true,
      appBar: categorySelectionAppBar(
        titleWidget: GetBuilder<CategorySelectionController>(
          builder:
              (ctrl) => CustomTextWidget(
                text: ctrl.getStepTitle(ctrl.currentStep),
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
        ),
      ),
      body: GetBuilder<CategorySelectionController>(
        builder: (ctrl) {
          if (ctrl.isLoading || categoriesCtrl.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 16),
                const BuildMainStepperWidget(),
                const SizedBox(height: 16),
                Expanded(child: _buildStepContent(ctrl, context)),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildActionButton(context),
    );
  }

  Widget _buildStepContent(
    CategorySelectionController ctrl,
    BuildContext context,
  ) {
    switch (ctrl.currentStep) {
      case SelectionStep.fabricSelection:
        return BuildFabricSelectionWidget();
      case SelectionStep.modelSelection:
        return BuildModelsSelectionWidget();
      case SelectionStep.customerMeasurements:
        return const CustomerMeasurementWidget();
      case SelectionStep.additionalOptions:
        return const BuildAdditionalOptionsWidget();
      case SelectionStep.orderInfo:
        return const BuildOrderInfoWidget();
      case SelectionStep.orderConfirmation:
        return const BuildOrderConfirmationWidget();
    }
  }

  Widget _buildActionButton(BuildContext context) {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        if (ctrl.selectedFabric.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child:
                        ctrl.currentStep.index > 0
                            ? Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                CustomIconButtonWidget(
                                  onPressed: () {
                                    ctrl.goToPreviousStep();
                                  },
                                  icon: Icons.arrow_back,
                                ),
                              ],
                            )
                            : const SizedBox.shrink(),
                  ),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (!ctrl.isCurrentStepCompleted) {
                          Get.snackbar(
                            'تحذير',
                            'يرجى إكمال جميع الحقول المطلوبة',
                            backgroundColor: Colors.orange,
                            colorText: Colors.white,
                          );
                          return;
                        }

                        if (ctrl.currentStep ==
                            SelectionStep.orderConfirmation) {
                          _submitOrder(ctrl);
                        } else {
                          ctrl.goToNextStep();
                        }
                      },
                      icon: Icon(
                        ctrl.currentStep == SelectionStep.orderConfirmation
                            ? Icons.check
                            : Icons.arrow_forward,
                        color: context.onPrimary,
                      ),
                      label: Text(
                        ctrl.currentStep == SelectionStep.orderConfirmation
                            ? 'تأكيد الطلب'
                            : 'التالي',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            ctrl.isCurrentStepCompleted
                                ? const Color(0xFF2F4F4F)
                                : Colors.grey,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _loadInitialData() async {
    try {
      if (categoriesCtrl.modelCategories.isEmpty) {
        await categoriesCtrl.fetchModelCategories();
      }
      if (modelsCtrl.models.isEmpty) {
        await modelsCtrl.fetchModels();
      }
      if (selectionCtrl.allCategories.isEmpty) {
        await selectionCtrl.initialize(categoriesCtrl.modelCategories);
      }
    } catch (e) {
      print('خطأ في تحميل البيانات: $e');
    }
  }

  Future<void> _submitOrder(CategorySelectionController ctrl) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('تأكيد الطلب'),
        content: const Text('هل أنت متأكد من تأكيد هذا الطلب؟'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ctrl.submitOrder();
      Get.back();
    }
  }
}

// // ⚠️ نفس imports — بدون تغيير
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// import 'package:tailoring/src/core/widgets/custom_text.dart';
// import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';
// import 'package:tailoring/src/features/sale/presentation/widgets/customer_measurement_widget.dart';
// import 'package:tailoring/src/features/sale/presentation/widgets/build_additional_options_widget.dart';
// import 'package:tailoring/src/features/sale/presentation/widgets/build_fabric_selection_widget.dart';
// import 'package:tailoring/src/features/sale/presentation/widgets/build_main_stepper_widget.dart';
// import 'package:tailoring/src/features/sale/presentation/widgets/build_models_selection_widget.dart';
// import 'package:tailoring/src/features/sale/presentation/widgets/build_order_confirmation_widget.dart';
// import 'package:tailoring/src/features/sale/presentation/widgets/build_order_info_widget.dart';
// import 'package:tailoring/src/features/sale/presentation/widgets/category_selection_appBar_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

// class CategorySelectionPage extends StatelessWidget {
//   CategorySelectionPage({super.key});

//   final modelsCtrl = Get.find<ModelsController>();
//   final categoriesCtrl = Get.find<ModelCategoriesController>();
//   final selectionCtrl = Get.put(CategorySelectionController());

//   final itemsCtrl = Get.find<ItemController>();

//   @override
//   Widget build(BuildContext context) {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadInitialData();
//     });

//     return Scaffold(
//       extendBody: true,

//       // ================= APP BAR =================
//       appBar: categorySelectionAppBar(
//         titleWidget: GetBuilder<CategorySelectionController>(
//           builder:
//               (ctrl) => CustomTextWidget(
//                 text: ctrl.getStepTitle(ctrl.currentStep),
//                 style: const TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//         ),
//       ),

//       body: GetBuilder<CategorySelectionController>(
//         builder: (ctrl) {
//           if (ctrl.isLoading || categoriesCtrl.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Column(
//               children: [
//                 SizedBox(height: 16),
//                 BuildMainStepperWidget(),
//                 SizedBox(height: 16),
//                 Expanded(child: _buildStepContent(ctrl, context)),
//               ],
//             ),
//           );
//         },
//       ),
//       bottomNavigationBar: _buildActionButton(context),
//     );
//   }

//   // ================= CONTENT SWITCH =================
//   Widget _buildStepContent(
//     CategorySelectionController ctrl,
//     BuildContext context,
//   ) {
//     switch (ctrl.currentStep) {
//       case SelectionStep.fabricSelection:
//         return BuildFabricSelectionWidget(); // 🔥 معدل
//       case SelectionStep.modelSelection:
//         return BuildModelsSelectionWidget();
//       case SelectionStep.customerMeasurements:
//         return CustomerMeasurementWidget();
//       case SelectionStep.additionalOptions:
//         return BuildAdditionalOptionsWidget();
//       case SelectionStep.orderInfo:
//         return BuildOrderInfoWidget();
//       case SelectionStep.orderConfirmation:
//         return BuildOrderConfirmationWidget();
//     }
//   }

//   // ================= BUTTON =================
//   Widget _buildActionButton(BuildContext context) {
//     return GetBuilder<CategorySelectionController>(
//       builder: (ctrl) {
//         return ctrl.selectedFabric.isNotEmpty
//             ? Padding(
//               padding: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child:
//                             ctrl.currentStep.index > 0
//                                 ? Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     CustomIconButtonWidget(
//                                       onPressed: () {
//                                         ctrl.goToPreviousStep();
//                                       },
//                                     ),
//                                   ],
//                                 )
//                                 : SizedBox.shrink(),
//                       ),

//                       Expanded(
//                         child: ElevatedButton.icon(
//                           onPressed: () {
//                             if (ctrl.currentStep ==
//                                 SelectionStep.orderConfirmation) {
//                               _submitOrder(ctrl);
//                             } else {
//                               ctrl.goToNextStep();
//                             }
//                           },
//                           icon: Icon(
//                             Icons.arrow_back,
//                             color: context.onPrimary,
//                           ),
//                           label: Text(
//                             ctrl.currentStep == SelectionStep.orderConfirmation
//                                 ? 'تأكيد الطلب'
//                                 : 'المتابعة',
//                           ),
//                           style: ElevatedButton.styleFrom(
//                             // backgroundColor: const Color(0xFF2F4F4F),
//                             // padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(30),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             )
//             : SizedBox.shrink();
//       },
//     );
//   }

//   // ================= DATA =================
//   Future<void> _loadInitialData() async {
//     if (categoriesCtrl.modelCategories.isEmpty) {
//       await categoriesCtrl.fetchModelCategories();
//     }
//     if (modelsCtrl.models.isEmpty) {
//       await modelsCtrl.fetchModels();
//     }
//     if (selectionCtrl.allCategories.isEmpty) {
//       await selectionCtrl.initialize(categoriesCtrl.modelCategories);
//     }
//   }

//   Future<void> _submitOrder(CategorySelectionController ctrl) async {
//     await ctrl.submitOrder();
//   }
// }
