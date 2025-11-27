import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// utils/direction_utils.dart
/// أدوات مساعدة للتعامل مع الاتجاه RTL/LTR تلقائياً

class DirectionUtils {
  // دالة للتحقق إذا كان الاتجاه RTL
  static bool isRTL(BuildContext context) {
    try {
      // أولاً: استخدام GetX إذا كان متاحاً
      final getLocale = Get.locale;
      if (getLocale != null) {
        return _isRTLLanguage(getLocale.languageCode);
      }

      // ثانياً: استخدام Context
      final contextLocale = Localizations.localeOf(context);
      return _isRTLLanguage(contextLocale.languageCode);
    } catch (e) {
      return false; // افتراضي LTR
    }
  }

  // دالة للتحقق من لغة RTL
  static bool _isRTLLanguage(String languageCode) {
    const rtlLanguages = ['ar'];
    return rtlLanguages.contains(languageCode);
  }

  // دالة للحصول على موقع FAB تكيفي
  static FloatingActionButtonLocation getAdaptiveFabLocation(
    BuildContext context,
  ) {
    return isRTL(context)
        ? FloatingActionButtonLocation.startFloat
        : FloatingActionButtonLocation.endFloat;
  }

  // دالة للحصول على اتجاه النص
  static TextDirection getTextDirection(BuildContext context) {
    return isRTL(context) ? TextDirection.rtl : TextDirection.ltr;
  }

  // دالة للحصول على محاذاة النص تكيفية
  static TextAlign getAdaptiveTextAlign(BuildContext context) {
    return isRTL(context) ? TextAlign.right : TextAlign.left;
  }
}
