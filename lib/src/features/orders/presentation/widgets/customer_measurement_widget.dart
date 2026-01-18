import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/input_type.dart';
import 'package:tailoring/src/core/enums/input_variant.dart';
import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/getX/size_guide/size_guidecontroller.dart';

class MeasurementWidget extends StatefulWidget {
  const MeasurementWidget({super.key});

  @override
  State<MeasurementWidget> createState() => _MeasurementWidgetState();
}

class _MeasurementWidgetState extends State<MeasurementWidget> {
  final SizeGuidesController _sizeController = Get.find<SizeGuidesController>();
  late final OrderController _orderController;
  final Map<int, TextEditingController> _textControllers = {};

  @override
  void initState() {
    super.initState();
    _orderController = Get.find<OrderController>();
    _initializeTextControllers();
  }

  void _initializeTextControllers() {
    for (final guide in _sizeController.sizeGuides) {
      if (guide.id != null) {
        _textControllers[guide.id!] = TextEditingController();
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _textControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Widget _buildBackgroundImage() {
    return Container(
      alignment: Alignment.centerRight,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/thobe1.png'),
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerRight,
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Row(
      children: [
        // الحقول في الجانب الأيمن (40%)
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: _buildSizeGuidesList(),
          ),
        ),
        // مساحة فارغة للصورة (60%)
        const Expanded(flex: 6, child: SizedBox()),
      ],
    );
  }

  Widget _buildSizeGuidesList() {
    return Obx(() {
      if (_sizeController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (_sizeController.sizeGuides.isEmpty) {
        return Center(
          child: Text(
            'لا توجد مقاسات مضافة',
            style: TextStyle(color: Colors.grey.shade600),
          ),
        );
      }

      return ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: _sizeController.sizeGuides.length,
        itemBuilder: (context, index) {
          final guide = _sizeController.sizeGuides[index];
          final isActive = guide.id == _sizeController.activeFieldId.value;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: _buildSizeGuideField(guide, isActive),
          );
        },
      );
    });
  }

  Widget _buildSizeGuideField(SizeGuideEntity guide, bool isActive) {
    final guideId = guide.id ?? 0;
    final textController = _textControllers[guideId] ?? TextEditingController();

    return GestureDetector(
      onTap: () => _sizeController.setActiveField(guideId),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        child: Column(
          children: [
            _buildFieldHeader(guide, isActive),
            const SizedBox(height: 8),
            _buildInputField(guideId, textController, isActive),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldHeader(SizeGuideEntity guide, bool isActive) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // رقم القياس
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive ? const Color(0xFF4DB848) : Colors.grey.shade300,
              width: 2,
            ),
            color:
                isActive
                    ? const Color(0xFF4DB848).withOpacity(0.1)
                    : Colors.transparent,
          ),
          child: Center(
            child: Text(
              (guide.id ?? 0).toString(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color:
                    isActive ? const Color(0xFF4DB848) : Colors.grey.shade700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // اسم القياس
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                guide.sizeName,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color:
                      isActive ? const Color(0xFF4DB848) : Colors.grey.shade800,
                ),
              ),
              if (guide.notes != null && guide.notes!.isNotEmpty)
                Text(
                  guide.notes!,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInputField(
    int guideId,
    TextEditingController controller,
    bool isActive,
  ) {
    return DSInputField(
      marginTop: 0,
      controller: controller,
      onChanged: (value) => _updateMeasurement(guideId, value),
      onTap: () => _sizeController.setActiveField(guideId),
      type: DSInputType.number,
      variant: DSInputVariant.underlined,
      hint: 'أدخل القياس',
      // suffixText: 'سم',
      borderColor: isActive ? const Color(0xFF4DB848) : Colors.grey.shade400,
      validator: (value) {
        if (value?.isEmpty ?? true) return 'يرجى إدخال القياس';
        final numValue = double.tryParse(value!);
        if (numValue == null) return 'يرجى إدخال رقم صحيح';
        if (numValue <= 0) return 'القياس يجب أن يكون أكبر من صفر';
        return null;
      },
    );
  }

  void _updateMeasurement(int guideId, String value) {
    _orderController.updateMeasurement(guideId.toString(), value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Row(
              children: [
                const Expanded(flex: 3, child: SizedBox()),
                Expanded(
                  flex: 8,
                  child: SafeArea(child: _buildBackgroundImage()),
                ),
              ],
            ),
          ),
          Positioned.fill(child: _buildContent()),
        ],
      ),
    );
  }
}



// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/enums/input_type.dart';
// import 'package:tailoring/src/core/enums/input_variant.dart';
// import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';
// import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/size_guide/size_guidecontroller.dart';

// class MeasurementWidget extends StatefulWidget {
//   const MeasurementWidget({super.key});

//   @override
//   State<MeasurementWidget> createState() => _CustomerMeasurementWidgetState();
// }

// class _CustomerMeasurementWidgetState extends State<MeasurementWidget> {
//   final SizeGuidesController controller = Get.find<SizeGuidesController>();
//   late OrderController selectionController;

//   // @override
//   // void initState() {
//   //   super.initState();
//   //   selectionController = Get.find<OrderController>();
//   //   // تحميل القياسات المحفوظة مسبقاً
//   //   WidgetsBinding.instance.addPostFrameCallback((_) {
//   //     controller.loadMeasurements(selectionController.measurements);
//   //   });
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // الصورة في الخلفية مع Padding
//           Positioned.fill(
//             child: Row(
//               children: [
//                 // مساحة للحقول
//                 Expanded(flex: 3, child: Container()),
//                 // مساحة للصورة
//                 Expanded(
//                   flex: 8,
//                   child: SafeArea(child: _buildBackgroundImage()),
//                 ),
//               ],
//             ),
//           ),

//           // محتوى الشاشة
//           Positioned.fill(child: _buildContent()),
//         ],
//       ),
//     );
//   }

//   Widget _buildBackgroundImage() {
//     return Stack(
//       children: [
//         // صورة الثوب مع BoxFit.contain لإظهار كل الصورة
//         Positioned.fill(
//           child: Container(
//             alignment: Alignment.centerRight,
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage('assets/images/thobe1.png'),
//                 fit: BoxFit.scaleDown,
//                 alignment: Alignment.centerRight,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildContent() {
//     return Row(
//       children: [
//         // الحقول في الجانب الأيمن (40%)
//         Expanded(
//           flex: 5,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 16.0,
//               vertical: 8.0,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 20),
//                 const Text(
//                   'قياسات العميل',
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text(
//                   'يرجى إدخال القياسات المطلوبة للثوب',
//                   style: TextStyle(color: Colors.grey, fontSize: 14),
//                 ),
//                 const SizedBox(height: 20),

//                 // قائمة الحقول
//                 Expanded(
//                   child: Obx(
//                     () => ListView.builder(
//                       itemCount: controller.sizeGuides.length,
//                       itemBuilder: (context, index) {
//                         final field = controller.sizeGuides[index];
//                         final isActive =
//                             field.id == controller.activeFieldId.value;

//                         return Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 8.0),
//                           child: _buildMeasurementField(field, isActive),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         // مساحة فارغة للصورة (60%)
//         Expanded(flex: 6, child: Container()),
//       ],
//     );
//   }

//   Widget _buildMeasurementField(SizeGuideEntity field, bool isActive) {
//     return GestureDetector(
//       onTap: () => controller.setActiveField(field.id??0),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         child: Column(
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 // رقم القياس
//                 Container(
//                   width: 30,
//                   height: 30,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color:
//                           isActive
//                               ? const Color(0xFF4DB848)
//                               : Colors.grey.shade300,
//                       width: 2,
//                     ),
//                     color:
//                         isActive
//                             ? const Color(0xFF4DB848).withOpacity(0.1)
//                             : Colors.transparent,
//                   ),
//                   child: Center(
//                     child: Text(
//                       field.id.toString(),
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.bold,
//                         color:
//                             isActive
//                                 ? const Color(0xFF4DB848)
//                                 : Colors.grey.shade700,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),

//                 // اسم القياس
//                 Expanded(
//                   child: Text(
//                     field.sizeName,
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color:
//                           isActive
//                               ? const Color(0xFF4DB848)
//                               : Colors.grey.shade800,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),

//             // حقل الإدخال
//             DSInputField(
//               marginTop: 0,
//               controller: TextEditingController(),
//               onChanged:(value){},
//                   // (value) => controller.updateMeasurement(field.id, value),
//               onTap: () => controller.setActiveField(field.id??0),
//               type: DSInputType.number,
//               variant: DSInputVariant.underlined,
//               hint: 'أدخل القياس',
//               // suffixText: 'سم',
//               borderColor:
//                   isActive ? const Color(0xFF4DB848) : Colors.grey.shade400,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }






// // import 'dart:math';

// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/core/enums/input_type.dart';
// // import 'package:tailoring/src/core/enums/input_variant.dart';
// // import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';

// // class MeasurementField {
// //   final int id;
// //   final String label;
// //   final String value;

// //   MeasurementField({
// //     required this.id,
// //     required this.label,
// //     required this.value,
// //   });

// //   MeasurementField copyWith({String? value}) {
// //     return MeasurementField(id: id, label: label, value: value ?? this.value);
// //   }
// // }

// // class MeasurementsController extends GetxController {
// //   final RxList<MeasurementField> measurements =
// //       <MeasurementField>[
// //         MeasurementField(id: 1, label: 'الطول', value: ''),
// //         MeasurementField(id: 2, label: 'عرض الصدر', value: ''),
// //         MeasurementField(id: 3, label: 'عرض الكتف', value: ''),
// //         MeasurementField(id: 4, label: 'طول الكم', value: ''),
// //         MeasurementField(id: 5, label: 'دوران الرقبة', value: ''),
// //         MeasurementField(id: 6, label: 'طول الجنب', value: ''),
// //         MeasurementField(id: 7, label: 'عرض الوسط', value: ''),
// //         MeasurementField(id: 8, label: 'عرض الكم', value: ''),
// //       ].obs;

// //   final RxInt activeFieldId = 1.obs;

// //   void updateMeasurement(int id, String value) {
// //     final index = measurements.indexWhere((m) => m.id == id);
// //     if (index != -1) {
// //       measurements[index] = measurements[index].copyWith(value: value);
// //       update();
// //     }
// //   }

// //   void setActiveField(int id) {
// //     activeFieldId.value = id;
// //     update();
// //   }
// // }

// // class CustomerMeasurementWidget extends StatefulWidget {
// //   const CustomerMeasurementWidget({super.key});

// //   @override
// //   State<CustomerMeasurementWidget> createState() =>
// //       _CustomerMeasurementWidgetState();
// // }

// // class _CustomerMeasurementWidgetState extends State<CustomerMeasurementWidget> {
// //   final MeasurementsController controller = MeasurementsController();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Stack(
// //         children: [
// //           // الصورة في الخلفية مع Padding
// //           Positioned.fill(
// //             child: Row(
// //               children: [
// //                 // الصورة مع Padding من الجانبين
// //                 Expanded(flex: 3, child: Container()),
// //                 Expanded(
// //                   flex: 8,
// //                   child: SafeArea(child: _buildBackgroundImage()),
// //                 ),
// //               ],
// //             ),
// //           ),

// //           // محتوى الشاشة
// //           Positioned.fill(child: _buildContent()),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildBackgroundImage() {
// //     return Obx(() {
// //       return Stack(
// //         children: [
// //           // صورة الثوب مع BoxFit.contain لإظهار كل الصورة
// //           Positioned.fill(
// //             child: Container(
// //               // color: Colors.white,
// //               alignment: Alignment.centerRight,
// //               decoration: BoxDecoration(
// //                 image: DecorationImage(
// //                   image: AssetImage('assets/images/thobe1.png'),
// //                   fit: BoxFit.scaleDown,
// //                   alignment: Alignment.centerRight,
// //                 ),
// //               ),
// //             ),
// //           ),

// //           // مؤشر القياسات النشط
// //           if (controller.activeFieldId.value > 0)
// //             Positioned.fill(
// //               child: CustomPaint(
// //                 painter: _IndicatorPainter(
// //                   activeMeasurementId: controller.activeFieldId.value,
// //                 ),
// //               ),
// //             ),
// //         ],
// //       );
// //     });
// //   }

// //   Widget _buildContent() {
// //     return Row(
// //       children: [
// //         // الحقول في الجانب الأيمن (40%)
// //         Expanded(
// //           flex: 5,
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               // قائمة الحقول
// //               Expanded(
// //                 child: Obx(
// //                   () => ListView.builder(
// //                     itemCount: controller.measurements.length,
// //                     itemBuilder: (context, index) {
// //                       final field = controller.measurements[index];
// //                       final isActive =
// //                           controller.activeFieldId.value == field.id;

// //                       return Padding(
// //                         padding: const EdgeInsets.symmetric(vertical: 8.0),
// //                         child: _buildMeasurementField(field, isActive),
// //                       );
// //                     },
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //         // مساحة فارغة للصورة (60%)
// //         Expanded(flex: 6, child: Container()),
// //       ],
// //     );
// //   }

// //   Widget _buildMeasurementField(MeasurementField field, bool isActive) {
// //     return GestureDetector(
// //       onTap: () => controller.setActiveField(field.id),
// //       child: AnimatedContainer(
// //         duration: Duration(milliseconds: 300),
// //         // decoration: BoxDecoration(
// //         //   borderRadius: BorderRadius.circular(16),
// //         //   border: Border.all(
// //         //     color: isActive ? Color(0xFF4DB848) : Colors.grey.shade200,
// //         //     width: isActive ? 2 : 1,
// //         //   ),
// //         // ),
// //         child: Column(
// //           children: [
// //             Row(
// //               crossAxisAlignment: CrossAxisAlignment.center,
// //               children: [
// //                 // رقم القياس
// //                 Container(
// //                   width: 30,
// //                   height: 30,
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     border: Border.all(color: Colors.grey.shade300, width: 2),
// //                   ),
// //                   child: Center(
// //                     child: Text(
// //                       field.id.toString(),
// //                       style: TextStyle(
// //                         fontSize: 14,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //                 SizedBox(width: 12),

// //                 // اسم القياس
// //                 Expanded(
// //                   child: Text(
// //                     field.label,
// //                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             // حقل الإدخال
// //             DSInputField(
// //               marginTop: 0,
// //               controller: TextEditingController(text: field.value),
// //               // onChanged:
// //               //     (value) => controller.updateMeasurement(field.id, value),
// //               // onTap: () => controller.setActiveField(field.id),
// //               onChanged:
// //                   (value) => controller.updateMeasurement(field.id, value),
// //               onTap: () => controller.setActiveField(field.id),
// //               type: DSInputType.number,
// //               variant: DSInputVariant.underlined,
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class _IndicatorPainter extends CustomPainter {
// //   final int activeMeasurementId;

// //   _IndicatorPainter({required this.activeMeasurementId});

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final paint =
// //         Paint()
// //           ..color = Color(0xFF4DB848)
// //           ..strokeWidth = 3
// //           ..style = PaintingStyle.stroke
// //           ..strokeCap = StrokeCap.round;

// //     final fillPaint =
// //         Paint()
// //           ..color = Color(0xFF4DB848).withOpacity(0.3)
// //           ..style = PaintingStyle.fill;

// //     // حساب الـ Padding لتعديل مواضع المؤشرات
// //     final padding = 30.0;
// //     final availableWidth = size.width - (padding * 2);

// //     switch (activeMeasurementId) {
// //       case 1: // الطول
// //         final startX = padding + (availableWidth * 0.3);
// //         final startY = size.height * 0.15;
// //         final endX = padding + (availableWidth * 0.3);
// //         final endY = size.height * 0.85;

// //         _drawDashedLine(
// //           canvas,
// //           Offset(startX, startY),
// //           Offset(endX, endY),
// //           paint,
// //         );

// //         canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
// //         canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
// //         break;

// //       case 2: // عرض الصدر
// //         final startX = padding + (availableWidth * 0.2);
// //         final startY = size.height * 0.4;
// //         final endX = padding + (availableWidth * 0.4);
// //         final endY = size.height * 0.4;

// //         _drawDashedLine(
// //           canvas,
// //           Offset(startX, startY),
// //           Offset(endX, endY),
// //           paint,
// //         );

// //         canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
// //         canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
// //         break;

// //       case 3: // عرض الكتف
// //         final startX = padding + (availableWidth * 0.1);
// //         final startY = size.height * 0.25;
// //         final endX = padding + (availableWidth * 0.5);
// //         final endY = size.height * 0.25;

// //         _drawDashedLine(
// //           canvas,
// //           Offset(startX, startY),
// //           Offset(endX, endY),
// //           paint,
// //         );

// //         canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
// //         canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
// //         break;

// //       case 4: // طول الكم
// //         final startX = padding + (availableWidth * 0.45);
// //         final startY = size.height * 0.2;
// //         final endX = padding + (availableWidth * 0.55);
// //         final endY = size.height * 0.5;

// //         _drawDashedLine(
// //           canvas,
// //           Offset(startX, startY),
// //           Offset(endX, endY),
// //           paint,
// //         );

// //         canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
// //         canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
// //         break;

// //       case 5: // دوران الرقبة
// //         final centerX = padding + (availableWidth * 0.3);
// //         final centerY = size.height * 0.1;
// //         final radius = availableWidth * 0.08;

// //         _drawDashedCircle(canvas, Offset(centerX, centerY), radius, paint);
// //         break;

// //       case 6: // طول الجنب
// //         final startX = padding + (availableWidth * 0.25);
// //         final startY = size.height * 0.4;
// //         final endX = padding + (availableWidth * 0.25);
// //         final endY = size.height * 0.9;

// //         _drawDashedLine(
// //           canvas,
// //           Offset(startX, startY),
// //           Offset(endX, endY),
// //           paint,
// //         );

// //         canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
// //         canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
// //         break;

// //       case 7: // عرض الوسط
// //         final startX = padding + (availableWidth * 0.2);
// //         final startY = size.height * 0.65;
// //         final endX = padding + (availableWidth * 0.4);
// //         final endY = size.height * 0.65;

// //         _drawDashedLine(
// //           canvas,
// //           Offset(startX, startY),
// //           Offset(endX, endY),
// //           paint,
// //         );

// //         canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
// //         canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
// //         break;

// //       case 8: // عرض الكم
// //         final startX = padding + (availableWidth * 0.55);
// //         final startY = size.height * 0.5;
// //         final endX = padding + (availableWidth * 0.65);
// //         final endY = size.height * 0.5;

// //         _drawDashedLine(
// //           canvas,
// //           Offset(startX, startY),
// //           Offset(endX, endY),
// //           paint,
// //         );

// //         canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
// //         canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
// //         break;
// //     }
// //   }

// //   void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
// //     const dashWidth = 8.0;
// //     const dashSpace = 6.0;
// //     final distance = (end - start).distance;
// //     final direction = (end - start) / distance;
// //     final steps = (distance / (dashWidth + dashSpace)).floor();

// //     for (int i = 0; i <= steps; i++) {
// //       final t1 = i * (dashWidth + dashSpace) / distance;
// //       final t2 = min((i * (dashWidth + dashSpace) + dashWidth) / distance, 1.0);

// //       final p1 = start + direction * distance * t1;
// //       final p2 = start + direction * distance * t2;

// //       canvas.drawLine(p1, p2, paint);
// //     }
// //   }

// //   void _drawDashedCircle(
// //     Canvas canvas,
// //     Offset center,
// //     double radius,
// //     Paint paint,
// //   ) {
// //     const dashCount = 24;
// //     const dashAngle = 2 * pi / dashCount;
// //     const dashLength = 0.3;

// //     for (int i = 0; i < dashCount; i += 2) {
// //       final startAngle = dashAngle * i;
// //       final sweepAngle = dashAngle * dashLength;

// //       final path = Path();
// //       path.addArc(
// //         Rect.fromCircle(center: center, radius: radius),
// //         startAngle,
// //         sweepAngle,
// //       );

// //       canvas.drawPath(path, paint);
// //     }
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// // }
