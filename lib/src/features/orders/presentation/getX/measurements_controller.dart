// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class MeasurementsController extends GetxController {
//   final activeFieldId = 1.obs;

//   final measurements = <int, TextEditingController>{
//     1: TextEditingController(),
//     2: TextEditingController(),
//     3: TextEditingController(),
//     4: TextEditingController(),
//     5: TextEditingController(),
//     6: TextEditingController(),
//     7: TextEditingController(),
//     8: TextEditingController(),
//   };

//   void setActive(int id) {
//     activeFieldId.value = id;
//   }
// }

// class MeasurementField {
//   final int id;
//   final String label;

//   const MeasurementField(this.id, this.label);
// }

// const measurementFields = [
//   MeasurementField(1, 'الطول'),
//   MeasurementField(2, 'عرض الصدر'),
//   MeasurementField(3, 'عرض الكتف'),
//   MeasurementField(4, 'طول الكم'),
//   MeasurementField(5, 'دوران الرقبة'),
//   MeasurementField(6, 'طول الجنب'),
//   MeasurementField(7, 'عرض الوسط'),
//   MeasurementField(8, 'عرض الكم'),
// ];

// // import 'package:get/get.dart';
// // import 'package:tailoring/src/features/orders/domain/entities/measurement_item.dart';

// // class MeasurementsController extends GetxController {
// //   final Map<String, String> values = {};

// //   void updateValue(String key, String value) {
// //     values[key] = value;
// //     update();
// //   }

// //   final List<MeasurementItem> items = [
// //     MeasurementItem(order: 1, key: 'length', label: 'الطول'),
// //     MeasurementItem(order: 2, key: 'chest', label: 'عرض الصدر'),
// //     MeasurementItem(order: 3, key: 'shoulder', label: 'عرض الكتف'),
// //     MeasurementItem(order: 4, key: 'sleeve', label: 'طول الكم'),
// //     MeasurementItem(order: 5, key: 'neck', label: 'دوران الرقبة'),
// //     MeasurementItem(order: 6, key: 'side', label: 'طول الجنب'),
// //     MeasurementItem(order: 7, key: 'waist', label: 'عرض الوسط'),
// //     MeasurementItem(order: 8, key: 'arm', label: 'عرض الكم'),
// //   ];
// // }
