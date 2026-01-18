import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';
import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
import 'package:tailoring/src/features/orders/presentation/widgets/customer_measurement_widget.dart';
import 'package:tailoring/src/features/orders/presentation/widgets/build_additional_options_widget.dart';
import 'package:tailoring/src/features/orders/presentation/widgets/build_fabric_selection_widget.dart';
import 'package:tailoring/src/features/orders/presentation/widgets/order_stepper_widget.dart';
import 'package:tailoring/src/features/orders/presentation/widgets/build_models_selection_widget.dart';
import 'package:tailoring/src/features/orders/presentation/widgets/build_order_confirmation_widget.dart';
import 'package:tailoring/src/features/orders/presentation/widgets/build_order_info_widget.dart';
import 'package:tailoring/src/features/orders/presentation/widgets/category_selection_appBar_widget.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

class OrderCreationPage extends StatefulWidget {
  const OrderCreationPage({super.key});

  @override
  State<OrderCreationPage> createState() => _OrderCreationPageState();
}

class _OrderCreationPageState extends State<OrderCreationPage> {
  final modelsCtrl = Get.find<ModelsController>();
  final categoriesCtrl = Get.find<ModelCategoriesController>();
  final itemsCtrl = Get.find<ItemController>();
  late final OrderController selectionCtrl;

  @override
  void initState() {
    super.initState();
    selectionCtrl = Get.put(OrderController());
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });

    return Scaffold(
      extendBody: true,
      appBar: OrderCreationAppBar(
        titleWidget: GetBuilder<OrderController>(
          builder:
              (ctrl) => CustomTextWidget(
                text: ctrl.getStepTitle(ctrl.currentStep),
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
        ),
        // onRefresh: () async {
        //   await _reloadData();
        // },
      ),
      body: GetBuilder<OrderController>(
        builder: (orderCtrl) {
          final itemCtrl = Get.find<ItemController>();

          if (orderCtrl.isLoading.value || categoriesCtrl.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // فقط التحقق من وجود أقمشة في النظام
          if (orderCtrl.currentStep == SelectionStep.fabricSelection &&
              itemCtrl.fabrics.isEmpty) {
            return _buildNoFabricsView(orderCtrl);
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 16),
                const OrderStepperWidget(),
                const SizedBox(height: 16),
                Expanded(child: _buildStepContent(orderCtrl, context)),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildActionButton(context),
    );
  }

  //     body: GetBuilder<OrderController>(
  //       builder: (ctrl) {
  //         if (ctrl.isLoading.value || categoriesCtrl.isLoading) {
  //           return const Center(child: CircularProgressIndicator());
  //         }

  //         // التحقق من وجود أقمشة
  //         if (ctrl.selectedFabricId == 0 &&
  //             ctrl.currentStep == SelectionStep.fabricSelection) {
  //           return _buildNoFabricsView(ctrl);
  //         }

  //         return Padding(
  //           padding: const EdgeInsets.symmetric(horizontal: 16),
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.center,
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               const SizedBox(height: 16),
  //               const OrderStepperWidget(),
  //               const SizedBox(height: 16),
  //               Expanded(child: _buildStepContent(ctrl, context)),
  //             ],
  //           ),
  //         );
  //       },
  //     ),
  //     bottomNavigationBar: _buildActionButton(context),
  //   );
  // }

  Widget _buildNoFabricsView(OrderController ctrl) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2_outlined, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 20),
            const Text(
              'لا توجد أقمشة متاحة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'يجب إضافة أقمشة أولاً قبل إنشاء طلب',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                _reloadData();
              },
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة تحميل'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2F4F4F),
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Get.back();
                // يمكنك إضافة تنقل إلى شاشة إدارة الأصناف
                Get.snackbar(
                  'تنبيه',
                  'يجب إضافة أقمشة من شاشة إدارة الأصناف',
                  backgroundColor: Colors.orange,
                  colorText: Colors.white,
                );
              },
              child: const Text('إضافة أقمشة جديدة'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent(OrderController ctrl, BuildContext context) {
    switch (ctrl.currentStep) {
      case SelectionStep.fabricSelection:
        return FabricSelectionWidget();
      case SelectionStep.modelSelection:
        return ModelSelectionWidget();
      case SelectionStep.customerMeasurements:
        return const MeasurementWidget();
      case SelectionStep.additionalOptions:
        return AdditionalOptionsWidget();
      case SelectionStep.orderInfo:
        return const OrderInfoWidget();
      case SelectionStep.orderConfirmation:
        return const OrderConfirmationWidget();
    }
  }

  Widget _buildActionButton(BuildContext context) {
    return GetBuilder<OrderController>(
      builder: (ctrl) {
        // الحصول على ItemController للتحقق من وجود أقمشة
        final itemCtrl = Get.find<ItemController>();

        // إخفاء الأزرار إذا لم تكن هناك أقمشة في النظام
        // (وليس إذا لم يتم اختيار قماش)
        if (ctrl.currentStep == SelectionStep.fabricSelection &&
            itemCtrl.fabrics.isEmpty) {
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
  // Widget _buildActionButton(BuildContext context) {
  //   return GetBuilder<OrderController>(
  //     builder: (ctrl) {
  //       // // إخفاء الأزرار إذا لم تكن هناك أقمشة
  //       // if (ctrl.selectedFabricId == 0 &&
  //       //     ctrl.currentStep == SelectionStep.fabricSelection) {
  //       //   return const SizedBox.shrink();
  //       // }

  //       // // إخفاء زر التالي إذا لم يتم اختيار قماش
  //       // if (ctrl.selectedFabricId == 0 &&
  //       //     ctrl.currentStep == SelectionStep.fabricSelection) {
  //       //   return const SizedBox.shrink();
  //       // }

  //       // الحالات الخاصة:
  //       // 1. إذا كانت الخطوة هي اختيار القماش ولم تكن هناك أقمشة
  //       if (ctrl.currentStep == SelectionStep.fabricSelection) {
  //         return const SizedBox.shrink();
  //       }

  //       return Padding(
  //         padding: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Row(
  //               children: [
  //                 Expanded(
  //                   child:
  //                       ctrl.currentStep.index > 0
  //                           ? Row(
  //                             mainAxisAlignment: MainAxisAlignment.start,
  //                             children: [
  //                               CustomIconButtonWidget(
  //                                 onPressed: () {
  //                                   ctrl.goToPreviousStep();
  //                                 },
  //                                 icon: Icons.arrow_back,
  //                               ),
  //                             ],
  //                           )
  //                           : const SizedBox.shrink(),
  //                 ),
  //                 Expanded(
  //                   child: ElevatedButton.icon(
  //                     onPressed: () {
  //                       if (!ctrl.isCurrentStepCompleted) {
  //                         Get.snackbar(
  //                           'تحذير',
  //                           'يرجى إكمال جميع الحقول المطلوبة',
  //                           backgroundColor: Colors.orange,
  //                           colorText: Colors.white,
  //                         );
  //                         return;
  //                       }

  //                       if (ctrl.currentStep ==
  //                           SelectionStep.orderConfirmation) {
  //                         _submitOrder(ctrl);
  //                       } else {
  //                         ctrl.goToNextStep();
  //                       }
  //                     },
  //                     icon: Icon(
  //                       ctrl.currentStep == SelectionStep.orderConfirmation
  //                           ? Icons.check
  //                           : Icons.arrow_forward,
  //                       color: context.onPrimary,
  //                     ),
  //                     label: Text(
  //                       ctrl.currentStep == SelectionStep.orderConfirmation
  //                           ? 'تأكيد الطلب'
  //                           : 'التالي',
  //                     ),
  //                     style: ElevatedButton.styleFrom(
  //                       backgroundColor:
  //                           ctrl.isCurrentStepCompleted
  //                               ? const Color(0xFF2F4F4F)
  //                               : Colors.grey,
  //                       foregroundColor: Colors.white,
  //                       padding: const EdgeInsets.symmetric(
  //                         horizontal: 24,
  //                         vertical: 14,
  //                       ),
  //                       shape: RoundedRectangleBorder(
  //                         borderRadius: BorderRadius.circular(30),
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  Future<void> _loadInitialData() async {
    try {
      // عرض مؤشر التحميل
      selectionCtrl.isLoading.value = true;
      selectionCtrl.update();

      // تحميل البيانات الأساسية
      await Future.wait([
        if (categoriesCtrl.modelCategories.isEmpty)
          categoriesCtrl.fetchModelCategories(),
        if (modelsCtrl.models.isEmpty) modelsCtrl.fetchModels(),
        if (itemsCtrl.items.isEmpty) itemsCtrl.fetchItems(),
      ]);

      // تهيئة OrderController بالبيانات الحقيقية
      await selectionCtrl.initialize(categoriesCtrl.modelCategories);
    } catch (e) {
      print('خطأ في تحميل البيانات: $e');
      Get.snackbar(
        'خطأ',
        'فشل في تحميل البيانات: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      selectionCtrl.isLoading.value = false;
      selectionCtrl.update();
    }
  }

  Future<void> _reloadData() async {
    try {
      // إعادة تحميل جميع البيانات
      await Future.wait([
        categoriesCtrl.fetchModelCategories(),
        modelsCtrl.fetchModels(),
        itemsCtrl.fetchItems(),
      ]);

      // إعادة تهيئة OrderController
      await selectionCtrl.initialize(categoriesCtrl.modelCategories);

      Get.snackbar(
        'نجاح',
        'تم تحديث البيانات بنجاح',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print('خطأ في إعادة تحميل البيانات: $e');
    }
  }

  Future<void> _submitOrder(OrderController ctrl) async {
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
      // await ctrl.submitOrder();
      Get.back();
    }
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// import 'package:tailoring/src/core/widgets/custom_text.dart';
// import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
// import 'package:tailoring/src/features/orders/presentation/widgets/customer_measurement_widget.dart';
// import 'package:tailoring/src/features/orders/presentation/widgets/build_additional_options_widget.dart';
// import 'package:tailoring/src/features/orders/presentation/widgets/build_fabric_selection_widget.dart';
// import 'package:tailoring/src/features/orders/presentation/widgets/order_stepper_widget.dart';
// import 'package:tailoring/src/features/orders/presentation/widgets/build_models_selection_widget.dart';
// import 'package:tailoring/src/features/orders/presentation/widgets/build_order_confirmation_widget.dart';
// import 'package:tailoring/src/features/orders/presentation/widgets/build_order_info_widget.dart';
// import 'package:tailoring/src/features/orders/presentation/widgets/category_selection_appBar_widget.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

// class OrderCreationPage extends StatelessWidget {
//   OrderCreationPage({super.key});

//   final modelsCtrl = Get.find<ModelsController>();
//   final categoriesCtrl = Get.find<ModelCategoriesController>();
//   final selectionCtrl = Get.put(OrderController());
//   final itemsCtrl = Get.find<ItemController>();

//   @override
//   Widget build(BuildContext context) {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadInitialData();
//     });

//     return Scaffold(
//       extendBody: true,
//       appBar: OrderCreationAppBar(
//         titleWidget: GetBuilder<OrderController>(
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
//       body: GetBuilder<OrderController>(
//         builder: (ctrl) {
//           if (ctrl.isLoading || categoriesCtrl.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Column(
//               children: [
//                 const SizedBox(height: 16),
//                 const OrderStepperWidget(),
//                 const SizedBox(height: 16),
//                 Expanded(child: _buildStepContent(ctrl, context)),
//               ],
//             ),
//           );
//         },
//       ),
//       bottomNavigationBar: _buildActionButton(context),
//     );
//   }

//   Widget _buildStepContent(OrderController ctrl, BuildContext context) {
//     switch (ctrl.currentStep) {
//       case SelectionStep.fabricSelection:
//         return FabricSelectionWidget();
//       case SelectionStep.modelSelection:
//         return ModelSelectionWidget();
//       case SelectionStep.customerMeasurements:
//         return const MeasurementWidget();
//       case SelectionStep.additionalOptions:
//         return const AdditionalOptionsWidget();
//       case SelectionStep.orderInfo:
//         return const OrderInfoWidget();
//       case SelectionStep.orderConfirmation:
//         return const OrderConfirmationWidget();
//     }
//   }

//   Widget _buildActionButton(BuildContext context) {
//     return GetBuilder<OrderController>(
//       builder: (ctrl) {
//         if (ctrl.selectedFabric.isEmpty) {
//           return const SizedBox.shrink();
//         }

//         return Padding(
//           padding: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Row(
//                 children: [
//                   Expanded(
//                     child:
//                         ctrl.currentStep.index > 0
//                             ? Row(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 CustomIconButtonWidget(
//                                   onPressed: () {
//                                     ctrl.goToPreviousStep();
//                                   },
//                                   icon: Icons.arrow_back,
//                                 ),
//                               ],
//                             )
//                             : const SizedBox.shrink(),
//                   ),
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: () {
//                         if (!ctrl.isCurrentStepCompleted) {
//                           Get.snackbar(
//                             'تحذير',
//                             'يرجى إكمال جميع الحقول المطلوبة',
//                             backgroundColor: Colors.orange,
//                             colorText: Colors.white,
//                           );
//                           return;
//                         }

//                         if (ctrl.currentStep ==
//                             SelectionStep.orderConfirmation) {
//                           _submitOrder(ctrl);
//                         } else {
//                           ctrl.goToNextStep();
//                         }
//                       },
//                       icon: Icon(
//                         ctrl.currentStep == SelectionStep.orderConfirmation
//                             ? Icons.check
//                             : Icons.arrow_forward,
//                         color: context.onPrimary,
//                       ),
//                       label: Text(
//                         ctrl.currentStep == SelectionStep.orderConfirmation
//                             ? 'تأكيد الطلب'
//                             : 'التالي',
//                       ),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor:
//                             ctrl.isCurrentStepCompleted
//                                 ? const Color(0xFF2F4F4F)
//                                 : Colors.grey,
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 24,
//                           vertical: 14,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Future<void> _loadInitialData() async {
//     try {
//       if (categoriesCtrl.modelCategories.isEmpty) {
//         await categoriesCtrl.fetchModelCategories();
//       }
//       if (modelsCtrl.models.isEmpty) {
//         await modelsCtrl.fetchModels();
//       }
//       if (selectionCtrl.allCategories.isEmpty) {
//         await selectionCtrl.initialize(categoriesCtrl.modelCategories);
//       }
//     } catch (e) {
//       print('خطأ في تحميل البيانات: $e');
//     }
//   }

//   Future<void> _submitOrder(OrderController ctrl) async {
//     final confirmed = await Get.dialog<bool>(
//       AlertDialog(
//         title: const Text('تأكيد الطلب'),
//         content: const Text('هل أنت متأكد من تأكيد هذا الطلب؟'),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(result: false),
//             child: const Text('إلغاء'),
//           ),
//           ElevatedButton(
//             onPressed: () => Get.back(result: true),
//             child: const Text('تأكيد'),
//           ),
//         ],
//       ),
//     );

//     if (confirmed == true) {
//       await ctrl.submitOrder();
//       Get.back();
//     }
//   }
// }





// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// // import 'package:tailoring/src/core/widgets/custom_text.dart';
// // import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/customer_measurement_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_additional_options_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_fabric_selection_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_main_stepper_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_models_selection_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_order_confirmation_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_order_info_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/category_selection_appBar_widget.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

// // class OrderCreationPage extends StatelessWidget {
// //   const OrderCreationPage({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     final OrderController controller = Get.put(OrderController());

// //     return Scaffold(
// //       appBar: OrderCreationAppBar(
// //         titleWidget: Obx(
// //           () => Text(
// //             controller.getStepTitle(controller.currentStep),
// //             style: const TextStyle(
// //               color: Colors.black,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //         ),
// //       ),
// //       body: Obx(() {
// //         if (controller.isLoading) {
// //           return const Center(child: CircularProgressIndicator());
// //         }

// //         return Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 16),
// //           child: Column(
// //             children: [
// //               const SizedBox(height: 16),
// //               const OrderStepperWidget(),
// //               const SizedBox(height: 16),
// //               Expanded(child: _buildStepContent(controller)),
// //             ],
// //           ),
// //         );
// //       }),
// //       bottomNavigationBar: _buildActionButtons(controller),
// //     );
// //   }

// //   Widget _buildStepContent(OrderController controller) {
// //     switch (controller.currentStep) {
// //       case SelectionStep.fabricSelection:
// //         return FabricSelectionWidget();
// //       case SelectionStep.modelSelection:
// //         return ModelSelectionWidget();
// //       case SelectionStep.customerMeasurements:
// //         return const MeasurementWidget();
// //       case SelectionStep.additionalOptions:
// //         return const AdditionalOptionsWidget();
// //       case SelectionStep.orderInfo:
// //         return const OrderInfoWidget();
// //       case SelectionStep.orderConfirmation:
// //         return const OrderConfirmationWidget();
// //     }
// //   }

// //   Widget _buildActionButtons(OrderController controller) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Row(
// //         children: [
// //           if (controller.currentStepIndex > 0)
// //             Expanded(
// //               child: ElevatedButton(
// //                 onPressed: controller.goToPreviousStep,
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.grey.shade300,
// //                   foregroundColor: Colors.black,
// //                 ),
// //                 child: const Text('السابق'),
// //               ),
// //             ),
// //           if (controller.currentStepIndex > 0) const SizedBox(width: 8),
// //           Expanded(
// //             child: ElevatedButton(
// //               onPressed: () {
// //                 if (!controller.isCurrentStepCompleted) {
// //                   Get.snackbar('تحذير', 'يرجى إكمال الخطوة الحالية');
// //                   return;
// //                 }

// //                 if (controller.currentStep == SelectionStep.orderConfirmation) {
// //                   _submitOrder(controller);
// //                 } else {
// //                   controller.goToNextStep();
// //                 }
// //               },
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor:
// //                     controller.isCurrentStepCompleted
// //                         ? const Color(0xFF2F4F4F)
// //                         : Colors.grey,
// //               ),
// //               child: Text(
// //                 controller.currentStep == SelectionStep.orderConfirmation
// //                     ? 'تأكيد الطلب'
// //                     : 'التالي',
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Future<void> _submitOrder(OrderController controller) async {
// //     final confirmed = await Get.dialog<bool>(
// //       AlertDialog(
// //         title: const Text('تأكيد الطلب'),
// //         content: const Text('هل أنت متأكد من تأكيد هذا الطلب؟'),
// //         actions: [
// //           TextButton(
// //             onPressed: () => Get.back(result: false),
// //             child: const Text('إلغاء'),
// //           ),
// //           ElevatedButton(
// //             onPressed: () => Get.back(result: true),
// //             child: const Text('تأكيد'),
// //           ),
// //         ],
// //       ),
// //     );

// //     if (confirmed == true) {
// //       // final success = await controller.createOrder();
// //       // if (success) {
// //       //   Get.back();
// //       // }
// //     }
// //   }
// // }


// // // ⚠️ نفس imports — بدون تغيير
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// // import 'package:tailoring/src/core/widgets/custom_text.dart';
// // import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/customer_measurement_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_additional_options_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_fabric_selection_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_main_stepper_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_models_selection_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_order_confirmation_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/build_order_info_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/widgets/category_selection_appBar_widget.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/models/models_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/models_categories/models_categories_controller.dart';

// // class CategorySelectionPage extends StatelessWidget {
// //   CategorySelectionPage({super.key});

// //   final modelsCtrl = Get.find<ModelsController>();
// //   final categoriesCtrl = Get.find<ModelCategoriesController>();
// //   final selectionCtrl = Get.put(CategorySelectionController());

// //   final itemsCtrl = Get.find<ItemController>();

// //   @override
// //   Widget build(BuildContext context) {
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       _loadInitialData();
// //     });

// //     return Scaffold(
// //       extendBody: true,

// //       // ================= APP BAR =================
// //       appBar: categorySelectionAppBar(
// //         titleWidget: GetBuilder<CategorySelectionController>(
// //           builder:
// //               (ctrl) => CustomTextWidget(
// //                 text: ctrl.getStepTitle(ctrl.currentStep),
// //                 style: const TextStyle(
// //                   color: Colors.black,
// //                   fontWeight: FontWeight.w600,
// //                 ),
// //               ),
// //         ),
// //       ),

// //       body: GetBuilder<CategorySelectionController>(
// //         builder: (ctrl) {
// //           if (ctrl.isLoading || categoriesCtrl.isLoading) {
// //             return const Center(child: CircularProgressIndicator());
// //           }

// //           return Padding(
// //             padding: const EdgeInsets.symmetric(horizontal: 16),
// //             child: Column(
// //               children: [
// //                 SizedBox(height: 16),
// //                 BuildMainStepperWidget(),
// //                 SizedBox(height: 16),
// //                 Expanded(child: _buildStepContent(ctrl, context)),
// //               ],
// //             ),
// //           );
// //         },
// //       ),
// //       bottomNavigationBar: _buildActionButton(context),
// //     );
// //   }

// //   // ================= CONTENT SWITCH =================
// //   Widget _buildStepContent(
// //     CategorySelectionController ctrl,
// //     BuildContext context,
// //   ) {
// //     switch (ctrl.currentStep) {
// //       case SelectionStep.fabricSelection:
// //         return BuildFabricSelectionWidget(); // 🔥 معدل
// //       case SelectionStep.modelSelection:
// //         return BuildModelsSelectionWidget();
// //       case SelectionStep.customerMeasurements:
// //         return CustomerMeasurementWidget();
// //       case SelectionStep.additionalOptions:
// //         return BuildAdditionalOptionsWidget();
// //       case SelectionStep.orderInfo:
// //         return BuildOrderInfoWidget();
// //       case SelectionStep.orderConfirmation:
// //         return BuildOrderConfirmationWidget();
// //     }
// //   }

// //   // ================= BUTTON =================
// //   Widget _buildActionButton(BuildContext context) {
// //     return GetBuilder<CategorySelectionController>(
// //       builder: (ctrl) {
// //         return ctrl.selectedFabric.isNotEmpty
// //             ? Padding(
// //               padding: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child:
// //                             ctrl.currentStep.index > 0
// //                                 ? Row(
// //                                   mainAxisAlignment: MainAxisAlignment.start,
// //                                   children: [
// //                                     CustomIconButtonWidget(
// //                                       onPressed: () {
// //                                         ctrl.goToPreviousStep();
// //                                       },
// //                                     ),
// //                                   ],
// //                                 )
// //                                 : SizedBox.shrink(),
// //                       ),

// //                       Expanded(
// //                         child: ElevatedButton.icon(
// //                           onPressed: () {
// //                             if (ctrl.currentStep ==
// //                                 SelectionStep.orderConfirmation) {
// //                               _submitOrder(ctrl);
// //                             } else {
// //                               ctrl.goToNextStep();
// //                             }
// //                           },
// //                           icon: Icon(
// //                             Icons.arrow_back,
// //                             color: context.onPrimary,
// //                           ),
// //                           label: Text(
// //                             ctrl.currentStep == SelectionStep.orderConfirmation
// //                                 ? 'تأكيد الطلب'
// //                                 : 'المتابعة',
// //                           ),
// //                           style: ElevatedButton.styleFrom(
// //                             // backgroundColor: const Color(0xFF2F4F4F),
// //                             // padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(30),
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             )
// //             : SizedBox.shrink();
// //       },
// //     );
// //   }

// //   // ================= DATA =================
// //   Future<void> _loadInitialData() async {
// //     if (categoriesCtrl.modelCategories.isEmpty) {
// //       await categoriesCtrl.fetchModelCategories();
// //     }
// //     if (modelsCtrl.models.isEmpty) {
// //       await modelsCtrl.fetchModels();
// //     }
// //     if (selectionCtrl.allCategories.isEmpty) {
// //       await selectionCtrl.initialize(categoriesCtrl.modelCategories);
// //     }
// //   }

// //   Future<void> _submitOrder(CategorySelectionController ctrl) async {
// //     await ctrl.submitOrder();
// //   }
// // }
