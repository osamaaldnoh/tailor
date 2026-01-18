import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';

class OrderConfirmationWidget extends StatelessWidget {
  const OrderConfirmationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrderController>(
      builder: (ctrl) {
        final selectedOptions =
            ctrl.additionalOptions.entries
                .where((option) => ctrl.additionalOptions[option.key] == true)
                .toList();

        final subTotal = 0.0;
        final tax = subTotal * 0.15;
        final grandTotal = subTotal + tax;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'تأكيد الطلب',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'راجع معلومات الطلب قبل التأكيد النهائي',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),

              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ملخص الطلب',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 16),

                      BuildSummaryItemWidget(
                        title: 'القماش',
                        value: '${ctrl.selectedFabricId}',
                      ),

                      BuildSummaryItemWidget(
                        title: 'عدد الموديلات',
                        value: '${ctrl.modelSelections.length} موديل',
                      ),

                      BuildSummaryItemWidget(
                        title: 'عدد القياسات',
                        value: '${ctrl.measurements.length} قياس',
                      ),

                      BuildSummaryItemWidget(
                        title: 'الخيارات الإضافية',
                        value:
                            selectedOptions.isNotEmpty
                                ? selectedOptions.map((o) => o.value).join(', ')
                                : 'لا توجد',
                      ),

                      BuildSummaryItemWidget(
                        title: 'اسم العميل',
                        value: ctrl.orderInfo['customer_name'] ?? '',
                      ),
                      BuildSummaryItemWidget(
                        title: 'رقم الهاتف',
                        value: ctrl.orderInfo['customer_phone'] ?? '',
                      ),
                      BuildSummaryItemWidget(
                        title: 'تاريخ التسليم',
                        value: ctrl.orderInfo['delivery_date'] ?? '',
                      ),
                      BuildSummaryItemWidget(
                        title: 'طريقة الدفع',
                        value: ctrl.orderInfo['payment_method'] ?? '',
                      ),

                      const Divider(),

                      BuildSummaryItemWidget(
                        title: 'المبلغ الإجمالي:',
                        value: '$subTotal ر.س',
                        boldValue: true,
                      ),
                      BuildSummaryItemWidget(
                        title: 'الضريبة (15%):',
                        value: '$tax ر.س',
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'المبلغ النهائي:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '$grandTotal ر.س',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Card(
                color: Colors.grey.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'الشروط والسياسات:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text('• مدة التسليم: 7-10 أيام عمل'),
                      const Text('• يمكن تعديل القياسات قبل البدء في التنفيذ'),
                      const Text('• لا يمكن إرجاع القطع بعد البدء في التنفيذ'),
                      const Text('• الدفع نقداً أو ببطاقة الائتمان'),
                      const SizedBox(height: 16),

                      CheckboxListTile(
                        title: const Text(
                          'أوافق على الشروط والسياسات المذكورة',
                        ),
                        value: ctrl.additionalOptions['agree_terms'] ?? false,
                        onChanged: (value) {
                          ctrl.toggleAdditionalOption(
                            'agree_terms',
                            value ?? false,
                          );
                        },
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BuildSummaryItemWidget extends StatelessWidget {
  final String title;
  final String value;
  final bool boldValue;

  const BuildSummaryItemWidget({
    super.key,
    required this.title,
    required this.value,
    this.boldValue = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(title, style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                fontWeight: boldValue ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/features/orders/presentation/getX/order_controller.dart';

// class BuildOrderConfirmationWidget extends StatelessWidget {
//   const BuildOrderConfirmationWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<CategorySelectionController>(
//       builder: (ctrl) {
//         // الخيارات الإضافية
//         final selectedOptions =
//             ctrl.additionalOptionFields
//                 .where(
//                   (option) => ctrl.additionalOptions[option['key']] == true,
//                 )
//                 .toList();
//         return SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'تأكيد الطلب',
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 8),
//               const Text(
//                 'راجع معلومات الطلب قبل التأكيد النهائي',
//                 style: TextStyle(color: Colors.grey),
//               ),
//               const SizedBox(height: 24),

//               // ملخص الطلب
//               Card(
//                 elevation: 3,
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'ملخص الطلب',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.blue,
//                         ),
//                       ),
//                       const SizedBox(height: 16),

//                       // القماش
//                       BuildSummaryItemWidget(
//                         title: 'القماش',
//                         value: ctrl.selectedFabric.value,
//                       ),

//                       // الموديلات
//                       BuildSummaryItemWidget(
//                         title: 'عدد الموديلات',
//                         value: '${ctrl.modelSelections.length} موديل',
//                       ),

//                       // القياسات
//                       BuildSummaryItemWidget(
//                         title: 'عدد القياسات',
//                         value: '${ctrl.measurements.length} قياس',
//                       ),

//                       BuildSummaryItemWidget(
//                         title: 'الخيارات الإضافية',
//                         value:
//                             selectedOptions.isNotEmpty
//                                 ? selectedOptions
//                                     .map((o) => o['label'])
//                                     .join(', ')
//                                 : 'لا توجد',
//                       ),

//                       // معلومات العميل
//                       BuildSummaryItemWidget(
//                         title: 'اسم العميل',
//                         value: ctrl.orderInfo['customer_name'] ?? '',
//                       ),
//                       BuildSummaryItemWidget(
//                         title: 'رقم الهاتف',
//                         value: ctrl.orderInfo['customer_phone'] ?? '',
//                       ),
//                       BuildSummaryItemWidget(
//                         title: 'تاريخ التسليم',
//                         value: ctrl.orderInfo['delivery_date'] ?? '',
//                       ),
//                       BuildSummaryItemWidget(
//                         title: 'طريقة الدفع',
//                         value: ctrl.orderInfo['payment_method'] ?? '',
//                       ),

//                       const Divider(),

//                       // السعر الإجمالي
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           const Text(
//                             'السعر الإجمالي:',
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           Text(
//                             '${ctrl.totalPrice} ر.س',
//                             style: const TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.green,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 24),

//               // شروط وسياسات
//               Card(
//                 color: Colors.grey.shade50,
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'الشروط والسياسات:',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Colors.blue,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       const Text('• مدة التسليم: 7-10 أيام عمل'),
//                       const Text('• يمكن تعديل القياسات قبل البدء في التنفيذ'),
//                       const Text('• لا يمكن إرجاع القطع بعد البدء في التنفيذ'),
//                       const Text('• الدفع نقداً أو ببطاقة الائتمان'),
//                       const SizedBox(height: 16),

//                       CheckboxListTile(
//                         title: const Text(
//                           'أوافق على الشروط والسياسات المذكورة',
//                         ),
//                         value: ctrl.additionalOptions['agree_terms'] ?? false,
//                         onChanged: (value) {
//                           ctrl.toggleAdditionalOption(
//                             'agree_terms',
//                             value ?? false,
//                           );
//                         },
//                         controlAffinity: ListTileControlAffinity.leading,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// class BuildSummaryItemWidget extends StatelessWidget {
//   final String title;
//   final String value;
//   const BuildSummaryItemWidget({
//     super.key,
//     required this.title,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             flex: 2,
//             child: Text(title, style: const TextStyle(color: Colors.grey)),
//           ),
//           Expanded(
//             flex: 3,
//             child: Text(
//               value,
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
