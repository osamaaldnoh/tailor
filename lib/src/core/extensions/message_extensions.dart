import 'package:flutter/material.dart';
import 'package:tailoring/src/core/enums/status.dart';

extension ToastTypeExtension on ToastType {
  Color getColor() {
    switch (this) {
      case ToastType.success:
        return Colors.green;
      case ToastType.error:
        return Colors.red;
      case ToastType.warning:
        return Colors.orange;
      case ToastType.info:
        return Colors.blue;
    }
  }

  IconData getIcon() {
    switch (this) {
      case ToastType.success:
        return Icons.check_circle;
      case ToastType.error:
        return Icons.error;
      case ToastType.warning:
        return Icons.warning;
      case ToastType.info:
        return Icons.info;
    }
  }

  String getDefaultTitle() {
    switch (this) {
      case ToastType.success:
        return 'نجاح';
      case ToastType.error:
        return 'خطأ';
      case ToastType.warning:
        return 'تحذير';
      case ToastType.info:
        return 'معلومة';
    }
  }
}

// extension ToastTypeExtension on ToastType {
//   Color getColor() {
//     switch (this) {
//       case ToastType.success:
//         return Colors.green;
//       case ToastType.error:
//         return Colors.red;
//       case ToastType.falid:
//         return Colors.orange;
//     }
//   }

//   IconData getIcon() {
//     switch (this) {
//       case ToastType.success:
//         return Icons.check_circle;
//       case ToastType.error:
//         return Icons.error;
//       case ToastType.falid:
//         return Icons.warning;
//     }
//   }

//   String getDefaultTitle() {
//     switch (this) {
//       case ToastType.success:
//         return "نجاح";
//       case ToastType.error:
//         return "خطأ";
//       case ToastType.falid:
//         return "فشل";
//     }
//   }
// }
