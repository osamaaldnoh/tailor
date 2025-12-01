import 'dart:typed_data';
import 'package:tailoring/src/core/constants/asset_constants.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_icons.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/utils/direction_utils.dart';
import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
import 'package:tailoring/src/core/widgets/indicators/ds_loading_indicator.dart';
import 'package:tailoring/src/core/widgets/indicators/empty_widget.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/widgets/items/add_item_widget.dart';

class ItemsPage extends StatefulWidget {
  const ItemsPage({super.key});

  @override
  State<ItemsPage> createState() => _ItemsPageState();
}

class _ItemsPageState extends State<ItemsPage> {
  final ItemController _itemsController = Get.find<ItemController>();
  final ItemGroupController _itemGroupsController =
      Get.find<ItemGroupController>();
  final UnitGuidesController _unitGuidesController =
      Get.find<UnitGuidesController>();

  int selectedThobeIndex = 1; // افتراضي

  @override
  void initState() {
    super.initState();
    // جلب البيانات عند تهيئة الصفحة
    _itemsController.fetchItems();
  }

  void _openAddItem() {
    Get.bottomSheet(
      const AddItemWithUnitsWidget(isEditing: false),
      isDismissible: false,
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBarWidget(title: "دليل الإصناف"),
      body: GetBuilder<ItemController>(
        builder: (controller) {
          // استخدام البيانات الحقيقية من الـ Controller
          final items = controller.items;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 8),
                      _buildThobeGrid(items),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
        context,
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: _openAddItem,
        icon: AppIcons.add,
      ),
    );
  }

  Widget _buildThobeGrid(List<ItemEntity> items) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.92,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final model = items[index];
        final selected = index == selectedThobeIndex;
        return GestureDetector(
          onTap: () => setState(() => selectedThobeIndex = index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: selected ? context.primaryColor : context.outlineColor,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // تمثيل رسومي مبسط للثوب - نفس التصميم السابق
                Expanded(
                  child: Center(child: _ThobeSilhouette(selected: selected)),
                ),
                const SizedBox(height: 8),
                Text(
                  model.name,
                  style: context.bodyMedium?.apply(
                    color:
                        selected ? context.primaryColor : context.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ThobeSilhouette extends StatelessWidget {
  final bool selected;
  final Uint8List? image;
  const _ThobeSilhouette({required this.selected, this.image});

  @override
  Widget build(BuildContext context) {
    // نفس التصميم السابق تماماً
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/images/thobe2.png')),
      ),
    );
  }
}





// // // main.dart
// // // تصميم واجهة اختيار الثوب مشابه للصورة التي أرسلتها
// // // ملف واحد قابل للتشغيل: قم بلصقه داخل مشروع Flutter جديد (lib/main.dart)

// // import 'package:flutter/material.dart';

// // class ThobeModel {
// //   final String name;
// //   ThobeModel(this.name);
// // }

// // class CollarModel {
// //   final String name;
// //   CollarModel(this.name);
// // }

// // class ItemsPage extends StatefulWidget {
// //   const ItemsPage({super.key});

// //   @override
// //   State<ItemsPage> createState() => _ItemsPageState();
// // }

// // class _ItemsPageState extends State<ItemsPage> {
// //   final List<ThobeModel> thobes = [
// //     ThobeModel('ثوب حجازي'),
// //     ThobeModel('ثوب غزاوي'),
// //     ThobeModel('ثوب قطري'),
// //     ThobeModel('ثوب خواري'),
// //     ThobeModel('ثوب عزاوي'),
// //     ThobeModel('ثوب سعودي'),
// //   ];

// //   final List<CollarModel> collars = [
// //     CollarModel('قلب مغلق'),
// //     CollarModel('قلب مفتوح'),
// //     CollarModel('عادي مستدير'),
// //   ];

// //   int selectedThobeIndex = 1; // افتراضي
// //   int selectedCollarIndex = 1; // افتراضي

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('اختر الموديل'),
// //         centerTitle: true,
// //         backgroundColor: Colors.white,
// //         foregroundColor: Colors.black87,
// //         elevation: 0,
// //       ),
// //       body: Column(
// //         crossAxisAlignment: CrossAxisAlignment.stretch,
// //         children: [
// //           Expanded(
// //             child: SingleChildScrollView(
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.stretch,
// //                 children: [
// //                   const SizedBox(height: 8),
// //                   _buildThobeGrid(),
// //                   const SizedBox(height: 18),
// //                   const Padding(
// //                     padding: EdgeInsets.symmetric(horizontal: 4.0, vertical: 8),
// //                     child: Text(
// //                       'اختر نوع الرقبة',
// //                       style: TextStyle(
// //                         fontSize: 16,
// //                         fontWeight: FontWeight.w600,
// //                       ),
// //                     ),
// //                   ),
// //                   _buildCollarRow(),
// //                   const SizedBox(height: 24),
// //                   _buildActionBar(),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildThobeGrid() {
// //     return GridView.builder(
// //       physics: const NeverScrollableScrollPhysics(),
// //       shrinkWrap: true,
// //       itemCount: thobes.length,
// //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //         crossAxisCount: 3,
// //         childAspectRatio: 0.62,
// //         crossAxisSpacing: 12,
// //         mainAxisSpacing: 12,
// //       ),
// //       itemBuilder: (context, index) {
// //         final model = thobes[index];
// //         final selected = index == selectedThobeIndex;
// //         return GestureDetector(
// //           onTap: () => setState(() => selectedThobeIndex = index),
// //           child: AnimatedContainer(
// //             duration: const Duration(milliseconds: 200),
// //             padding: const EdgeInsets.all(10),
// //             decoration: BoxDecoration(
// //               color: Colors.white,
// //               borderRadius: BorderRadius.circular(10),
// //               border: Border.all(
// //                 color: selected ? Colors.green.shade600 : Colors.grey.shade300,
// //                 width: selected ? 2.5 : 1,
// //               ),
// //               boxShadow: [
// //                 BoxShadow(
// //                   color: Colors.black.withOpacity(0.03),
// //                   blurRadius: 6,
// //                   offset: const Offset(0, 3),
// //                 ),
// //               ],
// //             ),
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.start,
// //               children: [
// //                 // تمثيل رسومي مبسط للثوب
// //                 Expanded(
// //                   child: Center(child: _ThobeSilhouette(selected: selected)),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 Text(
// //                   model.name,
// //                   style: TextStyle(
// //                     fontSize: 14,
// //                     color: selected ? Colors.green.shade800 : Colors.black87,
// //                     fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   Widget _buildCollarRow() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 2.0),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: List.generate(collars.length, (index) {
// //           final c = collars[index];
// //           final selected = index == selectedCollarIndex;
// //           return Expanded(
// //             child: GestureDetector(
// //               onTap: () => setState(() => selectedCollarIndex = index),
// //               child: Container(
// //                 margin: const EdgeInsets.symmetric(horizontal: 6),
// //                 padding: const EdgeInsets.symmetric(
// //                   vertical: 12,
// //                   horizontal: 10,
// //                 ),
// //                 decoration: BoxDecoration(
// //                   color: Colors.white,
// //                   borderRadius: BorderRadius.circular(8),
// //                   border: Border.all(
// //                     color:
// //                         selected ? Colors.green.shade600 : Colors.grey.shade300,
// //                     width: selected ? 2 : 1,
// //                   ),
// //                 ),
// //                 child: Column(
// //                   children: [
// //                     // أيقونة مبسطة للرقبة
// //                     SizedBox(
// //                       height: 34,
// //                       child: Center(child: _CollarIcon(index: index)),
// //                     ),
// //                     const SizedBox(height: 8),
// //                     Text(
// //                       c.name,
// //                       textAlign: TextAlign.center,
// //                       style: TextStyle(
// //                         fontSize: 13,
// //                         fontWeight:
// //                             selected ? FontWeight.w700 : FontWeight.w500,
// //                         color:
// //                             selected ? Colors.green.shade800 : Colors.black87,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           );
// //         }),
// //       ),
// //     );
// //   }

// //   Widget _buildActionBar() {
// //     return Row(
// //       children: [
// //         Expanded(
// //           child: OutlinedButton(
// //             onPressed: () {
// //               // زر للرجوع
// //               ScaffoldMessenger.of(
// //                 context,
// //               ).showSnackBar(const SnackBar(content: Text('الرجوع')));
// //             },
// //             style: OutlinedButton.styleFrom(
// //               side: BorderSide(color: Colors.grey.shade300),
// //               backgroundColor: Colors.white,
// //               padding: const EdgeInsets.symmetric(vertical: 14),
// //             ),
// //             child: const Text('السابق', style: TextStyle(fontSize: 16)),
// //           ),
// //         ),
// //         const SizedBox(width: 12),
// //         Expanded(
// //           child: ElevatedButton(
// //             onPressed: () {
// //               // زر تأكيد
// //               final selectedThobe = thobes[selectedThobeIndex].name;
// //               final selectedCollar = collars[selectedCollarIndex].name;
// //               showDialog(
// //                 context: context,
// //                 builder:
// //                     (_) => AlertDialog(
// //                       title: const Text('تأكيد الاختيار'),
// //                       content: Text(
// //                         'الموديل: $selectedThobe\nنوع الرقبة: $selectedCollar',
// //                       ),
// //                       actions: [
// //                         TextButton(
// //                           onPressed: () => Navigator.pop(context),
// //                           child: const Text('حسناً'),
// //                         ),
// //                       ],
// //                     ),
// //               );
// //             },
// //             style: ElevatedButton.styleFrom(
// //               padding: const EdgeInsets.symmetric(vertical: 14),
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(8),
// //               ),
// //             ),
// //             child: const Text('التالي', style: TextStyle(fontSize: 16)),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class _ThobeSilhouette extends StatelessWidget {
// //   final bool selected;
// //   const _ThobeSilhouette({required this.selected});

// //   @override
// //   Widget build(BuildContext context) {
// //     // تمثيل مبسط للثوب: مستطيل رقبة + جسم
// //     return Column(
// //       mainAxisAlignment: MainAxisAlignment.center,
// //       children: [
// //         Container(
// //           width: 60,
// //           height: 10,
// //           decoration: BoxDecoration(
// //             color: selected ? Colors.green.shade400 : Colors.grey.shade300,
// //             borderRadius: BorderRadius.circular(6),
// //           ),
// //         ),
// //         const SizedBox(height: 8),
// //         Container(
// //           width: 72,
// //           height: 120,
// //           decoration: BoxDecoration(
// //             color: Colors.grey.shade200,
// //             borderRadius: BorderRadius.circular(8),
// //           ),
// //           child: Center(
// //             child: Icon(Icons.person, size: 46, color: Colors.grey.shade400),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class _CollarIcon extends StatelessWidget {
// //   final int index;
// //   const _CollarIcon({required this.index});

// //   @override
// //   Widget build(BuildContext context) {
// //     // أيقونات مبسطة لأنواع الياقات
// //     switch (index) {
// //       case 0:
// //         return CustomPaint(
// //           size: const Size(60, 24),
// //           painter: _ClosedVCollarPainter(),
// //         );
// //       case 1:
// //         return CustomPaint(
// //           size: const Size(60, 24),
// //           painter: _OpenVCollarPainter(),
// //         );
// //       default:
// //         return CustomPaint(
// //           size: const Size(60, 24),
// //           painter: _RoundCollarPainter(),
// //         );
// //     }
// //   }
// // }

// // class _ClosedVCollarPainter extends CustomPainter {
// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final paint =
// //         Paint()
// //           ..color = Colors.grey.shade600
// //           ..strokeWidth = 2
// //           ..style = PaintingStyle.stroke
// //           ..strokeCap = StrokeCap.round;

// //     final path = Path();
// //     path.moveTo(6, 6);
// //     path.lineTo(size.width / 2, size.height - 2);
// //     path.lineTo(size.width - 6, 6);
// //     canvas.drawPath(path, paint);
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// // }

// // class _OpenVCollarPainter extends CustomPainter {
// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final paint =
// //         Paint()
// //           ..color = Colors.grey.shade600
// //           ..strokeWidth = 2
// //           ..style = PaintingStyle.stroke
// //           ..strokeCap = StrokeCap.round;

// //     final path = Path();
// //     path.moveTo(6, 6);
// //     path.lineTo(size.width / 2, size.height - 6);
// //     canvas.drawPath(path, paint);

// //     final path2 = Path();
// //     path2.moveTo(size.width - 6, 6);
// //     path2.lineTo(size.width / 2 + 6, size.height - 6);
// //     canvas.drawPath(path2, paint);
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// // }

// // class _RoundCollarPainter extends CustomPainter {
// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final paint =
// //         Paint()
// //           ..color = Colors.grey.shade600
// //           ..strokeWidth = 2
// //           ..style = PaintingStyle.stroke
// //           ..strokeCap = StrokeCap.round;

// //     final rect = Rect.fromLTWH(6, 6, size.width - 12, size.height - 12);
// //     canvas.drawArc(rect, 3.14, 3.14, false, paint);
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// // }

// // main.dart
// // تصميم واجهة اختيار الثوب مشابه للصورة التي أرسلتها
// // ملف واحد قابل للتشغيل: قم بلصقه داخل مشروع Flutter جديد (lib/main.dart)

// import 'dart:typed_data';

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/constants/app_icons.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:tailoring/src/core/utils/direction_utils.dart';
// import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_floating_action_button.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_group/item_group_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/unit_guides/unit_guides_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/widgets/items/add_item_widget.dart';

// class ItemsPage extends StatefulWidget {
//   const ItemsPage({super.key});

//   @override
//   State<ItemsPage> createState() => _ItemsPageState();
// }

// class _ItemsPageState extends State<ItemsPage> {
//   final List<ItemEntity> thobes = [
//     ItemEntity(itemGroupId: 1, itemCode: 1, name: 'ثوب حجازي', createdAt: ''),
//     ItemEntity(itemGroupId: 1, itemCode: 1, name: 'ثوب غزاوي', createdAt: ''),
//     ItemEntity(itemGroupId: 1, itemCode: 1, name: 'ثوب قطري', createdAt: ''),
//     ItemEntity(itemGroupId: 1, itemCode: 1, name: 'ثوب خواري', createdAt: ''),
//     ItemEntity(itemGroupId: 1, itemCode: 1, name: 'ثوب عزاوي', createdAt: ''),
//     ItemEntity(itemGroupId: 1, itemCode: 1, name: 'ثوب سعودي', createdAt: ''),
//   ];
//   final ItemGroupController _itemGroupsController =
//       Get.find<ItemGroupController>();
//   final UnitGuidesController _unitGuidesController = Get.find();
//   int selectedThobeIndex = 1; // افتراضي
//   void _openAddItem() {
//     Get.bottomSheet(
//       const AddItemWithUnitsWidget(isEditing: false),
//       isDismissible: false,
//       isScrollControlled: true,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // appBar: AppBar(
//       //   title: const Text('اختر الموديل'),
//       //   centerTitle: true,
//       //   backgroundColor: Colors.white,
//       //   foregroundColor: Colors.black87,
//       //   elevation: 0,
//       // ),
//       appBar: customAppBarWidget(title: "دليل الإصناف"),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.symmetric(horizontal: 16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   const SizedBox(height: 8),
//                   _buildThobeGrid(),
//                   // const SizedBox(height: 18),
//                   // const Padding(
//                   //   padding: EdgeInsets.symmetric(horizontal: 4.0, vertical: 8),
//                   //   child: Text(
//                   //     'اختر نوع الرقبة',
//                   //     style: TextStyle(
//                   //       fontSize: 16,
//                   //       fontWeight: FontWeight.w600,
//                   //     ),
//                   //   ),
//                   // ),
//                   // _buildCollarRow(),
//                   // const SizedBox(height: 24),
//                   // _buildActionBar(),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButtonLocation: DirectionUtils.getAdaptiveFabLocation(
//         context,
//       ),
//       floatingActionButton: CustomFloatingActionButton(
//         onPressed: _openAddItem,
//         icon: AppIcons.add,
//       ),
//     );
//   }

//   Widget _buildThobeGrid() {
//     return GridView.builder(
//       physics: const NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       itemCount: thobes.length,
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         childAspectRatio: 0.92,
//         crossAxisSpacing: 12,
//         mainAxisSpacing: 12,
//       ),
//       itemBuilder: (context, index) {
//         final model = thobes[index];
//         final selected = index == selectedThobeIndex;
//         return GestureDetector(
//           onTap: () => setState(() => selectedThobeIndex = index),
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 200),
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(
//                 color: selected ? context.primaryColor : context.outlineColor,
//                 width: selected ? 1.5 : 1,
//               ),
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 // تمثيل رسومي مبسط للثوب
//                 Expanded(
//                   child: Center(child: _ThobeSilhouette(selected: selected)),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   model.name,
//                   style: context.bodyMedium.apply(
//                     color:
//                         selected ? context.primaryColor : context.textPrimary,
//                   ),
//                   //  TextStyle(
//                   //   fontSize: 14,
//                   //   color: selected ? Colors.green.shade800 : Colors.black87,
//                   //   fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
//                   // ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// class _ThobeSilhouette extends StatelessWidget {
//   final bool selected;
//   final Uint8List? image;
//   const _ThobeSilhouette({required this.selected, this.image});

//   @override
//   Widget build(BuildContext context) {
//     // تمثيل مبسط للثوب: مستطيل رقبة + جسم
//     return Container(
//       // width: 72,
//       // height: 150,
//       decoration: BoxDecoration(
//         // color: Colors.grey.shade200,
//         borderRadius: BorderRadius.circular(8),
//         image: DecorationImage(image: AssetImage('assets/images/thobe2.png')),
//       ),
//       // Center(
//       //   child: Icon(Icons.person, size: 46, color: Colors.grey.shade400),
//       // ),
//     );
//   }
// }


// // import 'package:flutter/material.dart';
// // import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';

// // class ItemsPage extends StatelessWidget {
  
// //   const ItemsPage({super.key});

// //   List<ItemEntity> items=[
// //     ItemEntity(itemGroupId: 1, itemCode: 2, name: "osama", createdAt: ""),
// //     ItemEntity(itemGroupId: 2, itemCode: 3, name: "ali", createdAt: ""),

// //     ItemEntity(itemGroupId: 3, itemCode: 4, name: "king", createdAt: ""),
// //     ItemEntity(itemGroupId: 4, itemCode: 5, name: "oooooo", createdAt: ""),

// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(appBar: customAppBarWidget(title: "دليل الإصناف"),
// //     body: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
// //     crossAxisSpacing: 10,
// //     mainAxisSpacing: 10,
// //     childAspectRatio: 1.8,
// //     ),
// //      itemBuilder: (context, index) => ,),
// //     );
// //   }
// // }