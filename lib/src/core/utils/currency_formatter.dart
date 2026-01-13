import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// فورماتير احترافي مختصر للعملات والأرقام
class CurrencyFormatter {
  // ========== TEXT INPUT FORMATTER ==========

  /// فورماتير للإدخال في TextField (يدعم العربية والإنجليزية)
  static TextInputFormatter get inputFormatter => _CurrencyInputFormatter();

  /// فورماتير للإدخال بدون فواصل (لأرقام صغيرة)
  static TextInputFormatter get simpleInputFormatter =>
      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$'));

  // ========== FORMATTING ==========

  /// تنسيق رقم مع فواصل (بدون رمز عملة)
  static String format(dynamic value, {int decimals = 2}) {
    if (_isEmpty(value)) return '';
    return _formatNumber(value, decimals: decimals);
  }

  /// تنسيق عملة مع رمز
  static String formatCurrency(
    dynamic value, {
    int decimals = 2,
    String symbol = 'د.إ',
  }) {
    if (_isEmpty(value)) return '';
    return _formatNumber(value, decimals: decimals, symbol: symbol);
  }

  /// تنسيق مع locale عربي
  static String formatArabic(
    dynamic value, {
    int decimals = 2,
    String? symbol,
  }) {
    if (_isEmpty(value)) return '';
    return _formatWithLocale(
      value,
      'ar_AE',
      decimals: decimals,
      symbol: symbol,
    );
  }

  // ========== PARSING ==========

  /// تحويل النص المنسق إلى رقم
  static double parse(String formattedText) {
    if (formattedText.isEmpty) return 0;
    final cleaned = formattedText.replaceAll(RegExp(r'[^\d.]'), '');
    return double.tryParse(cleaned) ?? 0;
  }

  static int parseInt(String formattedText) {
    if (formattedText.isEmpty) return 0;
    final cleaned = formattedText.replaceAll(RegExp(r'[^\d.]'), '');
    return int.tryParse(cleaned) ?? 0;
  }

  /// تحويل مع معالجة الأخطاء
  static double? tryParse(String? formattedText) {
    if (formattedText == null || formattedText.isEmpty) return null;
    final cleaned = formattedText.replaceAll(RegExp(r'[^\d.]'), '');
    return double.tryParse(cleaned);
  }

  // ========== VALIDATION ==========

  /// التحقق إذا كان النص رقماً صالحاً
  static bool isValidNumber(String text) {
    if (text.isEmpty) return false;
    final cleaned = text.replaceAll(RegExp(r'[^\d.]'), '');
    return double.tryParse(cleaned) != null;
  }

  // ========== PRIVATE HELPERS ==========

  static bool _isEmpty(dynamic value) {
    return value == null || value == '' || (value is String && value.isEmpty);
  }

  static String _formatNumber(
    dynamic value, {
    int decimals = 2,
    String? symbol,
  }) {
    final num number = value is String ? double.tryParse(value) ?? 0 : value;
    return NumberFormat.currency(
      symbol: symbol ?? '',
      decimalDigits: decimals,
      locale: 'en_US',
    ).format(number);
  }

  static String _formatWithLocale(
    dynamic value,
    String locale, {
    int decimals = 2,
    String? symbol,
  }) {
    final num number = value is String ? double.tryParse(value) ?? 0 : value;
    return NumberFormat.currency(
      locale: locale,
      symbol: symbol ?? '',
      decimalDigits: decimals,
    ).format(number);
  }
}

// ========== TEXT INPUT FORMATTER IMPLEMENTATION ==========

class _CurrencyInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // إذا كان النص فارغاً
    if (newValue.text.isEmpty) {
      return newValue.copyWith(
        text: '',
        selection: const TextSelection.collapsed(offset: 0),
      );
    }

    // منع الرموز غير المسموحة
    if (!RegExp(r'^[\d.,]*$').hasMatch(newValue.text)) {
      return oldValue;
    }

    // منع أكثر من نقطة عشرية
    if (newValue.text.split('.').length > 2) {
      return oldValue;
    }

    final cleanedText = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');
    if (cleanedText.isEmpty) {
      return newValue.copyWith(
        text: '',
        selection: const TextSelection.collapsed(offset: 0),
      );
    }

    final parts = cleanedText.split('.');
    String integerPart = _formatInteger(parts[0]);
    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    final newText = integerPart + decimalPart;

    // حساب موضع المؤشر بدقة

    final oldCursorPosition = oldValue.selection.end;
    final newCursorPosition = newValue.selection.end;

    // حساب عدد الفواصل في النص القديم والجديد
    final oldCommas = oldValue.text.split(',').length - 1;
    final newCommas = newText.split(',').length - 1;
    final addedCommas = newCommas - oldCommas;

    // تعديل موضع المؤشر بناءً على التغييرات
    int finalCursorPosition = newCursorPosition + addedCommas;
    if (newValue.text.length < oldValue.text.length) {
      // حالة الحذف: إذا كان الحذف قد أزال فاصلة، يجب تعديل الموضع
      if (oldValue.text[oldCursorPosition - 1] == ',' &&
          finalCursorPosition > 0) {
        finalCursorPosition--;
      }
    }

    finalCursorPosition = finalCursorPosition.clamp(0, newText.length);

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: finalCursorPosition),
    );
  }

  String _formatInteger(String integer) {
    if (integer.isEmpty) return '';

    final reversed = integer.split('').reversed.join('');
    final withCommas = reversed
        .replaceAllMapped(RegExp(r'(\d{3})'), (match) => '${match.group(0)},')
        .replaceAll(RegExp(r',$'), '');

    return withCommas.split('').reversed.join('');
  }
}

// class _CurrencyInputFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(
//     TextEditingValue oldValue,
//     TextEditingValue newValue,
//   ) {
//     // إذا كان النص فارغاً
//     if (newValue.text.isEmpty) return newValue;

//     // منع الرموز غير المسموحة
//     if (!RegExp(r'^[\d.,]*$').hasMatch(newValue.text)) return oldValue;

//     // منع أكثر من نقطة عشرية
//     if (newValue.text.split('.').length > 2) return oldValue;

//     final cleanedText = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');
//     if (cleanedText.isEmpty) return newValue.copyWith(text: '');

//     final parts = cleanedText.split('.');
//     String integerPart = _formatInteger(parts[0]);
//     String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

//     final newText = integerPart + decimalPart;

//     // حساب موضع المؤشر بدقة
//     final cursorOffset = newValue.selection.end - oldValue.selection.end;
//     final newCursorPosition = (newValue.selection.end + cursorOffset).clamp(
//       0,
//       newText.length,
//     );

//     return TextEditingValue(
//       text: newText,
//       selection: TextSelection.collapsed(offset: newCursorPosition),
//     );
//   }

//   String _formatInteger(String integer) {
//     if (integer.isEmpty) return '';

//     // عكس السلسلة لإضافة الفواصل من اليسار
//     final reversed = integer.split('').reversed.join('');
//     final withCommas = reversed
//         .replaceAllMapped(RegExp(r'(\d{3})'), (match) => '${match.group(0)},')
//         .replaceAll(RegExp(r',$'), '');

//     return withCommas.split('').reversed.join('');
//   }
// }
// // import 'package:flutter/services.dart';
// // import 'package:intl/intl.dart';

// // class CurrencyFormatter {
// //   // TextInputFormatter للاستخدام في TextField
// //   static TextInputFormatter get inputFormatter => _CurrencyInputFormatter();

// //   // تنسيق الأرقام مع فواصل
// //   static String format(dynamic value, {int decimals = 2, String? symbol}) {
// //     if (value == null || value == '') return '';

// //     final num number = value is String ? double.tryParse(value) ?? 0 : value;

// //     return NumberFormat.currency(
// //       symbol: symbol ?? '',
// //       decimalDigits: decimals,
// //       locale: 'en_US',
// //     ).format(number);
// //   }

// //   // تحويل النص المنسق إلى رقم
// //   static double parse(String formattedText) {
// //     final cleaned = formattedText.replaceAll(RegExp(r'[^\d.]'), '');
// //     return double.tryParse(cleaned) ?? 0;
// //   }
// // }

// // class _CurrencyInputFormatter extends TextInputFormatter {
// //   @override
// //   TextEditingValue formatEditUpdate(
// //     TextEditingValue oldValue,
// //     TextEditingValue newValue,
// //   ) {
// //     if (newValue.text.isEmpty) return newValue;

// //     // السماح فقط بالأرقام والنقطة
// //     if (!RegExp(r'^[\d.]*$').hasMatch(newValue.text)) return oldValue;
// //     if (newValue.text.split('.').length > 2) return oldValue;

// //     final cleaned = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');
// //     final parts = cleaned.split('.');

// //     String integer = _addCommas(parts[0]);
// //     String decimal = parts.length > 1 ? '.${parts[1]}' : '';

// //     return TextEditingValue(
// //       text: integer + decimal,
// //       selection: TextSelection.collapsed(offset: (integer + decimal).length),
// //     );
// //   }

// //   String _addCommas(String number) {
// //     return number.replaceAllMapped(
// //       RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
// //       (Match m) => '${m[1]},',
// //     );
// //   }
// // }
