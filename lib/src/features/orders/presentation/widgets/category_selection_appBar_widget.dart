import 'package:flutter/material.dart';
import 'package:tailoring/src/core/widgets/app_bars/custom_app_bar.dart';
import 'package:get/get.dart';

AppBar categorySelectionAppBar({
  required Widget titleWidget,
  Color? bgColor,
  PreferredSizeWidget? bottom,
  BuildContext? context,
}) {
  final bool isRTL = _getIsRTL(context);

  return AppBar(
    elevation: 0,
    backgroundColor: bgColor ?? Colors.white,
    scrolledUnderElevation: 0,
    surfaceTintColor: Colors.transparent,
    centerTitle: true,

    title: titleWidget,

    leading: isRTL ? CircleBackBtnWidget(context: context) : null,

    actions: [if (!isRTL) CircleBackBtnWidget(context: context)],

    bottom: bottom,
  );
}

// دالة مساعدة لتحديد الاتجاه تلقائياً
bool _getIsRTL(BuildContext? context) {
  try {
    if (context != null) {
      final locale = Localizations.localeOf(context);
      return _isRTLLanguage(locale.languageCode);
    } else {
      final locale = Get.locale;
      return _isRTLLanguage(locale?.languageCode ?? 'en');
    }
  } catch (e) {
    return false;
  }
}

bool _isRTLLanguage(String languageCode) {
  const rtlLanguages = ['ar'];
  return rtlLanguages.contains(languageCode);
}
