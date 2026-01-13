import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';

class BuildOrderInfoWidget extends StatelessWidget {
  const BuildOrderInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategorySelectionController>(
      builder: (ctrl) {
        // البحث عن القماش المحدد
        final fabric = ctrl.fabrics.firstWhere(
          (f) => f['value'] == ctrl.selectedFabric.value,
          orElse: () => ctrl.fabrics.first,
        );

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'معلومات الطلب',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // عرض القماش المحدد
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A4C8B),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            fabric['name']! as String,
                            style: const TextStyle(fontSize: 16),
                          ),
                          Text(
                            '${fabric['price']} ر.س',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          fabric['unit']! as String,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // حقول معلومات الطلب
              const Text(
                'معلومات العميل',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),

              // حقول إدخال البيانات
              ...ctrl.orderInfoFields.map((field) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: field['label']! as String,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: (value) {
                      ctrl.updateOrderInfo(field['key']! as String, value);
                    },
                  ),
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }
}
