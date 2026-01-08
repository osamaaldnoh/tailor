import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/app_icons.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';
import 'package:get/get.dart';

AppBar customAppBarWidget({
  required String title,
  Color? titleColor,
  void Function()? onTapLeading,
  Widget? leading,
  Color? bgColor,
  PreferredSizeWidget? bottom,
  BuildContext? context,
}) {
  final bool isRTL = _getIsRTL(context);

  return AppBar(
    backgroundColor: bgColor,
    scrolledUnderElevation: 0,
    surfaceTintColor: Colors.transparent,
    title: CustomTextWidget(text: title, textAlign: TextAlign.center),
    leading: isRTL ? CircleBackBtnWidget(context: context) : leading,
    actions: [
      if (!isRTL) CircleBackBtnWidget(context: context),
      if (isRTL) (leading ?? const SizedBox.shrink()),
    ],
    bottom: bottom,
  );
}

class CircleBackBtnWidget extends StatelessWidget {
  final BuildContext? context;

  const CircleBackBtnWidget({super.key, this.context});

  @override
  Widget build(BuildContext context) {
    final bool isRTL = _getIsRTL(this.context ?? context);

    return Center(
      child: IconButton(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(context.transparent),
          shape: WidgetStatePropertyAll(CircleBorder()),
          side: WidgetStatePropertyAll(BorderSide(color: context.outlineColor)),
        ),
        onPressed: () {
          Get.back();
        },
        color: context.textPrimary,
        icon: CustomIconWidget(
          icon: isRTL ? AppIcons.chevronLeft : AppIcons.chevronRight,
          size: 20,
        ),
      ),
    );
  }
}

AppBar customAppBarWithSearchWidget({
  required String title,
  Color? titleColor,
  void Function()? onTapLeading,
  Widget? seachFormField,
  RxBool? isSearch,
  Widget? trailing,
  Color? bgColor,
  PreferredSizeWidget? bottom,
  BuildContext? context,
}) {
  final bool isRTL = _getIsRTL(context);

  return AppBar(
    backgroundColor: bgColor,
    automaticallyImplyLeading: false,
    centerTitle: false,
    titleSpacing: 0,
    title: SizedBox(
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Obx(
            () =>
                isSearch!.value
                    ? seachFormField ?? const SizedBox.shrink()
                    : CustomTextWidget(
                      text: title,
                      textAlign: TextAlign.center,
                    ),
          ),
        ],
      ),
    ),
    leading: isRTL ? CircleBackBtnWidget(context: context) : null,
    actions: [
      if (!isRTL) CircleBackBtnWidget(context: context),
      if (trailing != null) trailing,
    ],
    bottom: bottom,
  );
}

class CircleBackBtnWidget1 extends StatelessWidget {
  final BuildContext? context;

  const CircleBackBtnWidget1({super.key, this.context});

  @override
  Widget build(BuildContext context) {
    final bool isRTL = _getIsRTL(this.context ?? context);

    return Padding(
      padding: EdgeInsets.only(right: isRTL ? 8 : 0, left: isRTL ? 0 : 8),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: context.outlineColor),
        ),
        child: Center(
          child: IconButton(
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
            onPressed: () {
              Get.back();
            },
            icon: CustomIconWidget(
              icon: isRTL ? AppIcons.chevronLeft : AppIcons.chevronRight,
              size: 20,
              color: context.textSecondaryColor,
            ),
          ),
        ),
      ),
    );
  }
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

// دالة للتحقق إذا كانت اللغة تدعم RTL
bool _isRTLLanguage(String languageCode) {
  const rtlLanguages = ['ar'];
  return rtlLanguages.contains(languageCode);
}
// import 'package:flutter/material.dart';
// import 'package:tailoring/src/core/constants/app_icons.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
// import 'package:tailoring/src/core/widgets/custom_text.dart';
// import 'package:get/get.dart';

// AppBar customAppBarWidget({
//   required String title,
//   Color? titleColor,
//   void Function()? onTapLeading,
//   Widget? leading,
//   Color? bgColor,
//   PreferredSizeWidget? bottom,
// }) {
//   return AppBar(
//     backgroundColor: bgColor,
//     // actionsPadding: const EdgeInsets.symmetric(horizontal: 15),
//     // iconTheme: IconThemeData(color: AppColor.labelColor),
//     title: CustomTextWidget(text: title, textAlign: TextAlign.center),
//     leading: leading ?? const SizedBox.shrink(),
//     actions: [CircleBackBtnWidget()],
//     bottom: bottom,
//   );
// }

// class CircleBackBtnWidget extends StatelessWidget {
//   const CircleBackBtnWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: IconButton(
//         style: ButtonStyle(
//           backgroundColor: WidgetStatePropertyAll(context.transparent),
//           shape: WidgetStatePropertyAll(CircleBorder()),
//           side: WidgetStatePropertyAll(BorderSide(color: context.outlineColor)),
//         ),
//         onPressed: () {
//           Get.back();
//         },
//         color: context.textPrimary,

//         icon: CustomIconWidget(
//           icon: AppIcons.chevronRight,
//           size: 20,
//           // color: context.labelColor,
//         ),
//       ),
//     );
//   }
// }

// AppBar customAppBarWithSearchWidget({
//   required String title,
//   Color? titleColor,
//   void Function()? onTapLeading,
//   Widget? seachFormField,
//   RxBool? isSearch,
//   Widget? trailing,
//   Color? bgColor,
//   PreferredSizeWidget? bottom,
// }) {
//   return AppBar(
//     backgroundColor: bgColor,
//     automaticallyImplyLeading: false,
//     centerTitle: false, // ما نحتاجه الآن
//     titleSpacing: 0,
//     // iconTheme: IconThemeData(color: AppColor.labelColor),
//     title: SizedBox(
//       width: double.infinity,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           Obx(
//             () =>
//                 isSearch!.value
//                     ? seachFormField ?? const SizedBox.shrink()
//                     : CustomTextWidget(
//                       text: title,
//                       textAlign: TextAlign.center,
//                     ),
//           ),
//         ],
//       ),
//     ),
//     leading: const CircleBackBtnWidget(),
//     actions: [trailing ?? const SizedBox.shrink()],
//     bottom: bottom,
//   );
// }

// class CircleBackBtnWidget1 extends StatelessWidget {
//   const CircleBackBtnWidget1({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(right: 8), // تقليل الهامش
//       child: Container(
//         width: 36,
//         height: 36,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           border: Border.all(color: context.outlineColor),
//         ),
//         child: Center(
//           child: IconButton(
//             padding: EdgeInsets.zero,
//             constraints: BoxConstraints(),
//             onPressed: () {
//               Get.back();
//             },
//             icon: CustomIconWidget(
//               icon: AppIcons.chevronRight,
//               size: 20,
//               color: context.textSecondaryColor,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
