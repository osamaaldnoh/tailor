import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/enums/input_type.dart';
import 'package:tailoring/src/core/enums/input_variant.dart';
import 'package:tailoring/src/core/widgets/inputs/ds_input_field.dart';

class MeasurementField {
  final int id;
  final String label;
  final String value;

  MeasurementField({
    required this.id,
    required this.label,
    required this.value,
  });

  MeasurementField copyWith({String? value}) {
    return MeasurementField(id: id, label: label, value: value ?? this.value);
  }
}

class MeasurementsController extends GetxController {
  final RxList<MeasurementField> measurements =
      <MeasurementField>[
        MeasurementField(id: 1, label: 'الطول', value: ''),
        MeasurementField(id: 2, label: 'عرض الصدر', value: ''),
        MeasurementField(id: 3, label: 'عرض الكتف', value: ''),
        MeasurementField(id: 4, label: 'طول الكم', value: ''),
        MeasurementField(id: 5, label: 'دوران الرقبة', value: ''),
        MeasurementField(id: 6, label: 'طول الجنب', value: ''),
        MeasurementField(id: 7, label: 'عرض الوسط', value: ''),
        MeasurementField(id: 8, label: 'عرض الكم', value: ''),
      ].obs;

  final RxInt activeFieldId = 1.obs;

  void updateMeasurement(int id, String value) {
    final index = measurements.indexWhere((m) => m.id == id);
    if (index != -1) {
      measurements[index] = measurements[index].copyWith(value: value);
      update();
    }
  }

  void setActiveField(int id) {
    activeFieldId.value = id;
    update();
  }
}

class CustomerMeasurementWidget extends StatefulWidget {
  const CustomerMeasurementWidget({super.key});

  @override
  State<CustomerMeasurementWidget> createState() =>
      _CustomerMeasurementWidgetState();
}

class _CustomerMeasurementWidgetState extends State<CustomerMeasurementWidget> {
  final MeasurementsController controller = MeasurementsController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // الصورة في الخلفية مع Padding
          Positioned.fill(
            child: Row(
              children: [
                // الصورة مع Padding من الجانبين
                Expanded(flex: 3, child: Container()),
                Expanded(
                  flex: 8,
                  child: SafeArea(child: _buildBackgroundImage()),
                ),
              ],
            ),
          ),

          // محتوى الشاشة
          Positioned.fill(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildBackgroundImage() {
    return Obx(() {
      return Stack(
        children: [
          // صورة الثوب مع BoxFit.contain لإظهار كل الصورة
          Positioned.fill(
            child: Container(
              // color: Colors.white,
              alignment: Alignment.centerRight,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/thobe1.png'),
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                ),
              ),
            ),
          ),

          // مؤشر القياسات النشط
          if (controller.activeFieldId.value > 0)
            Positioned.fill(
              child: CustomPaint(
                painter: _IndicatorPainter(
                  activeMeasurementId: controller.activeFieldId.value,
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildContent() {
    return Row(
      children: [
        // الحقول في الجانب الأيمن (40%)
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // قائمة الحقول
              Expanded(
                child: Obx(
                  () => ListView.builder(
                    itemCount: controller.measurements.length,
                    itemBuilder: (context, index) {
                      final field = controller.measurements[index];
                      final isActive =
                          controller.activeFieldId.value == field.id;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: _buildMeasurementField(field, isActive),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        // مساحة فارغة للصورة (60%)
        Expanded(flex: 6, child: Container()),
      ],
    );
  }

  Widget _buildMeasurementField(MeasurementField field, bool isActive) {
    return GestureDetector(
      onTap: () => controller.setActiveField(field.id),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        // decoration: BoxDecoration(
        //   borderRadius: BorderRadius.circular(16),
        //   border: Border.all(
        //     color: isActive ? Color(0xFF4DB848) : Colors.grey.shade200,
        //     width: isActive ? 2 : 1,
        //   ),
        // ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // رقم القياس
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      field.id.toString(),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),

                // اسم القياس
                Expanded(
                  child: Text(
                    field.label,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            // حقل الإدخال
            DSInputField(
              marginTop: 0,
              controller: TextEditingController(text: field.value),
              // onChanged:
              //     (value) => controller.updateMeasurement(field.id, value),
              // onTap: () => controller.setActiveField(field.id),
              onChanged:
                  (value) => controller.updateMeasurement(field.id, value),
              onTap: () => controller.setActiveField(field.id),
              type: DSInputType.number,
              variant: DSInputVariant.underlined,
            ),
            // TextField(
            //   controller: TextEditingController(text: field.value),
            //   onChanged:
            //       (value) => controller.updateMeasurement(field.id, value),
            //   onTap: () => controller.setActiveField(field.id),
            //   keyboardType: TextInputType.number,
            //   textAlign: TextAlign.center,
            //   decoration: InputDecoration(
            //     hintText: '00',
            //     hintStyle: TextStyle(
            //       color: Colors.grey.shade400,
            //       fontSize: 16,
            //       fontWeight: FontWeight.bold,
            //     ),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(10),
            //       borderSide: BorderSide.none,
            //     ),
            //     filled: true,
            //     fillColor: Colors.grey.shade50,
            //     contentPadding: EdgeInsets.symmetric(
            //       horizontal: 12,
            //       vertical: 12,
            //     ),
            //     focusedBorder: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(10),
            //       borderSide: BorderSide(color: Color(0xFF4DB848), width: 2),
            //     ),
            //   ),
            //   style: TextStyle(
            //     fontSize: 18,
            //     fontWeight: FontWeight.bold,
            //     color: Colors.black87,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

class _IndicatorPainter extends CustomPainter {
  final int activeMeasurementId;

  _IndicatorPainter({required this.activeMeasurementId});

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Color(0xFF4DB848)
          ..strokeWidth = 3
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;

    final fillPaint =
        Paint()
          ..color = Color(0xFF4DB848).withOpacity(0.3)
          ..style = PaintingStyle.fill;

    // حساب الـ Padding لتعديل مواضع المؤشرات
    final padding = 30.0;
    final availableWidth = size.width - (padding * 2);

    switch (activeMeasurementId) {
      case 1: // الطول
        final startX = padding + (availableWidth * 0.3);
        final startY = size.height * 0.15;
        final endX = padding + (availableWidth * 0.3);
        final endY = size.height * 0.85;

        _drawDashedLine(
          canvas,
          Offset(startX, startY),
          Offset(endX, endY),
          paint,
        );

        canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
        canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
        break;

      case 2: // عرض الصدر
        final startX = padding + (availableWidth * 0.2);
        final startY = size.height * 0.4;
        final endX = padding + (availableWidth * 0.4);
        final endY = size.height * 0.4;

        _drawDashedLine(
          canvas,
          Offset(startX, startY),
          Offset(endX, endY),
          paint,
        );

        canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
        canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
        break;

      case 3: // عرض الكتف
        final startX = padding + (availableWidth * 0.1);
        final startY = size.height * 0.25;
        final endX = padding + (availableWidth * 0.5);
        final endY = size.height * 0.25;

        _drawDashedLine(
          canvas,
          Offset(startX, startY),
          Offset(endX, endY),
          paint,
        );

        canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
        canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
        break;

      case 4: // طول الكم
        final startX = padding + (availableWidth * 0.45);
        final startY = size.height * 0.2;
        final endX = padding + (availableWidth * 0.55);
        final endY = size.height * 0.5;

        _drawDashedLine(
          canvas,
          Offset(startX, startY),
          Offset(endX, endY),
          paint,
        );

        canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
        canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
        break;

      case 5: // دوران الرقبة
        final centerX = padding + (availableWidth * 0.3);
        final centerY = size.height * 0.1;
        final radius = availableWidth * 0.08;

        _drawDashedCircle(canvas, Offset(centerX, centerY), radius, paint);
        break;

      case 6: // طول الجنب
        final startX = padding + (availableWidth * 0.25);
        final startY = size.height * 0.4;
        final endX = padding + (availableWidth * 0.25);
        final endY = size.height * 0.9;

        _drawDashedLine(
          canvas,
          Offset(startX, startY),
          Offset(endX, endY),
          paint,
        );

        canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
        canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
        break;

      case 7: // عرض الوسط
        final startX = padding + (availableWidth * 0.2);
        final startY = size.height * 0.65;
        final endX = padding + (availableWidth * 0.4);
        final endY = size.height * 0.65;

        _drawDashedLine(
          canvas,
          Offset(startX, startY),
          Offset(endX, endY),
          paint,
        );

        canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
        canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
        break;

      case 8: // عرض الكم
        final startX = padding + (availableWidth * 0.55);
        final startY = size.height * 0.5;
        final endX = padding + (availableWidth * 0.65);
        final endY = size.height * 0.5;

        _drawDashedLine(
          canvas,
          Offset(startX, startY),
          Offset(endX, endY),
          paint,
        );

        canvas.drawCircle(Offset(startX, startY), 6, fillPaint);
        canvas.drawCircle(Offset(endX, endY), 6, fillPaint);
        break;
    }
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const dashWidth = 8.0;
    const dashSpace = 6.0;
    final distance = (end - start).distance;
    final direction = (end - start) / distance;
    final steps = (distance / (dashWidth + dashSpace)).floor();

    for (int i = 0; i <= steps; i++) {
      final t1 = i * (dashWidth + dashSpace) / distance;
      final t2 = min((i * (dashWidth + dashSpace) + dashWidth) / distance, 1.0);

      final p1 = start + direction * distance * t1;
      final p2 = start + direction * distance * t2;

      canvas.drawLine(p1, p2, paint);
    }
  }

  void _drawDashedCircle(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    const dashCount = 24;
    const dashAngle = 2 * pi / dashCount;
    const dashLength = 0.3;

    for (int i = 0; i < dashCount; i += 2) {
      final startAngle = dashAngle * i;
      final sweepAngle = dashAngle * dashLength;

      final path = Path();
      path.addArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
      );

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}




// import 'dart:math';

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class MeasurementField {
//   final int id;
//   final String label;
//   final String value;

//   MeasurementField({
//     required this.id,
//     required this.label,
//     required this.value,
//   });

//   MeasurementField copyWith({String? value}) {
//     return MeasurementField(id: id, label: label, value: value ?? this.value);
//   }
// }

// class MeasurementsController extends GetxController {
//   final RxList<MeasurementField> measurements =
//       <MeasurementField>[
//         MeasurementField(id: 1, label: 'الطول', value: ''),
//         MeasurementField(id: 2, label: 'عرض الصدر', value: ''),
//         MeasurementField(id: 3, label: 'عرض الكتف', value: ''),
//         MeasurementField(id: 4, label: 'طول الكم', value: ''),
//         MeasurementField(id: 5, label: 'دوران الرقبة', value: ''),
//         MeasurementField(id: 6, label: 'طول الجنب', value: ''),
//         MeasurementField(id: 7, label: 'عرض الوسط', value: ''),
//         MeasurementField(id: 8, label: 'عرض الكم', value: ''),
//       ].obs;

//   final RxInt activeFieldId = 1.obs;

//   void updateMeasurement(int id, String value) {
//     final index = measurements.indexWhere((m) => m.id == id);
//     if (index != -1) {
//       measurements[index] = measurements[index].copyWith(value: value);
//       update();
//     }
//   }

//   void setActiveField(int id) {
//     activeFieldId.value = id;
//   }
// }

// class MeasurementsScreen extends StatefulWidget {
//   const MeasurementsScreen({super.key});

//   @override
//   State<MeasurementsScreen> createState() => _MeasurementsScreenState();
// }

// class _MeasurementsScreenState extends State<MeasurementsScreen> {
//   final MeasurementsController controller = MeasurementsController();
//   double scaleFactor = 1.0;
//   final double baseImageWidth = 500; // عرض الصورة الأصلية
//   final double baseImageHeight =
//       Get.context!.height * .8; // ارتفاع الصورة الأصلية

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: Column(
//           children: [
//             // Step Indicator

//             // Content
//             Expanded(child: _buildContent()),

//             // Footer Navigation
//           ],
//         ),
//       ),
//     );
//   }

//   PreferredSizeWidget _buildAppBar() {
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 0,
//       leading: IconButton(
//         icon: const Icon(Icons.arrow_forward, color: Colors.grey),
//         onPressed: () {},
//       ),
//       title: const Text(
//         'مقاس جديد',
//         style: TextStyle(
//           fontSize: 20,
//           fontWeight: FontWeight.bold,
//           color: Colors.black87,
//           fontFamily: 'Cairo',
//         ),
//       ),
//       actions: [
//         IconButton(
//           icon: Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey.shade300),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Icon(Icons.close, size: 20, color: Colors.grey),
//           ),
//           onPressed: () {},
//         ),
//       ],
//     );
//   }

//   Widget _buildStepIndicator() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Row(
//         children: [
//           Expanded(
//             child: Container(
//               height: 6,
//               decoration: BoxDecoration(
//                 color: const Color(0xFF4DB848),
//                 borderRadius: BorderRadius.circular(3),
//               ),
//             ),
//           ),
//           const SizedBox(width: 4),
//           Expanded(
//             child: Container(
//               height: 6,
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(3),
//               ),
//             ),
//           ),
//           const SizedBox(width: 4),
//           Expanded(
//             child: Container(
//               height: 6,
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(3),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildContent() {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         // حساب عامل التحجيم بناءً على حجم الشاشة
//         final availableHeight = constraints.maxHeight - 100;
//         scaleFactor = (availableHeight / baseImageHeight).clamp(0.5, 1.2);

//         final imageWidth = baseImageWidth * scaleFactor;
//         final imageHeight = baseImageHeight * scaleFactor;

//         return SingleChildScrollView(
//           child: Container(
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Measurements List (60% width)
//                 Expanded(
//                   flex: 6,
//                   child: Column(
//                     children:
//                         controller.measurements.map((field) {
//                           final isActive =
//                               controller.activeFieldId.value == field.id;

//                           return GestureDetector(
//                             onTap: () => controller.setActiveField(field.id),
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                 vertical: 20,
//                                 horizontal: 8,
//                               ),
//                               margin: const EdgeInsets.only(bottom: 1),
//                               decoration: BoxDecoration(
//                                 color:
//                                     isActive
//                                         ? const Color(0xFFF0FDF4)
//                                         : Colors.white,
//                                 border: Border(
//                                   bottom: BorderSide(
//                                     color: Colors.grey.shade100,
//                                     width: 1,
//                                   ),
//                                 ),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   // Label and Badge
//                                   Row(
//                                     children: [
//                                       Container(
//                                         width: 32,
//                                         height: 32,
//                                         decoration: BoxDecoration(
//                                           shape: BoxShape.circle,
//                                           color:
//                                               isActive
//                                                   ? const Color(0xFF4DB848)
//                                                   : Colors.white,
//                                           border: Border.all(
//                                             color:
//                                                 isActive
//                                                     ? const Color(0xFF4DB848)
//                                                     : Colors.grey.shade300,
//                                             width: 2,
//                                           ),
//                                           boxShadow: [
//                                             BoxShadow(
//                                               color: Colors.black.withOpacity(
//                                                 0.05,
//                                               ),
//                                               blurRadius: 2,
//                                               offset: const Offset(0, 1),
//                                             ),
//                                           ],
//                                         ),
//                                         child: Center(
//                                           child: Text(
//                                             field.id.toString(),
//                                             style: TextStyle(
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.bold,
//                                               color:
//                                                   isActive
//                                                       ? Colors.white
//                                                       : Colors.grey.shade800,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 12),
//                                       Text(
//                                         field.label,
//                                         style: TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold,
//                                           color:
//                                               isActive
//                                                   ? const Color(0xFF4DB848)
//                                                   : Colors.grey.shade700,
//                                         ),
//                                       ),
//                                     ],
//                                   ),

//                                   // Input Field
//                                   SizedBox(
//                                     width: 40,
//                                     child: TextField(
//                                       controller: TextEditingController(
//                                         text: field.value,
//                                       ),
//                                       onChanged:
//                                           (value) =>
//                                               controller.updateMeasurement(
//                                                 field.id,
//                                                 value,
//                                               ),
//                                       onTap:
//                                           () => controller.setActiveField(
//                                             field.id,
//                                           ),
//                                       keyboardType: TextInputType.number,
//                                       textAlign: TextAlign.left,
//                                       decoration: const InputDecoration(
//                                         hintText: '00',
//                                         hintStyle: TextStyle(
//                                           color: Color(0xFFD1D5DB),
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                         border: InputBorder.none,
//                                         contentPadding: EdgeInsets.zero,
//                                       ),
//                                       style: const TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.bold,
//                                         color: Colors.black87,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         }).toList(),
//                   ),
//                 ),

//                 // Thobe Image with Indicators (40% width - ثابت الحجم)
//                 Expanded(
//                   flex: 10,
//                   child: Container(
//                     // height: imageHeight, // ارتفاع ثابت بناءً على حجم الصورة
//                     child: Center(
//                       child: Obx(() => _buildThobeWithIndicators(.5)),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildThobeWithIndicators(double scale) {
//     return Container(
//       // width: 200,
//       height: Get.context!.height * .8,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           // صورة الثوب بحجم ثابت
//           Image.asset(
//             'assets/images/thobe2.png',
//             width: 500,
//             height: 550,
//             fit: BoxFit.cover,
//           ),

//           // رسم المؤشرات بناءً على القياس النشط
//           if (controller.activeFieldId.value > 0)
//             Positioned.fill(
//               child: CustomPaint(
//                 painter: _IndicatorPainter(
//                   activeMeasurementId: controller.activeFieldId.value,
//                   imageWidth: baseImageWidth * scale,
//                   imageHeight: baseImageHeight * scale,
//                   scale: 1,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFooter() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border(top: BorderSide(color: Colors.grey.shade200)),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.white,
//                 foregroundColor: const Color(0xFF244243),
//                 padding: const EdgeInsets.symmetric(vertical: 18),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   side: BorderSide(color: Colors.grey.shade300),
//                 ),
//                 elevation: 0,
//               ),
//               child: const Text(
//                 'السابق',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   fontFamily: 'Cairo',
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF244243),
//                 padding: const EdgeInsets.symmetric(vertical: 18),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 elevation: 2,
//               ),
//               child: const Text(
//                 'التالي',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   fontFamily: 'Cairo',
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _IndicatorPainter extends CustomPainter {
//   final int activeMeasurementId;
//   final double imageWidth;
//   final double imageHeight;
//   final double scale;

//   _IndicatorPainter({
//     required this.activeMeasurementId,
//     required this.imageWidth,
//     required this.imageHeight,
//     required this.scale,
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint =
//         Paint()
//           ..color = const Color(0xFF4DB848)
//           ..strokeWidth = 3 * scale
//           ..style = PaintingStyle.stroke;

//     final fillPaint =
//         Paint()
//           ..color = const Color(0xFF4DB848)
//           ..style = PaintingStyle.fill;

//     // إحداثيات ثابتة بناءً على الصورة الأصلية (400x800)
//     // تم تعديل هذه الإحداثيات لتكون في المكان الصحيح على الثوب
//     switch (activeMeasurementId) {
//       case 1: // الطول (من العنق إلى الأسفل)
//         final startX = imageWidth * 0.5; // منتصف الثوب
//         final startY = imageHeight * 0.39; // أعلى العنق
//         final endX = imageWidth * 0.5;
//         final endY = imageHeight * 1.7; // أسفل الثوب

//         _drawDashedLine(
//           canvas,
//           Offset(startX, startY),
//           Offset(endX, endY),
//           paint,
//           scale,
//         );
//         _drawLabel(
//           canvas,
//           Offset(startX, imageHeight * 0.55),
//           "الطول",
//           fillPaint,
//           scale,
//         );
//         break;

//       case 2: // عرض الصدر
//         final startX = imageWidth * 0.34; // تحت الإبط الأيسر
//         final startY = imageHeight * 0.38;
//         final endX = imageWidth * 0.64; // تحت الإبط الأيمن
//         final endY = imageHeight * 0.38;

//         _drawDashedLine(
//           canvas,
//           Offset(startX, startY),
//           Offset(endX, endY),
//           paint,
//           scale,
//         );
//         break;

//       case 3: // عرض الكتف
//         final startX = imageWidth * 0.18; // طرف الكتف الأيسر
//         final startY = imageHeight * 0.44;
//         final endX = imageWidth * 0.8; // طرف الكتف الأيمن
//         final endY = imageHeight * 0.44;

//         _drawDashedLine(
//           canvas,
//           Offset(startX, startY),
//           Offset(endX, endY),
//           paint,
//           scale,
//         );
//         break;

//       case 4: // طول الكم (من الكتف إلى الكف)
//         final startX = imageWidth * 0.7; // طرف الكتف الأيمن
//         final startY = imageHeight * 0.22;
//         final endX = imageWidth * 0.88; // طرف الكم الأيمن
//         final endY = imageHeight * 0.5; // منتصف الكم

//         _drawDashedLine(
//           canvas,
//           Offset(startX, startY),
//           Offset(endX, endY),
//           paint,
//           scale,
//         );
//         break;

//       case 5: // دوران الرقبة
//         final centerX = imageWidth * 0.5;
//         final centerY = imageHeight * 0.11;
//         final radiusX = imageWidth * 0.08;
//         final radiusY = imageHeight * 0.02;

//         _drawEllipse(
//           canvas,
//           Offset(centerX, centerY),
//           radiusX,
//           radiusY,
//           paint,
//           scale,
//         );
//         break;

//       case 6: // طول الجنب
//         final startX = imageWidth * 0.38; // تحت الإبط
//         final startY = imageHeight * 0.39;
//         final endX = imageWidth * 0.38;
//         final endY = imageHeight * 0.96; // أسفل الثوب

//         _drawDashedLine(
//           canvas,
//           Offset(startX, startY),
//           Offset(endX, endY),
//           paint,
//           scale,
//         );
//         break;

//       case 7: // عرض الوسط
//         final startX = imageWidth * 0.4; // الجانب الأيسر عند الوسط
//         final startY = imageHeight * 0.6;
//         final endX = imageWidth * 0.6; // الجانب الأيمن عند الوسط
//         final endY = imageHeight * 0.6;

//         _drawDashedLine(
//           canvas,
//           Offset(startX, startY),
//           Offset(endX, endY),
//           paint,
//           scale,
//         );
//         break;

//       case 8: // عرض الكم
//         final startX = imageWidth * 0.88; // بداية الكم
//         final startY = imageHeight * 0.5;
//         final endX = imageWidth * 0.96; // نهاية الكم
//         final endY = imageHeight * 0.5;

//         _drawDashedLine(
//           canvas,
//           Offset(startX, startY),
//           Offset(endX, endY),
//           paint,
//           scale,
//         );
//         break;
//     }
//   }

//   void _drawDashedLine(
//     Canvas canvas,
//     Offset start,
//     Offset end,
//     Paint paint,
//     double scale,
//   ) {
//     final dashWidth = 6.0 * scale;
//     final dashSpace = 6.0 * scale;
//     final distance = (end - start).distance;
//     final steps = distance ~/ (dashWidth + dashSpace);

//     for (int i = 0; i <= steps; i++) {
//       final t1 = i * (dashWidth + dashSpace) / distance;
//       final t2 = (i * (dashWidth + dashSpace) + dashWidth) / distance;

//       if (t2 > 1) break;

//       final p1 = start + (end - start) * t1;
//       final p2 = start + (end - start) * t2;

//       canvas.drawLine(p1, p2, paint);
//     }

//     // Draw circles at ends (green dots)
//     paint.style = PaintingStyle.fill;
//     canvas.drawCircle(start, 3 * scale, paint);
//     canvas.drawCircle(end, 3 * scale, paint);
//     paint.style = PaintingStyle.stroke;
//   }

//   void _drawEllipse(
//     Canvas canvas,
//     Offset center,
//     double radiusX,
//     double radiusY,
//     Paint paint,
//     double scale,
//   ) {
//     const dashCount = 24;
//     for (int i = 0; i < dashCount; i += 2) {
//       final startAngle = 2 * 3.14159 * i / dashCount;
//       final endAngle = 2 * 3.14159 * (i + 1) / dashCount;

//       final startX = center.dx + radiusX * _cos(startAngle);
//       final startY = center.dy + radiusY * _sin(startAngle);
//       final endX = center.dx + radiusX * _cos(endAngle);
//       final endY = center.dy + radiusY * _sin(endAngle);

//       canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint);
//     }
//   }

//   void _drawLabel(
//     Canvas canvas,
//     Offset position,
//     String text,
//     Paint fillPaint,
//     double scale,
//   ) {
//     final textPainter = TextPainter(
//       text: TextSpan(
//         text: text,
//         style: TextStyle(
//           color: Colors.white,
//           fontSize: 12 * scale,
//           fontWeight: FontWeight.bold,
//           fontFamily: 'Cairo',
//         ),
//       ),
//       textDirection: TextDirection.rtl,
//     );

//     textPainter.layout();
//     final textOffset = Offset(
//       position.dx - textPainter.width / 2,
//       position.dy - textPainter.height / 2,
//     );

//     // Draw background rectangle
//     final rect = RRect.fromRectAndRadius(
//       Rect.fromCenter(
//         center: position,
//         width: textPainter.width + 20 * scale,
//         height: textPainter.height + 12 * scale,
//       ),
//       Radius.circular(6 * scale),
//     );

//     canvas.drawRRect(rect, fillPaint);
//     textPainter.paint(canvas, textOffset);
//   }

//   double _cos(double angle) => cos(angle);
//   double _sin(double angle) => sin(angle);

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }

// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/features/sale/domain/entities/measurement_item.dart';
// // import 'package:tailoring/src/features/sale/presentation/getX/measurements_controller.dart';

// // class MeasurementsPage extends StatelessWidget {
// //   MeasurementsPage({super.key});

// //   final ctrl = Get.put(MeasurementsController());

// //   @override
// //   Widget build(BuildContext context) {
// //     return Row(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         /// ======================
// //         /// حقول الإدخال (60%)
// //         /// ======================
// //         Expanded(
// //           flex: 6,
// //           child: ListView.builder(
// //             itemCount: measurementFields.length,
// //             itemBuilder: (context, index) {
// //               final field = measurementFields[index];

// //               return Obx(() {
// //                 final isActive = ctrl.activeFieldId.value == field.id;

// //                 return GestureDetector(
// //                   onTap: () => ctrl.setActive(field.id),
// //                   child: Container(
// //                     margin: const EdgeInsets.symmetric(vertical: 6),
// //                     padding: const EdgeInsets.symmetric(
// //                       horizontal: 12,
// //                       vertical: 14,
// //                     ),
// //                     decoration: BoxDecoration(
// //                       color:
// //                           isActive
// //                               ? const Color(0xFF4DB848).withOpacity(0.08)
// //                               : Colors.transparent,
// //                       borderRadius: BorderRadius.circular(12),
// //                       border: Border.all(
// //                         color:
// //                             isActive
// //                                 ? const Color(0xFF4DB848)
// //                                 : Colors.grey.shade200,
// //                       ),
// //                     ),
// //                     child: Row(
// //                       children: [
// //                         /// الرقم الدائري
// //                         Container(
// //                           width: 28,
// //                           height: 28,
// //                           decoration: BoxDecoration(
// //                             shape: BoxShape.circle,
// //                             color:
// //                                 isActive
// //                                     ? const Color(0xFF4DB848)
// //                                     : Colors.white,
// //                             border: Border.all(
// //                               color:
// //                                   isActive
// //                                       ? const Color(0xFF4DB848)
// //                                       : Colors.grey.shade300,
// //                             ),
// //                           ),
// //                           child: Center(
// //                             child: Text(
// //                               field.id.toString(),
// //                               style: TextStyle(
// //                                 fontWeight: FontWeight.bold,
// //                                 color: isActive ? Colors.white : Colors.black87,
// //                               ),
// //                             ),
// //                           ),
// //                         ),

// //                         const SizedBox(width: 10),

// //                         /// اسم الحقل
// //                         Expanded(
// //                           child: Text(
// //                             field.label,
// //                             style: TextStyle(
// //                               fontSize: 14,
// //                               fontWeight: FontWeight.bold,
// //                               color:
// //                                   isActive
// //                                       ? const Color(0xFF4DB848)
// //                                       : Colors.black87,
// //                             ),
// //                           ),
// //                         ),

// //                         /// حقل الإدخال
// //                         SizedBox(
// //                           width: 50,
// //                           child: TextField(
// //                             controller: ctrl.measurements[field.id],
// //                             keyboardType: TextInputType.number,
// //                             textAlign: TextAlign.center,
// //                             onTap: () => ctrl.setActive(field.id),
// //                             decoration: const InputDecoration(
// //                               hintText: '00',
// //                               border: InputBorder.none,
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 );
// //               });
// //             },
// //           ),
// //         ),

// //         /// ======================
// //         /// صورة الثوب (40%)
// //         /// ======================
// //         Expanded(
// //           flex: 5,
// //           child: Obx(() {
// //             return SizedBox(
// //               height: 300,
// //               child: ThobeImageVisual(
// //                 activeMeasurementId: ctrl.activeFieldId.value,
// //               ),
// //             );
// //           }),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class ThobeImageVisual extends StatelessWidget {
// //   final int? activeMeasurementId;

// //   const ThobeImageVisual({super.key, this.activeMeasurementId});

// //   @override
// //   Widget build(BuildContext context) {
// //     return LayoutBuilder(
// //       builder: (context, constraints) {
// //         final width = constraints.maxWidth;
// //         final height = constraints.maxHeight;

// //         return Stack(
// //           children: [
// //             /// صورة الثوب
// //             Image.asset(
// //               'assets/images/thobe2.png',
// //               width: width,
// //               height: height,
// //               fit: BoxFit.contain,
// //             ),

// //             /// خطوط القياس
// //             ...thobeMeasurements.where((m) => m.id == activeMeasurementId).map((
// //               m,
// //             ) {
// //               final x1 = m.x1 * width;
// //               final y1 = m.y1 * height;
// //               final x2 = m.x2 * width;
// //               final y2 = m.y2 * height;

// //               return Positioned(
// //                 left: 0,
// //                 top: 0,
// //                 child: CustomPaint(
// //                   size: Size(width, height),
// //                   painter: _MeasurementLinePainter(
// //                     start: Offset(x1, y1),
// //                     end: Offset(x2, y2),
// //                     label: m.label,
// //                   ),
// //                 ),
// //               );
// //             }),
// //           ],
// //         );
// //       },
// //     );
// //   }
// // }

// // class _MeasurementLinePainter extends CustomPainter {
// //   final Offset start;
// //   final Offset end;
// //   final String label;

// //   _MeasurementLinePainter({
// //     required this.start,
// //     required this.end,
// //     required this.label,
// //   });

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final paint =
// //         Paint()
// //           ..color = const Color(0xFF4DB848)
// //           ..strokeWidth = 3
// //           ..style = PaintingStyle.stroke;

// //     /// خط متقطع
// //     const dashWidth = 6;
// //     const dashSpace = 6;
// //     double distance = (end - start).distance;
// //     final direction = (end - start) / distance;

// //     double current = 0;
// //     while (current < distance) {
// //       final p1 = start + direction * current;
// //       final p2 = start + direction * (current + dashWidth);
// //       canvas.drawLine(p1, p2, paint);
// //       current += dashWidth + dashSpace;
// //     }

// //     /// نقاط البداية والنهاية
// //     canvas.drawCircle(start, 4, paint..style = PaintingStyle.fill);
// //     canvas.drawCircle(end, 4, paint);

// //     /// النص (في المنتصف)
// //     final mid = Offset((start.dx + end.dx) / 2, (start.dy + end.dy) / 2);

// //     final textPainter = TextPainter(
// //       text: TextSpan(
// //         text: label,
// //         style: const TextStyle(
// //           color: Colors.white,
// //           fontSize: 12,
// //           fontWeight: FontWeight.bold,
// //         ),
// //       ),
// //       textDirection: TextDirection.rtl,
// //     )..layout();

// //     final bgRect = Rect.fromCenter(
// //       center: mid,
// //       width: textPainter.width + 12,
// //       height: textPainter.height + 6,
// //     );

// //     canvas.drawRRect(
// //       RRect.fromRectAndRadius(bgRect, const Radius.circular(6)),
// //       Paint()..color = const Color(0xFF4DB848),
// //     );

// //     textPainter.paint(
// //       canvas,
// //       Offset(mid.dx - textPainter.width / 2, mid.dy - textPainter.height / 2),
// //     );
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// // }



// // // import 'dart:math';

// // // import 'package:flutter/material.dart';

// // // import 'package:flutter/material.dart';
// // // import 'package:get/get.dart';

// // // class MeasurementField {
// // //   final int id;
// // //   final String label;
// // //   final String value;

// // //   MeasurementField({
// // //     required this.id,
// // //     required this.label,
// // //     required this.value,
// // //   });

// // //   MeasurementField copyWith({String? value}) {
// // //     return MeasurementField(id: id, label: label, value: value ?? this.value);
// // //   }
// // // }

// // // class MeasurementsController extends GetxController {
// // //   final RxList<MeasurementField> measurements =
// // //       <MeasurementField>[
// // //         MeasurementField(id: 1, label: 'الطول', value: ''),
// // //         MeasurementField(id: 2, label: 'عرض الصدر', value: ''),
// // //         MeasurementField(id: 3, label: 'عرض الكتف', value: ''),
// // //         MeasurementField(id: 4, label: 'طول الكم', value: ''),
// // //         MeasurementField(id: 5, label: 'دوران الرقبة', value: ''),
// // //         MeasurementField(id: 6, label: 'طول الجنب', value: ''),
// // //         MeasurementField(id: 7, label: 'عرض الوسط', value: ''),
// // //         MeasurementField(id: 8, label: 'عرض الكم', value: ''),
// // //       ].obs;

// // //   final RxInt activeFieldId = 1.obs;

// // //   void updateMeasurement(int id, String value) {
// // //     final index = measurements.indexWhere((m) => m.id == id);
// // //     if (index != -1) {
// // //       measurements[index] = measurements[index].copyWith(value: value);
// // //       update();
// // //     }
// // //   }

// // //   void setActiveField(int id) {
// // //     activeFieldId.value = id;
// // //   }
// // // }

// // // class MeasurementsScreen extends StatelessWidget {
// // //   const MeasurementsScreen({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return GetBuilder<MeasurementsController>(
// // //       init: MeasurementsController(),
// // //       builder: (controller) {
// // //         return Directionality(
// // //           textDirection: TextDirection.rtl,
// // //           child: Scaffold(
// // //             backgroundColor: Colors.white,

// // //             body: Column(
// // //               children: [
// // //                 // Step Indicator
// // //                 // _buildStepIndicator(),

// // //                 // Content
// // //                 Expanded(child: _buildContent(controller)),

// // //                 // Footer Navigation
// // //                 // _buildFooter(),
// // //               ],
// // //             ),
// // //           ),
// // //         );
// // //       },
// // //     );
// // //   }

// // //   Widget _buildStepIndicator() {
// // //     return Container(
// // //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// // //       child: Row(
// // //         children: [
// // //           Expanded(
// // //             child: Container(
// // //               height: 6,
// // //               decoration: BoxDecoration(
// // //                 color: const Color(0xFF4DB848),
// // //                 borderRadius: BorderRadius.circular(3),
// // //               ),
// // //             ),
// // //           ),
// // //           const SizedBox(width: 4),
// // //           Expanded(
// // //             child: Container(
// // //               height: 6,
// // //               decoration: BoxDecoration(
// // //                 color: Colors.grey.shade200,
// // //                 borderRadius: BorderRadius.circular(3),
// // //               ),
// // //             ),
// // //           ),
// // //           const SizedBox(width: 4),
// // //           Expanded(
// // //             child: Container(
// // //               height: 6,
// // //               decoration: BoxDecoration(
// // //                 color: Colors.grey.shade200,
// // //                 borderRadius: BorderRadius.circular(3),
// // //               ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildContent(MeasurementsController controller) {
// // //     return SingleChildScrollView(
// // //       child: Container(
// // //         padding: const EdgeInsets.all(16),
// // //         child: Row(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //             // Measurements List (60% width)
// // //             Expanded(
// // //               flex: 6,
// // //               child: Column(
// // //                 children:
// // //                     controller.measurements.map((field) {
// // //                       final isActive =
// // //                           controller.activeFieldId.value == field.id;

// // //                       return GestureDetector(
// // //                         onTap: () => controller.setActiveField(field.id),
// // //                         child: Container(
// // //                           padding: const EdgeInsets.symmetric(
// // //                             vertical: 16,
// // //                             horizontal: 8,
// // //                           ),
// // //                           margin: const EdgeInsets.only(bottom: 1),
// // //                           decoration: BoxDecoration(
// // //                             color:
// // //                                 isActive
// // //                                     ? const Color(0xFFF0FDF4)
// // //                                     : Colors.white,
// // //                             border: Border(
// // //                               bottom: BorderSide(
// // //                                 color: Colors.grey.shade100,
// // //                                 width: 1,
// // //                               ),
// // //                             ),
// // //                           ),
// // //                           child: Row(
// // //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //                             children: [
// // //                               // Label and Badge
// // //                               Row(
// // //                                 children: [
// // //                                   Container(
// // //                                     width: 28,
// // //                                     height: 28,
// // //                                     decoration: BoxDecoration(
// // //                                       shape: BoxShape.circle,
// // //                                       color:
// // //                                           isActive
// // //                                               ? const Color(0xFF4DB848)
// // //                                               : Colors.white,
// // //                                       border: Border.all(
// // //                                         color:
// // //                                             isActive
// // //                                                 ? const Color(0xFF4DB848)
// // //                                                 : Colors.grey.shade300,
// // //                                         width: 1.5,
// // //                                       ),
// // //                                       boxShadow: [
// // //                                         BoxShadow(
// // //                                           color: Colors.black.withOpacity(0.05),
// // //                                           blurRadius: 2,
// // //                                           offset: const Offset(0, 1),
// // //                                         ),
// // //                                       ],
// // //                                     ),
// // //                                     child: Center(
// // //                                       child: Text(
// // //                                         field.id.toString(),
// // //                                         style: TextStyle(
// // //                                           fontSize: 12,
// // //                                           fontWeight: FontWeight.bold,
// // //                                           color:
// // //                                               isActive
// // //                                                   ? Colors.white
// // //                                                   : Colors.grey.shade800,
// // //                                         ),
// // //                                       ),
// // //                                     ),
// // //                                   ),
// // //                                   const SizedBox(width: 8),
// // //                                   Text(
// // //                                     field.label,
// // //                                     style: TextStyle(
// // //                                       fontSize: 14,
// // //                                       fontWeight: FontWeight.bold,
// // //                                       color:
// // //                                           isActive
// // //                                               ? const Color(0xFF4DB848)
// // //                                               : Colors.grey.shade700,
// // //                                     ),
// // //                                   ),
// // //                                 ],
// // //                               ),

// // //                               // Input Field
// // //                               SizedBox(
// // //                                 width: 40,
// // //                                 child: TextField(
// // //                                   controller: TextEditingController(
// // //                                     text: field.value,
// // //                                   ),
// // //                                   onChanged:
// // //                                       (value) => controller.updateMeasurement(
// // //                                         field.id,
// // //                                         value,
// // //                                       ),
// // //                                   onTap:
// // //                                       () => controller.setActiveField(field.id),
// // //                                   keyboardType: TextInputType.number,
// // //                                   textAlign: TextAlign.left,
// // //                                   decoration: const InputDecoration(
// // //                                     hintText: '00',
// // //                                     hintStyle: TextStyle(
// // //                                       color: Color(0xFFD1D5DB),
// // //                                       fontSize: 16,
// // //                                       fontWeight: FontWeight.bold,
// // //                                     ),
// // //                                     border: InputBorder.none,
// // //                                     contentPadding: EdgeInsets.zero,
// // //                                   ),
// // //                                   style: const TextStyle(
// // //                                     fontSize: 16,
// // //                                     fontWeight: FontWeight.bold,
// // //                                     color: Colors.black87,
// // //                                   ),
// // //                                 ),
// // //                               ),
// // //                             ],
// // //                           ),
// // //                         ),
// // //                       );
// // //                     }).toList(),
// // //               ),
// // //             ),

// // //             // Thobe Visual (40% width)
// // //             Expanded(
// // //               flex: 4,
// // //               child: Container(
// // //                 height: 600,
// // //                 padding: const EdgeInsets.only(right: 8),
// // //                 child: Center(
// // //                   child: SizedBox(
// // //                     width: 180,
// // //                     child: FittedBox(
// // //                       fit: BoxFit.contain,
// // //                       child: Obx(
// // //                         () => ThobeVisual(
// // //                           activeMeasurementId: controller.activeFieldId.value,
// // //                         ),
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildFooter() {
// // //     return Container(
// // //       padding: const EdgeInsets.all(16),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         border: Border(top: BorderSide(color: Colors.grey.shade200)),
// // //       ),
// // //       child: Row(
// // //         children: [
// // //           Expanded(
// // //             child: ElevatedButton(
// // //               onPressed: () {},
// // //               style: ElevatedButton.styleFrom(
// // //                 backgroundColor: Colors.white,
// // //                 foregroundColor: const Color(0xFF244243),
// // //                 padding: const EdgeInsets.symmetric(vertical: 16),
// // //                 shape: RoundedRectangleBorder(
// // //                   borderRadius: BorderRadius.circular(12),
// // //                   side: BorderSide(color: Colors.grey.shade300),
// // //                 ),
// // //                 elevation: 0,
// // //               ),
// // //               child: const Text(
// // //                 'السابق',
// // //                 style: TextStyle(
// // //                   fontSize: 16,
// // //                   fontWeight: FontWeight.bold,
// // //                   fontFamily: 'Cairo',
// // //                 ),
// // //               ),
// // //             ),
// // //           ),
// // //           const SizedBox(width: 12),
// // //           Expanded(
// // //             child: ElevatedButton(
// // //               onPressed: () {},
// // //               style: ElevatedButton.styleFrom(
// // //                 backgroundColor: const Color(0xFF244243),
// // //                 padding: const EdgeInsets.symmetric(vertical: 16),
// // //                 shape: RoundedRectangleBorder(
// // //                   borderRadius: BorderRadius.circular(12),
// // //                 ),
// // //                 elevation: 2,
// // //               ),
// // //               child: const Text(
// // //                 'التالي',
// // //                 style: TextStyle(
// // //                   fontSize: 16,
// // //                   fontWeight: FontWeight.bold,
// // //                   fontFamily: 'Cairo',
// // //                   color: Colors.white,
// // //                 ),
// // //               ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class ThobeVisual extends StatelessWidget {
// // //   final int? activeMeasurementId;

// // //   const ThobeVisual({super.key, this.activeMeasurementId});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return CustomPaint(
// // //       size: const Size(400, 800),
// // //       painter: _ThobePainter(activeMeasurementId: activeMeasurementId),
// // //     );
// // //   }
// // // }

// // // class _ThobePainter extends CustomPainter {
// // //   final int? activeMeasurementId;

// // //   _ThobePainter({this.activeMeasurementId});

// // //   @override
// // //   void paint(Canvas canvas, Size size) {
// // //     final paint = Paint();
// // //     final centerX = size.width / 2;

// // //     // Draw main thobe body
// // //     _drawMainBody(canvas, size, paint);

// // //     // Draw details
// // //     _drawDetails(canvas, size, paint);

// // //     // Draw measurement indicators if any
// // //     if (activeMeasurementId != null) {
// // //       _drawMeasurementIndicator(canvas, size, paint);
// // //     }
// // //   }

// // //   void _drawMainBody(Canvas canvas, Size size, Paint paint) {
// // //     final path = Path();
// // //     path.moveTo(120, 160);
// // //     path.cubicTo(120, 160, 100, 250, 95, 380);
// // //     path.cubicTo(95, 380, 95, 400, 115, 400);
// // //     path.lineTo(130, 400);
// // //     path.lineTo(140, 300);
// // //     path.cubicTo(140, 300, 145, 600, 140, 780);
// // //     path.lineTo(260, 780);
// // //     path.cubicTo(255, 600, 260, 300, 260, 300);
// // //     path.lineTo(270, 400);
// // //     path.lineTo(285, 400);
// // //     path.cubicTo(305, 400, 305, 380, 305, 380);
// // //     path.cubicTo(300, 250, 280, 160, 280, 160);
// // //     path.lineTo(240, 100);
// // //     path.lineTo(160, 100);
// // //     path.lineTo(120, 160);
// // //     path.close();

// // //     paint.color = const Color(0xFFF5F7FA);
// // //     paint.style = PaintingStyle.fill;
// // //     canvas.drawPath(path, paint);

// // //     // Add shadow
// // //     paint.color = Colors.black.withOpacity(0.1);
// // //     paint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
// // //     canvas.drawPath(path, paint);

// // //     // Reset paint
// // //     paint.maskFilter = null;
// // //   }

// // //   void _drawDetails(Canvas canvas, Size size, Paint paint) {
// // //     // Draw sleeves detail
// // //     paint.color = const Color(0xFFE2E8F0);
// // //     paint.strokeWidth = 1;
// // //     canvas.drawLine(const Offset(140, 300), const Offset(135, 180), paint);
// // //     canvas.drawLine(const Offset(260, 300), const Offset(265, 180), paint);

// // //     // Draw center placket
// // //     paint.color = const Color(0xFFF8FAFC);
// // //     paint.style = PaintingStyle.fill;
// // //     canvas.drawRRect(
// // //       RRect.fromRectAndRadius(
// // //         const Rect.fromLTWH(185, 100, 30, 280),
// // //         const Radius.circular(2),
// // //       ),
// // //       paint,
// // //     );

// // //     paint.color = const Color(0xFFE2E8F0);
// // //     paint.style = PaintingStyle.stroke;
// // //     paint.strokeWidth = 1;
// // //     canvas.drawRRect(
// // //       RRect.fromRectAndRadius(
// // //         const Rect.fromLTWH(185, 100, 30, 280),
// // //         const Radius.circular(2),
// // //       ),
// // //       paint,
// // //     );

// // //     // Draw collar
// // //     final collarPath = Path();
// // //     collarPath.moveTo(160, 100);
// // //     collarPath.lineTo(165, 75);
// // //     collarPath.cubicTo(165, 75, 200, 80, 235, 75);
// // //     collarPath.lineTo(240, 100);

// // //     paint.color = const Color(0xFFF1F5F9);
// // //     paint.style = PaintingStyle.fill;
// // //     canvas.drawPath(collarPath, paint);

// // //     paint.color = const Color(0xFFE2E8F0);
// // //     paint.style = PaintingStyle.stroke;
// // //     canvas.drawPath(collarPath, paint);

// // //     // Draw button
// // //     paint.color = const Color(0xFF334155);
// // //     paint.style = PaintingStyle.fill;
// // //     canvas.drawCircle(const Offset(200, 90), 4, paint);

// // //     // Draw cuffs
// // //     paint.color = const Color(0xFFF1F5F9);
// // //     paint.style = PaintingStyle.fill;
// // //     canvas.drawRRect(
// // //       RRect.fromRectAndRadius(
// // //         const Rect.fromLTWH(95, 380, 35, 20),
// // //         const Radius.circular(2),
// // //       ),
// // //       paint,
// // //     );

// // //     canvas.drawRRect(
// // //       RRect.fromRectAndRadius(
// // //         const Rect.fromLTWH(270, 380, 35, 20),
// // //         const Radius.circular(2),
// // //       ),
// // //       paint,
// // //     );

// // //     paint.color = const Color(0xFFE2E8F0);
// // //     paint.style = PaintingStyle.stroke;
// // //     canvas.drawRRect(
// // //       RRect.fromRectAndRadius(
// // //         const Rect.fromLTWH(95, 380, 35, 20),
// // //         const Radius.circular(2),
// // //       ),
// // //       paint,
// // //     );

// // //     canvas.drawRRect(
// // //       RRect.fromRectAndRadius(
// // //         const Rect.fromLTWH(270, 380, 35, 20),
// // //         const Radius.circular(2),
// // //       ),
// // //       paint,
// // //     );
// // //   }

// // //   void _drawMeasurementIndicator(Canvas canvas, Size size, Paint paint) {
// // //     paint.color = const Color(0xFF4DB848);
// // //     paint.strokeWidth = 3;
// // //     paint.style = PaintingStyle.stroke;

// // //     switch (activeMeasurementId) {
// // //       case 1: // الطول
// // //         _drawDashedLine(
// // //           canvas,
// // //           const Offset(200, 110),
// // //           const Offset(200, 770),
// // //           paint,
// // //         );
// // //         _drawLabel(canvas, const Offset(200, 436), "الطول");
// // //         break;
// // //       case 2: // عرض الصدر
// // //         _drawDashedLine(
// // //           canvas,
// // //           const Offset(145, 310),
// // //           const Offset(255, 310),
// // //           paint,
// // //         );
// // //         break;
// // //       case 3: // عرض الكتف
// // //         _drawDashedLine(
// // //           canvas,
// // //           const Offset(120, 160),
// // //           const Offset(280, 160),
// // //           paint,
// // //         );
// // //         break;
// // //       case 4: // طول الكم
// // //         _drawDashedLine(
// // //           canvas,
// // //           const Offset(280, 160),
// // //           const Offset(305, 380),
// // //           paint,
// // //         );
// // //         break;
// // //       case 5: // دوران الرقبة
// // //         _drawEllipse(canvas, const Offset(200, 90), 35, 12, paint);
// // //         break;
// // //       case 6: // طول الجنب
// // //         _drawDashedLine(
// // //           canvas,
// // //           const Offset(135, 300),
// // //           const Offset(135, 770),
// // //           paint,
// // //         );
// // //         break;
// // //       case 7: // عرض الوسط
// // //         _drawDashedLine(
// // //           canvas,
// // //           const Offset(142, 460),
// // //           const Offset(258, 460),
// // //           paint,
// // //         );
// // //         break;
// // //       case 8: // عرض الكم
// // //         _drawDashedLine(
// // //           canvas,
// // //           const Offset(270, 390),
// // //           const Offset(305, 390),
// // //           paint,
// // //         );
// // //         break;
// // //     }
// // //   }

// // //   void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
// // //     const dashWidth = 6.0;
// // //     const dashSpace = 6.0;
// // //     final distance = (end - start).distance;
// // //     final steps = distance ~/ (dashWidth + dashSpace);

// // //     for (int i = 0; i <= steps; i++) {
// // //       final t1 = i * (dashWidth + dashSpace) / distance;
// // //       final t2 = (i * (dashWidth + dashSpace) + dashWidth) / distance;

// // //       if (t2 > 1) break;

// // //       final p1 = start + (end - start) * t1;
// // //       final p2 = start + (end - start) * t2;

// // //       canvas.drawLine(p1, p2, paint);
// // //     }

// // //     // Draw arrows (circles at ends)
// // //     paint.style = PaintingStyle.fill;
// // //     canvas.drawCircle(start, 2, paint);
// // //     canvas.drawCircle(end, 2, paint);
// // //   }

// // //   void _drawEllipse(
// // //     Canvas canvas,
// // //     Offset center,
// // //     double radiusX,
// // //     double radiusY,
// // //     Paint paint,
// // //   ) {
// // //     final rect = Rect.fromCircle(center: center, radius: 1).inflate(radiusX);

// // //     final dashPath = Path();
// // //     const dashCount = 20;
// // //     for (int i = 0; i < dashCount; i++) {
// // //       final angle = 2 * 3.14159 * i / dashCount;
// // //       final x = center.dx + radiusX * cos(angle);
// // //       final y = center.dy + radiusY * sin(angle);

// // //       if (i.isEven) {
// // //         dashPath.moveTo(x, y);
// // //       } else {
// // //         dashPath.lineTo(x, y);
// // //       }
// // //     }
// // //     dashPath.close();

// // //     canvas.drawPath(dashPath, paint);
// // //   }

// // //   void _drawLabel(Canvas canvas, Offset position, String text) {
// // //     final textPainter = TextPainter(
// // //       text: TextSpan(
// // //         text: text,
// // //         style: const TextStyle(
// // //           color: Colors.white,
// // //           fontSize: 14,
// // //           fontWeight: FontWeight.bold,
// // //           fontFamily: 'Cairo',
// // //         ),
// // //       ),
// // //       textDirection: TextDirection.rtl,
// // //     );

// // //     textPainter.layout();
// // //     final textOffset = Offset(
// // //       position.dx - textPainter.width / 2,
// // //       position.dy - textPainter.height / 2,
// // //     );

// // //     // Draw background
// // //     final paint =
// // //         Paint()
// // //           ..color = const Color(0xFF4DB848)
// // //           ..style = PaintingStyle.fill;

// // //     canvas.drawRRect(
// // //       RRect.fromRectAndRadius(
// // //         Rect.fromCenter(
// // //           center: position,
// // //           width: textPainter.width + 16,
// // //           height: textPainter.height + 8,
// // //         ),
// // //         const Radius.circular(4),
// // //       ),
// // //       paint,
// // //     );

// // //     textPainter.paint(canvas, textOffset);
// // //   }

// // //   @override
// // //   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// // // }





// // // // import 'package:flutter/material.dart';
// // // // import 'package:get/get.dart';
// // // // import 'package:tailoring/src/features/sale/presentation/getX/measurements_controller.dart';

// // // // const double rowHeight = 64;
// // // // const double imageHeight = rowHeight * 8;



// // // // class CustomerMeasurementsView extends StatelessWidget {
// // // //   const CustomerMeasurementsView({super.key});

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return GetBuilder<MeasurementsController>(
// // // //       init: MeasurementsController(),
// // // //       builder: (ctrl) {
// // // //         return SingleChildScrollView(
// // // //           child: Padding(
// // // //             padding: const EdgeInsets.all(16),
// // // //             child: Row(
// // // //               crossAxisAlignment: CrossAxisAlignment.start,
// // // //               children: [

// // // //                 /// 1️⃣ الحقول
// // // //                 SizedBox(
// // // //                   width: 160,
// // // //                   child: Column(
// // // //                     children: ctrl.items.map((item) {
// // // //                       return SizedBox(
// // // //                         height: rowHeight,
// // // //                         child: Column(
// // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // //                           children: [
// // // //                             Text(item.label,
// // // //                                 style: const TextStyle(fontSize: 13)),
// // // //                             const SizedBox(height: 6),
// // // //                             TextField(
// // // //                               keyboardType: TextInputType.number,
// // // //                               onChanged: (v) =>
// // // //                                   ctrl.updateValue(item.key, v),
// // // //                               decoration: InputDecoration(
// // // //                                 hintText: '00',
// // // //                                 isDense: true,
// // // //                                 contentPadding: const EdgeInsets.symmetric(
// // // //                                     horizontal: 10, vertical: 8),
// // // //                                 border: OutlineInputBorder(
// // // //                                   borderRadius: BorderRadius.circular(8),
// // // //                                 ),
// // // //                               ),
// // // //                             ),
// // // //                           ],
// // // //                         ),
// // // //                       );
// // // //                     }).toList(),
// // // //                   ),
// // // //                 ),

// // // //                 /// 2️⃣ الأرقام
// // // //                 SizedBox(
// // // //                   width: 50,
// // // //                   child: Column(
// // // //                     children: ctrl.items.map((item) {
// // // //                       return SizedBox(
// // // //                         height: rowHeight,
// // // //                         child: Center(
// // // //                           child: Container(
// // // //                             width: 30,
// // // //                             height: 30,
// // // //                             decoration: BoxDecoration(
// // // //                               shape: BoxShape.circle,
// // // //                               border: Border.all(color: Colors.grey),
// // // //                             ),
// // // //                             alignment: Alignment.center,
// // // //                             child: Text(item.order.toString()),
// // // //                           ),
// // // //                         ),
// // // //                       );
// // // //                     }).toList(),
// // // //                   ),
// // // //                 ),

// // // //                 /// 3️⃣ الصورة + الخطوط (نفس الشبكة)
// // // //                 SizedBox(
// // // //                   width: 180,
// // // //                   height: imageHeight,
// // // //                   child: Stack(
// // // //                     children: [
// // // //                       Positioned.fill(
// // // //                         child: Image.asset(
// // // //                           'assets/images/thobe2.png',
// // // //                           fit: BoxFit.contain,
// // // //                         ),
// // // //                       ),

// // // //                       ...List.generate(ctrl.items.length, (index) {
// // // //                         return Positioned(
// // // //                           top: rowHeight * index + rowHeight / 2,
// // // //                           left: 0,
// // // //                           child: Container(
// // // //                             width: 60,
// // // //                             height: 1,
// // // //                             color: Colors.grey,
// // // //                           ),
// // // //                         );
// // // //                       }),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //           ),
// // // //         );
// // // //       },
// // // //     );
// // // //   }
// // // // }
