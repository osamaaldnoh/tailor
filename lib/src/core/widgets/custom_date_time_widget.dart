import 'package:flutter/material.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';

Future<DateTime> customDateTimeWidget({required DateTime selectDate}) async {
  //data.value = DateFormat.yMMMd().format(DateTime.now());

  DateTime? pickerDate = await showDatePicker(
    context: Get.context!,
    initialDate: DateTime.now(),
    firstDate: DateTime.now(),
    lastDate: DateTime.now().add(const Duration(days: 365 * 2)), // سنتين للأمام

    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            surface: context.onBackground,
            primary: context.primaryColor, // <-- SEE HERE
            onPrimary: context.onPrimary, // <-- SEE HERE
            onSurface: context.textSecondaryColor, // <-- SEE HERE
          ),
          textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom()),
          iconButtonTheme: IconButtonThemeData(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(context.onBackground),
              iconColor: WidgetStatePropertyAll(context.primaryColor),
            ),
          ),
          textTheme: TextTheme(
            headlineSmall: context.bodySmall,
            headlineLarge: context.displayLarge,
            headlineMedium: context.bodySmall,
            bodyLarge: context.bodySmall,
          ),
        ),

        child: child!,
      );
    },
  );
  if (pickerDate != null && pickerDate != selectDate) {
    selectDate = pickerDate;
    return selectDate;
  } else {
    return selectDate;
  }
}
