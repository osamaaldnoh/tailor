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
