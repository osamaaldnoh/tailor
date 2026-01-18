import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/divider_widget.dart';
import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_unit/item_unit_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

class FabricSelectionWidget extends StatelessWidget {
  FabricSelectionWidget({super.key});

  final OrderController _selectionCtrl = Get.find<OrderController>();
  final ItemUnitController _itemUnitController = Get.find<ItemUnitController>();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ItemController>(
      builder: (ctrl) {
        if ((ctrl.items.isEmpty && ctrl.isLoading) &&
            (_itemUnitController.itemUnits.isEmpty &&
                _itemUnitController.isLoading)) {
          return const Center(child: CircularProgressIndicator());
        }

        if (ctrl.fabrics.isEmpty && _itemUnitController.itemUnits.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.inventory_outlined,
                  size: 60,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                const Text(
                  'لا توجد أقمشة متاحة',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'يرجى إضافة أقمشة أولاً',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              children: [
                // العنوان
                Row(
                  children: [
                    const Text(
                      "الاقمشة",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(child: DividerWidget()),
                    const SizedBox(width: 8),
                    CustomIconWidget(
                      icon: FontAwesomeIcons.layerGroup,
                      color: context.outlineColor,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // شبكة الأقمشة
                GridView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: ctrl.fabrics.length,
                  itemBuilder: (_, index) {
                    final fabric = ctrl.fabrics[index];
                    final isSelected =
                        _selectionCtrl.selectedFabricId == fabric.id;
                    final fabricPrice = _itemUnitController.getRetailPrice(
                      ctrl.fabrics[index].id ?? 0,
                    );

                    // ستستخدم الوحدة الأولى تلقائياً
                    // final fabricUnit = ctrl.getFabricUnit(
                    //   fabric,
                    // ); // ستستخدم الوحدة الأولى تلقائياً
                    // final fabricColor = ctrl.getFabricColor(fabric.name);

                    return InkWell(
                      onTap: () {
                        // ✅ التعديل الوحيد المطلوب هنا
                        if (fabric.id != null) {
                          _selectionCtrl.selectFabric(
                            fabric,
                          ); // استخدام الدالة المعدلة
                        } else {
                          Get.snackbar(
                            'تحذير',
                            'لا يمكن اختيار هذا القماش',
                            backgroundColor: Colors.orange,
                            colorText: Colors.white,
                          );
                        }
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Column(
                        children: [
                          // بطاقة القماش
                          Container(
                            height: 120,
                            decoration: BoxDecoration(
                              color: context.primaryColor.withOpacity(.5),
                              borderRadius: BorderRadius.circular(16),
                              // border:
                              //     isSelected
                              //         ? Border.all(
                              //           color: Colors.green,
                              //           width: 3,
                              //         )
                              //         : null,
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.black.withOpacity(0.1),
                              //     blurRadius: 6,
                              //     offset: const Offset(0, 3),
                              //   ),
                              // ],
                            ),
                            child: Stack(
                              children: [
                                // صورة القماش (إذا وجدت)
                                if (fabric.itemImage != null &&
                                    fabric.itemImage!.isNotEmpty)
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Image.memory(
                                      fabric.itemImage!,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                // طبقة شفافة فوق الصورة
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(
                                      fabric.itemImage != null ? 0.3 : 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),

                                // محتويات البطاقة
                                const Positioned(
                                  top: 8,
                                  left: 8,
                                  child: CircleAvatar(
                                    radius: 14,
                                    backgroundColor: Colors.white24,
                                    child: Text(
                                      '?',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),

                                Positioned(
                                  // bottom: 8,
                                  // right: 8,
                                  child:
                                      isSelected
                                          ? Center(
                                            child: CircleAvatar(
                                              radius: 16,
                                              backgroundColor:
                                                  isSelected
                                                      ? Colors.green
                                                      : Colors.white24,
                                              child:
                                              // isSelected
                                              //     ?
                                              const Icon(
                                                Icons.check,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                              // : Text(
                                              //   fabricUnit,
                                              //   style: const TextStyle(
                                              //     color: Colors.white,
                                              //     fontSize: 10,
                                              //     fontWeight: FontWeight.bold,
                                              //   ),
                                              // ),
                                            ),
                                          )
                                          : SizedBox.shrink(),
                                ),

                                // مؤشر إذا كان هناك صورة
                                if (fabric.itemImage != null &&
                                    fabric.itemImage!.isNotEmpty)
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black54,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Icon(
                                        Icons.image,
                                        color: Colors.white,
                                        size: 12,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 8),

                          // معلومات القماش
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // اسم القماش
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        fabric.name,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      '$fabricPrice ر.س',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2F4F4F),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}






// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// import 'package:tailoring/src/core/widgets/divider_widget.dart';
// import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';

// class FabricSelectionWidget extends StatelessWidget {
//   FabricSelectionWidget({super.key});

//   final OrderController _selectionCtrl = Get.find<OrderController>();

//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<OrderController>(
//       builder: (ctrl) {
//         if (ctrl.fabrics.isEmpty && ctrl.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         if (ctrl.fabrics.isEmpty) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.inventory_outlined,
//                   size: 60,
//                   color: Colors.grey[400],
//                 ),
//                 const SizedBox(height: 16),
//                 const Text(
//                   'لا توجد أقمشة متاحة',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.grey,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text(
//                   'يرجى إضافة أقمشة أولاً',
//                   style: TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//               ],
//             ),
//           );
//         }

//         return SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 100),
//             child: Column(
//               children: [
//                 // العنوان
//                 Row(
//                   children: [
//                     const Text(
//                       "الاقمشة",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     const Expanded(child: DividerWidget()),
//                     const SizedBox(width: 8),
//                     CustomIconWidget(
//                       icon: FontAwesomeIcons.layerGroup,
//                       color: context.outlineColor,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 // شبكة الأقمشة
//                 GridView.builder(
//                   shrinkWrap: true,
//                   padding: EdgeInsets.zero,
//                   physics: const NeverScrollableScrollPhysics(),
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 12,
//                     mainAxisSpacing: 16,
//                     childAspectRatio: 1.2,
//                   ),
//                   itemCount: ctrl.fabrics.length,
//                   itemBuilder: (_, index) {
//                     final fabric = ctrl.fabrics[index];
//                     final isSelected = ctrl.selectedFabricId == fabric.id;
//                     final fabricPrice = ctrl.getFabricPrice(fabric);
//                     final fabricUnit = ctrl.getFabricUnit(fabric);
//                     final fabricColor = ctrl.getFabricColor(fabric.name);
//                     final fabricUnitEntity =
//                         fabric.id != null
//                             ? ctrl.getFabricUnitEntity(fabric.id!)
//                             : null;

//                     return InkWell(
//                       onTap: () {
//                         if (fabricUnitEntity != null) {
//                           ctrl.selectFabric(
//                             fabric,
//                             // fabricUnitEntity,
//                             // fabricPrice,
//                           );
//                         } else {
//                           Get.snackbar(
//                             'تحذير',
//                             'لا توجد وحدة قياس لهذا القماش',
//                             backgroundColor: Colors.orange,
//                             colorText: Colors.white,
//                           );
//                         }
//                       },
//                       borderRadius: BorderRadius.circular(16),
//                       child: Column(
//                         children: [
//                           // بطاقة القماش
//                           Container(
//                             height: 120,
//                             decoration: BoxDecoration(
//                               color: fabricColor,
//                               borderRadius: BorderRadius.circular(16),
//                               border:
//                                   isSelected
//                                       ? Border.all(
//                                         color: Colors.green,
//                                         width: 3,
//                                       )
//                                       : null,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.1),
//                                   blurRadius: 6,
//                                   offset: const Offset(0, 3),
//                                 ),
//                               ],
//                             ),
//                             child: Stack(
//                               children: [
//                                 // صورة القماش (إذا وجدت)
//                                 if (fabric.itemImage != null &&
//                                     fabric.itemImage!.isNotEmpty)
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(16),
//                                     child: Image.memory(
//                                       fabric.itemImage!,
//                                       width: double.infinity,
//                                       height: double.infinity,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),

//                                 // طبقة شفافة فوق الصورة
//                                 Container(
//                                   decoration: BoxDecoration(
//                                     color: Colors.black.withOpacity(
//                                       fabric.itemImage != null ? 0.3 : 0.1,
//                                     ),
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                 ),

//                                 // محتويات البطاقة
//                                 const Positioned(
//                                   top: 8,
//                                   left: 8,
//                                   child: CircleAvatar(
//                                     radius: 14,
//                                     backgroundColor: Colors.white24,
//                                     child: Text(
//                                       '?',
//                                       style: TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   ),
//                                 ),

//                                 Positioned(
//                                   bottom: 8,
//                                   right: 8,
//                                   child: CircleAvatar(
//                                     radius: 16,
//                                     backgroundColor:
//                                         isSelected
//                                             ? Colors.green
//                                             : Colors.white24,
//                                     child:
//                                         isSelected
//                                             ? const Icon(
//                                               Icons.check,
//                                               color: Colors.white,
//                                               size: 18,
//                                             )
//                                             : Text(
//                                               fabricUnit,
//                                               style: const TextStyle(
//                                                 color: Colors.white,
//                                                 fontSize: 10,
//                                                 fontWeight: FontWeight.bold,
//                                               ),
//                                             ),
//                                   ),
//                                 ),

//                                 // مؤشر إذا كان هناك صورة
//                                 if (fabric.itemImage != null &&
//                                     fabric.itemImage!.isNotEmpty)
//                                   Positioned(
//                                     top: 8,
//                                     right: 8,
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 6,
//                                         vertical: 2,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: Colors.black54,
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                       child: const Icon(
//                                         Icons.image,
//                                         color: Colors.white,
//                                         size: 12,
//                                       ),
//                                     ),
//                                   ),
//                               ],
//                             ),
//                           ),

//                           const SizedBox(height: 8),

//                           // معلومات القماش
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 // اسم القماش
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: Text(
//                                         fabric.name,
//                                         style: const TextStyle(
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                         maxLines: 1,
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                     Text(
//                                       '$fabricPrice ر.س',
//                                       style: const TextStyle(
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.bold,
//                                         color: Color(0xFF2F4F4F),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),

          
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// // import 'package:flutter/material.dart';
// // import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// // import 'package:tailoring/src/core/widgets/divider_widget.dart';
// // import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
// // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

// // class FabricSelectionWidget extends StatelessWidget {
// //   FabricSelectionWidget({super.key});
// //   final OrderController _selectionCtrl = Get.find<OrderController>();

// //   @override
// //   Widget build(BuildContext context) {
// //     return GetBuilder<OrderController>(
// //       builder: (ctrl) {
// //         return SingleChildScrollView(
// //           child: Padding(
// //             padding: const EdgeInsets.only(bottom: 100),
// //             child: Column(
// //               children: [
// //                 Row(
// //                   children: [
// //                     const Text(
// //                       "الاقمشة",
// //                       style: TextStyle(
// //                         fontSize: 16,
// //                         fontWeight: FontWeight.w600,
// //                       ),
// //                     ),
// //                     const SizedBox(width: 8),
// //                     const Expanded(child: DividerWidget()),
// //                     const SizedBox(width: 8),
// //                     CustomIconWidget(
// //                       icon: FontAwesomeIcons.layerGroup,
// //                       color: context.outlineColor,
// //                     ),
// //                   ],
// //                 ),
// //                 const SizedBox(height: 16),
// //                 GridView.builder(
// //                   shrinkWrap: true,
// //                   padding: EdgeInsets.zero,
// //                   physics: const NeverScrollableScrollPhysics(),
// //                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //                     crossAxisCount: 2,
// //                     crossAxisSpacing: 12,
// //                     mainAxisSpacing: 16,
// //                     childAspectRatio: 1.2,
// //                   ),
// //                   itemCount: _selectionCtrl.fabrics.length,
// //                   itemBuilder: (_, index) {
// //                     final fabric = _selectionCtrl.fabrics[index];
// //                     final isSelected = ctrl.selectedFabricId == fabric['id'];

// //                     return InkWell(
// //                       onTap:
// //                           () => ctrl.selectFabric(
// //                             fabric['name'] as String,
// //                             fabric['id'] as int,
// //                             fabric['price'] as double,
// //                           ),
// //                       child: Column(
// //                         children: [
// //                           Container(
// //                             height: 120,
// //                             decoration: BoxDecoration(
// //                               color: fabric['color'] as Color,
// //                               borderRadius: BorderRadius.circular(16),
// //                             ),
// //                             child: Stack(
// //                               children: [
// //                                 const Positioned(
// //                                   top: 8,
// //                                   left: 8,
// //                                   child: CircleAvatar(
// //                                     radius: 14,
// //                                     backgroundColor: Colors.white24,
// //                                     child: Text(
// //                                       '?',
// //                                       style: TextStyle(color: Colors.white),
// //                                     ),
// //                                   ),
// //                                 ),
// //                                 Positioned(
// //                                   bottom: 8,
// //                                   right: 8,
// //                                   child: CircleAvatar(
// //                                     radius: 16,
// //                                     backgroundColor:
// //                                         isSelected
// //                                             ? Colors.green
// //                                             : Colors.white24,
// //                                     child:
// //                                         isSelected
// //                                             ? const Icon(
// //                                               Icons.check,
// //                                               color: Colors.white,
// //                                               size: 18,
// //                                             )
// //                                             : Text(
// //                                               'x1.0',
// //                                               style: const TextStyle(
// //                                                 color: Colors.white,
// //                                                 fontSize: 10,
// //                                               ),
// //                                             ),
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                           const SizedBox(height: 8),
// //                           Row(
// //                             children: [
// //                               Expanded(
// //                                 child: Text(
// //                                   fabric['name'] as String,
// //                                   style: const TextStyle(fontSize: 14),
// //                                 ),
// //                               ),
// //                               Text(
// //                                 '${fabric['price']} ر.س',
// //                                 style: const TextStyle(
// //                                   fontWeight: FontWeight.bold,
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //                     );
// //                   },
// //                 ),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }
// // }

// // // import 'package:flutter/material.dart';
// // // import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// // // import 'package:get/get.dart';
// // // import 'package:tailoring/src/core/extensions/context_extensions.dart';
// // // import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// // // import 'package:tailoring/src/core/widgets/divider_widget.dart';
// // // import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
// // // import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

// // // class BuildFabricSelectionWidget extends StatelessWidget {
// // //   BuildFabricSelectionWidget({super.key});
// // //   final ItemController _itemsCtrl = Get.find<ItemController>();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return GetBuilder<CategorySelectionController>(
// // //       builder: (ctrl) {
// // //         return SingleChildScrollView(
// // //           child: Padding(
// // //             padding: const EdgeInsets.only(bottom: 100),
// // //             child: Column(
// // //               children: [
// // //                 Row(
// // //                   children: [
// // //                     Text(
// // //                       "الاقمشة",
// // //                       style: const TextStyle(
// // //                         fontSize: 16,
// // //                         fontWeight: FontWeight.w600,
// // //                       ),
// // //                     ),
// // //                     const SizedBox(width: 8),
// // //                     const Expanded(child: DividerWidget()),
// // //                     const SizedBox(width: 8),
// // //                     CustomIconWidget(
// // //                       icon: FontAwesomeIcons.layerGroup,
// // //                       color: context.outlineColor,
// // //                     ),
// // //                   ],
// // //                 ),
// // //                 const SizedBox(height: 16),
// // //                 GridView.builder(
// // //                   shrinkWrap: true,
// // //                   padding: EdgeInsets.zero,
// // //                   physics: const NeverScrollableScrollPhysics(),

// // //                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// // //                     crossAxisCount: 2,
// // //                     crossAxisSpacing: 12,
// // //                     mainAxisSpacing: 16,
// // //                     childAspectRatio: 1.2,
// // //                   ),
// // //                   itemCount: _itemsCtrl.fabrics.length,
// // //                   itemBuilder: (_, index) {
// // //                     final fabric = _itemsCtrl.fabrics[index];
// // //                     final isSelected = ctrl.selectedFabric.value == fabric.name;

// // //                     return InkWell(
// // //                       onTap:
// // //                           () => ctrl.selectFabric(
// // //                             fabric.name,
// // //                             fabric.id ?? 0,
// // //                             5000,
// // //                           ),
// // //                       child: Column(
// // //                         children: [
// // //                           // ===== الكرت العلوي الأزرق =====
// // //                           Container(
// // //                             height: 120,
// // //                             decoration: BoxDecoration(
// // //                               color: const Color(0xFF0A4C8B),
// // //                               borderRadius: BorderRadius.circular(16),
// // //                             ),
// // //                             child: Stack(
// // //                               children: [
// // //                                 // علامة الاستفهام
// // //                                 const Positioned(
// // //                                   top: 8,
// // //                                   left: 8,
// // //                                   child: CircleAvatar(
// // //                                     radius: 14,
// // //                                     backgroundColor: Colors.white24,
// // //                                     child: Text(
// // //                                       '?',
// // //                                       style: TextStyle(color: Colors.white),
// // //                                     ),
// // //                                   ),
// // //                                 ),

// // //                                 // التحديد (✔)
// // //                                 Positioned(
// // //                                   bottom: 8,
// // //                                   right: 8,
// // //                                   child: CircleAvatar(
// // //                                     radius: 16,
// // //                                     backgroundColor:
// // //                                         isSelected
// // //                                             ? Colors.green
// // //                                             : Colors.white24,
// // //                                     child:
// // //                                         isSelected
// // //                                             ? const Icon(
// // //                                               Icons.check,
// // //                                               color: Colors.white,
// // //                                               size: 18,
// // //                                             )
// // //                                             : const Text(
// // //                                               'x1.0',
// // //                                               style: TextStyle(
// // //                                                 color: Colors.white,
// // //                                                 fontSize: 10,
// // //                                               ),
// // //                                             ),
// // //                                   ),
// // //                                 ),
// // //                               ],
// // //                             ),
// // //                           ),

// // //                           const SizedBox(height: 8),

// // //                           // ===== القيمة =====
// // //                           Row(
// // //                             children: [
// // //                               // ===== الاسم =====
// // //                               Expanded(
// // //                                 child: Text(
// // //                                   fabric.name,
// // //                                   style: const TextStyle(fontSize: 14),
// // //                                 ),
// // //                               ),
// // //                               // Text(
// // //                               //   '${fabric['price']! as String} ر.س',
// // //                               //   style: const TextStyle(
// // //                               //     fontWeight: FontWeight.bold,
// // //                               //   ),
// // //                               // ),
// // //                             ],
// // //                           ),
// // //                         ],
// // //                       ),
// // //                     );
// // //                   },
// // //                 ),
// // //                 const SizedBox(height: 16),

// // //                 // /// ---------------------- اختيار اللون ----------------------
// // //                 // Row(
// // //                 //   children: [
// // //                 //     Text(
// // //                 //       "لون القماش",
// // //                 //       style: const TextStyle(
// // //                 //         fontSize: 16,
// // //                 //         fontWeight: FontWeight.w600,
// // //                 //       ),
// // //                 //     ),
// // //                 //     const SizedBox(width: 8),
// // //                 //     const Expanded(child: DividerWidget()),
// // //                 //     const SizedBox(width: 8),
// // //                 //     CustomIconWidget(
// // //                 //       icon: FontAwesomeIcons.layerGroup,
// // //                 //       color: context.outlineColor,
// // //                 //     ),
// // //                 //   ],
// // //                 // ),

// // //                 // const SizedBox(height: 16),

// // //                 // Wrap(
// // //                 //   spacing: 12,
// // //                 //   children: [
// // //                 //     _colorBox(Colors.white),
// // //                 //     _colorBox(Colors.grey.shade200),
// // //                 //     _colorBox(const Color(0xff57515B)),
// // //                 //     _colorBox(const Color(0xff4D5463)),
// // //                 //     _colorBox(const Color(0xff2E3A4B)),
// // //                 //     _colorBox(const Color(0xff334359)),
// // //                 //     _colorBox(const Color(0xff885F47)),
// // //                 //     _colorBox(Colors.black),
// // //                 //     _colorBox(const Color(0xff2F3E4C)),
// // //                 //   ],
// // //                 // ),
// // //               ],
// // //             ),
// // //           ),
// // //         );
// // //       },
// // //     );
// // //   }
// // // }
