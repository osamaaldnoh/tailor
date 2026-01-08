// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/features/sale/presentation/getX/sale_controller.dart';

// class StepTwoPage extends StatelessWidget {
//   StepTwoPage({super.key});

//   final controller = Get.find<CategorySelectionController>();

//   @override
//   Widget build(BuildContext context) {
//     // هذه الخطوة تحتاج اختيارين فقط
//     controller.initStep(2);

//     return Scaffold(
//       appBar: AppBar(title: const Text('الخطوة الثانية')),
//       body: Column(
//         children: [
//           _option('كم طويل', multi: true),
//           _option('كم قصير', multi: true),
//           _option('بدون كم', multi: true),

//           const Spacer(),

//           Obx(() {
//             return controller.canProceed
//                 ? ElevatedButton(
//                   onPressed: () {
//                     Get.to(() => StepThreePage());
//                   },
//                   child: const Text('التالي'),
//                 )
//                 : const SizedBox.shrink();
//           }),
//         ],
//       ),
//     );
//   }

//   Widget _option(String value, {bool multi = false}) {
//     return InkWell(
//       onTap: () {
//         controller.toggleSelection(value, single: !multi);
//       },
//       child: Padding(padding: const EdgeInsets.all(16), child: Text(value)),
//     );
//   }
// }

// class StepThreePage extends StatelessWidget {
//   StepThreePage({super.key});

//   final controller = Get.find<CategorySelectionController>();

//   @override
//   Widget build(BuildContext context) {
//     // هذه الخطوة تحتاج اختيار واحد فقط
//     controller.initStep(1);

//     return Scaffold(
//       appBar: AppBar(title: const Text('الخطوة الثالثة')),
//       body: Column(
//         children: [
//           _option('لون أبيض'),
//           _option('لون سكري'),

//           const Spacer(),

//           Obx(() {
//             return controller.canProceed
//                 ? ElevatedButton(
//                   onPressed: () {
//                     Get.snackbar('تم', 'اكتملت جميع الخطوات');
//                   },
//                   child: const Text('إنهاء'),
//                 )
//                 : const SizedBox.shrink();
//           }),
//         ],
//       ),
//     );
//   }

//   Widget _option(String value) {
//     return InkWell(
//       onTap: () {
//         controller.toggleSelection(value);
//       },
//       child: Padding(padding: const EdgeInsets.all(16), child: Text(value)),
//     );
//   }
// }
