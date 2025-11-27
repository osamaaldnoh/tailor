library text_styles;

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'dimensions/design_tokens.dart';

class AppFontFamily {
  static String get font => "Cairo";
}

/// نظام أوزان الخطوط الموحد
class FontWeights {
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
}

// =============================================
// نظام أنماط النصوص المتكامل
// =============================================

class AppTextTheme {
  // أنماط النصوص للوضع الفاتح
  static TextTheme get lightTextTheme {
    return TextTheme(
      // Display
      displayLarge: _textStyle(
        DesignTokens.fontSizeXl22,
        FontWeights.bold,
        AppColorsLight.textPrimary,
      ),
      displayMedium: _textStyle(
        DesignTokens.fontSizeXl20,
        FontWeights.bold,
        AppColorsLight.textPrimary,
      ),
      displaySmall: _textStyle(
        DesignTokens.fontSizeDisplay,
        FontWeights.bold,
        AppColorsLight.textPrimary,
      ),

      // Headline
      headlineLarge: _textStyle(
        DesignTokens.fontSizeXl,
        FontWeights.bold,
        AppColorsLight.textPrimary,
      ),
      headlineMedium: _textStyle(
        DesignTokens.fontSizeLg,
        FontWeights.bold,
        AppColorsLight.textPrimary,
      ),
      headlineSmall: _textStyle(
        DesignTokens.fontSizeMd,
        FontWeights.bold,
        AppColorsLight.textPrimary,
      ),

      // Title
      titleLarge: _textStyle(
        DesignTokens.fontSizeLg,
        FontWeights.semiBold,
        AppColorsLight.textPrimary,
      ),
      titleMedium: _textStyle(
        DesignTokens.fontSizeMd,
        FontWeights.semiBold,
        AppColorsLight.textPrimary,
      ),
      titleSmall: _textStyle(
        DesignTokens.fontSizeSm,
        FontWeights.bold,
        AppColorsLight.textPrimary,
      ),

      // Body
      bodyLarge: _textStyle(
        DesignTokens.fontSizeLg,
        FontWeights.regular,
        AppColorsLight.textPrimary,
      ),
      bodyMedium: _textStyle(
        DesignTokens.fontSizeMd,
        FontWeights.regular,
        AppColorsLight.textPrimary,
      ),
      bodySmall: _textStyle(
        DesignTokens.fontSizeSm,
        FontWeights.semiBold,
        AppColorsLight.textPrimary,
      ),

      // Label
      labelLarge: _textStyle(
        DesignTokens.fontSizeLg,
        FontWeights.medium,
        AppColorsLight.textPrimary,
      ),
      labelMedium: _textStyle(
        DesignTokens.fontSizeMd,
        FontWeights.medium,
        AppColorsLight.textPrimary,
      ),
      labelSmall: _textStyle(
        DesignTokens.fontSizeSm,
        FontWeights.regular,
        AppColorsLight.textPrimary,
      ),
    );
  }

  // // أنماط النصوص للوضع الفاتح
  // static TextTheme get lightTextTheme {
  //   return TextTheme(
  //     // Display
  //     displayLarge: _textStyle(
  //       DesignTokens.fontSizeXl22,
  //       FontWeights.bold,
  //       AppColors.textPrimary,
  //     ),
  //     displayMedium: _textStyle(
  //       DesignTokens.fontSizeXl20,
  //       FontWeights.bold,
  //       AppColors.textPrimary,
  //     ),
  //     displaySmall: _textStyle(
  //       DesignTokens.display,
  //       FontWeights.bold,
  //       AppColors.textPrimary,
  //     ),

  //     // Headline
  //     headlineLarge: _textStyle(
  //       DesignTokens.fontSizeXl,
  //       FontWeights.bold,
  //       AppColors.textPrimary,
  //     ),
  //     headlineMedium: _textStyle(
  //       DesignTokens.fontSizeLg,
  //       FontWeights.semiBold,
  //       AppColors.textPrimary,
  //     ),
  //     headlineSmall: _textStyle(
  //       DesignTokens.fontSizeMd,
  //       FontWeights.semiBold,
  //       AppColors.textPrimary,
  //     ),

  //     // Title
  //     titleLarge: _textStyle(
  //       DesignTokens.fontSizeLg,
  //       FontWeights.semiBold,
  //       AppColors.textPrimary,
  //     ),
  //     titleMedium: _textStyle(
  //       DesignTokens.fontSizeMd,
  //       FontWeights.medium,
  //       AppColors.textPrimary,
  //     ),
  //     titleSmall: _textStyle(
  //       DesignTokens.sm,
  //       FontWeights.medium,
  //       AppColors.textPrimary,
  //     ),

  //     // Body
  //     bodyLarge: _textStyle(
  //       DesignTokens.fontSizeLg,
  //       FontWeights.regular,
  //       AppColors.textPrimary,
  //     ),
  //     bodyMedium: _textStyle(
  //       DesignTokens.fontSizeMd,
  //       FontWeights.regular,
  //       AppColors.textPrimary,
  //     ),
  //     bodySmall: _textStyle(
  //       DesignTokens.sm,
  //       FontWeights.regular,
  //       AppColors.textSecondary,
  //     ),

  //     // Label
  //     labelLarge: _textStyle(
  //       DesignTokens.fontSizeLg,
  //       FontWeights.semiBold,
  //       AppColors.onPrimary,
  //     ),
  //     labelMedium: _textStyle(
  //       DesignTokens.fontSizeMd,
  //       FontWeights.semiBold,
  //       AppColors.onPrimary,
  //     ),
  //     labelSmall: _textStyle(
  //       DesignTokens.sm,
  //       FontWeights.medium,
  //       AppColors.textSecondary,
  //     ),
  //   );
  // }

  // أنماط النصوص للوضع الداكن
  static TextTheme get darkTextTheme {
    return TextTheme(
      displayLarge: lightTextTheme.displayLarge!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      displayMedium: lightTextTheme.displayMedium!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      displaySmall: lightTextTheme.displaySmall!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      headlineLarge: lightTextTheme.headlineLarge!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      headlineMedium: lightTextTheme.headlineMedium!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      headlineSmall: lightTextTheme.headlineSmall!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      titleLarge: lightTextTheme.titleLarge!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      titleMedium: lightTextTheme.titleMedium!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      titleSmall: lightTextTheme.titleSmall!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      bodyLarge: lightTextTheme.bodyLarge!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      bodyMedium: lightTextTheme.bodyMedium!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      bodySmall: lightTextTheme.bodySmall!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      labelLarge: lightTextTheme.labelLarge!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      labelMedium: lightTextTheme.labelMedium!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
      labelSmall: lightTextTheme.labelSmall!.copyWith(
        color: AppColorsDark.textPrimary,
      ),
    );
  }

  // دالة مساعدة لإنشاء أنماط النصوص
  static TextStyle _textStyle(
    double size,
    FontWeight weight,
    Color color, {
    String? fontFamily,
  }) {
    return TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color,
      fontFamily: fontFamily ?? AppFontFamily.font,
      height: 1.5,
    );
  }

  // أدوات مساعدة للاستخدام المباشر
  static TextStyle badgeStyle(BuildContext context) {
    return TextStyle(
      fontSize: DesignTokens.fontSizeXs6,
      fontWeight: FontWeights.bold,
      fontFamily: AppFontFamily.font,
      color: AppColorsDark.onPrimary,
    );
  }

  static TextStyle microLabelStyle(BuildContext context) {
    return TextStyle(
      fontSize: DesignTokens.fontSizeXs,
      fontWeight: FontWeights.regular,
      color: Theme.of(context).textTheme.bodySmall?.color,
    );
  }

  // static TextTheme getTextTheme(Brightness brightness) {
  //   final bool isDark = brightness == Brightness.dark;
  //   final Color primaryTextColor =
  //       isDark ? AppColors.darkOnBackground : AppColors.textPrimary;
  //   final Color secondaryTextColor =
  //       isDark ? AppColors.darkTextSecondary : AppColors.textSecondary;

  //   return TextTheme(
  //     // Display
  //     displayLarge: TextStyle(
  //       fontSize: DesignTokens.display,
  //       fontWeight: FontWeights.bold,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,

  //       height: 1.2,
  //     ),
  //     displayMedium: TextStyle(
  //       fontSize: DesignTokens.fontSizeXl20,
  //       fontWeight: FontWeights.bold,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.2,
  //     ),
  //     displaySmall: TextStyle(
  //       fontSize: DesignTokens.fontSizeXl22,
  //       fontWeight: FontWeights.bold,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.2,
  //     ),

  //     // Headline
  //     headlineLarge: TextStyle(
  //       fontSize: DesignTokens.fontSizeXl,
  //       fontWeight: FontWeights.bold,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.3,
  //     ),
  //     headlineMedium: TextStyle(
  //       fontSize: DesignTokens.fontSizeLg,
  //       fontWeight: FontWeights.semiBold,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.3,
  //     ),
  //     headlineSmall: TextStyle(
  //       fontSize: DesignTokens.fontSizeMd,
  //       fontWeight: FontWeights.semiBold,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.3,
  //     ),

  //     // Title
  //     titleLarge: TextStyle(
  //       fontSize: DesignTokens.fontSizeLg,
  //       fontWeight: FontWeights.semiBold,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.4,
  //     ),
  //     titleMedium: TextStyle(
  //       fontSize: DesignTokens.fontSizeMd,
  //       fontWeight: FontWeights.medium,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.4,
  //     ),
  //     titleSmall: TextStyle(
  //       fontSize: DesignTokens.sm,
  //       fontWeight: FontWeights.medium,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.4,
  //     ),

  //     // Body
  //     bodyLarge: TextStyle(
  //       fontSize: DesignTokens.fontSizeLg,
  //       fontWeight: FontWeights.regular,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.5,
  //     ),
  //     bodyMedium: TextStyle(
  //       fontSize: DesignTokens.fontSizeMd,
  //       fontWeight: FontWeights.regular,
  //       fontFamily: AppFontFamily.font,
  //       color: primaryTextColor,
  //       height: 1.5,
  //     ),
  //     bodySmall: TextStyle(
  //       fontSize: DesignTokens.sm,
  //       fontWeight: FontWeights.regular,
  //       fontFamily: AppFontFamily.font,
  //       color: secondaryTextColor,
  //       height: 1.5,
  //     ),

  //     // Label
  //     labelLarge: TextStyle(
  //       fontSize: DesignTokens.fontSizeLg,
  //       fontWeight: FontWeights.semiBold,
  //       fontFamily: AppFontFamily.font,
  //       color: isDark ? AppColors.darkOnBackground : AppColors.onPrimary,
  //       height: 1.4,
  //     ),
  //     labelMedium: TextStyle(
  //       fontSize: DesignTokens.fontSizeMd,
  //       fontWeight: FontWeights.semiBold,
  //       fontFamily: AppFontFamily.font,
  //       color: isDark ? AppColors.darkOnBackground : AppColors.onPrimary,
  //       height: 1.4,
  //     ),
  //     labelSmall: TextStyle(
  //       fontSize: DesignTokens.sm,
  //       fontWeight: FontWeights.medium,
  //       fontFamily: AppFontFamily.font,
  //       color: secondaryTextColor,
  //       height: 1.4,
  //     ),
  //   );
  // }
}

// import 'package:flutter/material.dart';
// import 'app_colors.dart';
// import 'dimensions.dart';

// class AppFontFamily {
//   static String get font => "Cairo";
// }

// /// نظام أوزان الخطوط الموحد
// class FontWeights {
//   static const FontWeight light = FontWeight.w300;
//   static const FontWeight regular = FontWeight.w400;
//   static const FontWeight medium = FontWeight.w500;
//   static const FontWeight semiBold = FontWeight.w600;
//   static const FontWeight bold = FontWeight.w700;
// }

// // =============================================
// // نظام أنماط النصوص المتكامل
// // =============================================

// class AppTextTheme {
//   // أنماط النصوص للوضع الفاتح
//   static TextTheme get lightTextTheme {
//     return TextTheme(
//       // Display
//       displayLarge: _textStyle(
//         DesignTokens.fontSizeXl22,
//         FontWeights.bold,
//         AppColors.textPrimary,
//       ),
//       displayMedium: _textStyle(
//         DesignTokens.fontSizeXl20,
//         FontWeights.bold,
//         AppColors.textPrimary,
//       ),
//       displaySmall: _textStyle(
//         DesignTokens.display,
//         FontWeights.bold,
//         AppColors.textPrimary,
//       ),

//       // Headline
//       headlineLarge: _textStyle(
//         DesignTokens.fontSizeXl,
//         FontWeights.bold,
//         AppColors.textPrimary,
//       ),
//       headlineMedium: _textStyle(
//         DesignTokens.fontSizeLg,
//         FontWeights.semiBold,
//         AppColors.textPrimary,
//       ),
//       headlineSmall: _textStyle(
//         DesignTokens.fontSizeMd,
//         FontWeights.semiBold,
//         AppColors.textPrimary,
//       ),

//       // Title
//       titleLarge: _textStyle(
//         DesignTokens.fontSizeLg,
//         FontWeights.semiBold,
//         AppColors.textPrimary,
//       ),
//       titleMedium: _textStyle(
//         DesignTokens.fontSizeMd,
//         FontWeights.medium,
//         AppColors.textPrimary,
//       ),
//       titleSmall: _textStyle(
//         DesignTokens.sm,
//         FontWeights.medium,
//         AppColors.textPrimary,
//       ),

//       // Body
//       bodyLarge: _textStyle(
//         DesignTokens.fontSizeLg,
//         FontWeights.regular,
//         AppColors.textPrimary,
//       ),
//       bodyMedium: _textStyle(
//         DesignTokens.fontSizeMd,
//         FontWeights.regular,
//         AppColors.textPrimary,
//       ),
//       bodySmall: _textStyle(
//         DesignTokens.sm,
//         FontWeights.regular,
//         AppColors.textSecondary,
//       ),

//       // Label
//       labelLarge: _textStyle(
//         DesignTokens.fontSizeLg,
//         FontWeights.semiBold,
//         AppColors.onPrimary,
//       ),
//       labelMedium: _textStyle(
//         DesignTokens.fontSizeMd,
//         FontWeights.semiBold,
//         AppColors.onPrimary,
//       ),
//       labelSmall: _textStyle(
//         DesignTokens.sm,
//         FontWeights.medium,
//         AppColors.textSecondary,
//       ),
//     );
//   }

//   // أنماط النصوص للوضع الداكن
//   static TextTheme get darkTextTheme {
//     return TextTheme(
//       displayLarge: lightTextTheme.displayLarge!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       displayMedium: lightTextTheme.displayMedium!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       displaySmall: lightTextTheme.displaySmall!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       headlineLarge: lightTextTheme.headlineLarge!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       headlineMedium: lightTextTheme.headlineMedium!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       headlineSmall: lightTextTheme.headlineSmall!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       titleLarge: lightTextTheme.titleLarge!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       titleMedium: lightTextTheme.titleMedium!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       titleSmall: lightTextTheme.titleSmall!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       bodyLarge: lightTextTheme.bodyLarge!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       bodyMedium: lightTextTheme.bodyMedium!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       bodySmall: lightTextTheme.bodySmall!.copyWith(
//         color: AppColors.darkTextSecondary,
//       ),
//       labelLarge: lightTextTheme.labelLarge!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       labelMedium: lightTextTheme.labelMedium!.copyWith(
//         color: AppColors.darkOnBackground,
//       ),
//       labelSmall: lightTextTheme.labelSmall!.copyWith(
//         color: AppColors.darkTextSecondary,
//       ),
//     );
//   }

//   // دالة مساعدة لإنشاء أنماط النصوص
//   static TextStyle _textStyle(
//     double size,
//     FontWeight weight,
//     Color color, {
//     String? fontFamily,
//   }) {
//     return TextStyle(
//       fontSize: size,
//       fontWeight: weight,
//       color: color,
//       fontFamily: fontFamily ?? AppFontFamily.font,
//       height: 1.5,
//     );
//   }

//   // أدوات مساعدة للاستخدام المباشر
//   static TextStyle badgeStyle(BuildContext context) {
//     return TextStyle(
//       fontSize: DesignTokens.fontSizeXs6,
//       fontWeight: FontWeights.bold,
//       fontFamily: AppFontFamily.font,
//       color: AppColors.onPrimary,
//     );
//   }

//   static TextStyle microLabelStyle(BuildContext context) {
//     return TextStyle(
//       fontSize: DesignTokens.fontSizeXs,
//       fontWeight: FontWeights.regular,
//       color: Theme.of(context).textTheme.bodySmall?.color,
//     );
//   }

//   static TextTheme getTextTheme(Brightness brightness) {
//     final bool isDark = brightness == Brightness.dark;
//     final Color primaryTextColor =
//         isDark ? AppColors.darkOnBackground : AppColors.textPrimary;
//     final Color secondaryTextColor =
//         isDark ? AppColors.darkTextSecondary : AppColors.textSecondary;

//     return TextTheme(
//       // Display
//       displayLarge: TextStyle(
//         fontSize: DesignTokens.display,
//         fontWeight: FontWeights.bold,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,

//         height: 1.2,
//       ),
//       displayMedium: TextStyle(
//         fontSize: DesignTokens.fontSizeXl20,
//         fontWeight: FontWeights.bold,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.2,
//       ),
//       displaySmall: TextStyle(
//         fontSize: DesignTokens.fontSizeXl22,
//         fontWeight: FontWeights.bold,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.2,
//       ),

//       // Headline
//       headlineLarge: TextStyle(
//         fontSize: DesignTokens.fontSizeXl,
//         fontWeight: FontWeights.bold,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.3,
//       ),
//       headlineMedium: TextStyle(
//         fontSize: DesignTokens.fontSizeLg,
//         fontWeight: FontWeights.semiBold,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.3,
//       ),
//       headlineSmall: TextStyle(
//         fontSize: DesignTokens.fontSizeMd,
//         fontWeight: FontWeights.semiBold,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.3,
//       ),

//       // Title
//       titleLarge: TextStyle(
//         fontSize: DesignTokens.fontSizeLg,
//         fontWeight: FontWeights.semiBold,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.4,
//       ),
//       titleMedium: TextStyle(
//         fontSize: DesignTokens.fontSizeMd,
//         fontWeight: FontWeights.medium,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.4,
//       ),
//       titleSmall: TextStyle(
//         fontSize: DesignTokens.sm,
//         fontWeight: FontWeights.medium,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.4,
//       ),

//       // Body
//       bodyLarge: TextStyle(
//         fontSize: DesignTokens.fontSizeLg,
//         fontWeight: FontWeights.regular,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.5,
//       ),
//       bodyMedium: TextStyle(
//         fontSize: DesignTokens.fontSizeMd,
//         fontWeight: FontWeights.regular,
//         fontFamily: AppFontFamily.font,
//         color: primaryTextColor,
//         height: 1.5,
//       ),
//       bodySmall: TextStyle(
//         fontSize: DesignTokens.sm,
//         fontWeight: FontWeights.regular,
//         fontFamily: AppFontFamily.font,
//         color: secondaryTextColor,
//         height: 1.5,
//       ),

//       // Label
//       labelLarge: TextStyle(
//         fontSize: DesignTokens.fontSizeLg,
//         fontWeight: FontWeights.semiBold,
//         fontFamily: AppFontFamily.font,
//         color: isDark ? AppColors.darkOnBackground : AppColors.onPrimary,
//         height: 1.4,
//       ),
//       labelMedium: TextStyle(
//         fontSize: DesignTokens.fontSizeMd,
//         fontWeight: FontWeights.semiBold,
//         fontFamily: AppFontFamily.font,
//         color: isDark ? AppColors.darkOnBackground : AppColors.onPrimary,
//         height: 1.4,
//       ),
//       labelSmall: TextStyle(
//         fontSize: DesignTokens.sm,
//         fontWeight: FontWeights.medium,
//         fontFamily: AppFontFamily.font,
//         color: secondaryTextColor,
//         height: 1.4,
//       ),
//     );
//   }
// }



// // import 'package:flutter/material.dart';
// // import 'package:tailoring/src/core/constants/app_colors.dart';
// // 
// // // =====================================================================
// // // Font Family
// // // =====================================================================
// // /// العائلة النصية الرئيسية للتطبيق
// // /// تُستخدم في جميع أنماط النصوص
// // class AppFontFamily {
// //   static String get font => "Cairo";
// // }

// // // =====================================================================
// // // Font Weights
// // // =====================================================================
// // /// أوزان الخطوط المستخدمة في التطبيق
// // class FontWeights {
// //   static const FontWeight light = FontWeight.w300; // للعناوين الخفيفة
// //   static const FontWeight regular = FontWeight.w400; // للنصوص العادية
// //   static const FontWeight medium = FontWeight.w500; // للعناوين المتوسطة
// //   static const FontWeight semiBold = FontWeight.w600; // للعناوين شبه الغامقة
// //   static const FontWeight bold = FontWeight.w700; // للعناوين الرئيسية
// // }

// // // =====================================================================
// // // Text Theme System
// // // =====================================================================
// // /// نظام أنماط النصوص المتكامل للتطبيق
// // /// يُنظم أنماط النصوص حسب وظيفتها وحجمها
// // class TextStyles {
// //   // ===================================================================
// //   // Dark Theme Text Styles
// //   // ===================================================================
// //   /// أنماط النصوص لوضع الظلام
// //   /// تستخدم ألوان فاتحة على خلفيات داكنة
// //   static TextTheme get darkTextTheme {
// //     return TextTheme(
// //       // ---------------------------------------------------------------
// //       // Display Styles (العروض البصرية الكبيرة)
// //       // ---------------------------------------------------------------
// //       /// شاشات التحميل - الشعارات - العروض التقديمية
// //       displayLarge: TextStyle(
// //         fontSize: FontSize.fontSizeDisplayLarge, // 32
// //         fontWeight: FontWeights.regular,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.15,
// //         letterSpacing: -0.5,
// //       ),

// //       /// شاشات الترحيب - عناوين الأقسام الرئيسية
// //       displayMedium: TextStyle(
// //         fontSize: FontSize.fontSizeDisplayMedium, // 28
// //         fontWeight: FontWeights.regular,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.15,
// //         letterSpacing: -0.5,
// //       ),

// //       /// العناوين في الصفحات الداخلية
// //       displaySmall: TextStyle(
// //         fontSize: FontSize.fontSizeDisplaySmall, // 24
// //         fontWeight: FontWeights.regular,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.15,
// //         letterSpacing: -0.5,
// //       ),

// //       // ---------------------------------------------------------------
// //       // Headline Styles (العناوين الرئيسية)
// //       // ---------------------------------------------------------------
// //       /// عناوين الصفحات الرئيسية (الشاشات الكبيرة)
// //       headlineLarge: TextStyle(
// //         fontSize: FontSize.fontSizeXXLarge, // 20
// //         fontWeight: FontWeights.regular,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.2,
// //       ),

// //       /// عناوين الأقسام الفرعية
// //       headlineMedium: TextStyle(
// //         fontSize: FontSize.fontSizeXLarge, // 18
// //         fontWeight: FontWeights.regular,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.2,
// //       ),

// //       /// عناوين البطاقات (Cards) والمجموعات
// //       headlineSmall: TextStyle(
// //         fontSize: FontSize.fontSizeLarge, // 16
// //         fontWeight: FontWeights.regular,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.2,
// //       ),

// //       // ---------------------------------------------------------------
// //       // Title Styles (العناوين الفرعية)
// //       // ---------------------------------------------------------------
// //       /// عناوين القوائم (ListTiles) - أسماء الأقسام
// //       titleLarge: TextStyle(
// //         fontSize: FontSize.fontSizeLarge, // 16
// //         fontWeight: FontWeights.semiBold,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.4,
// //       ),

// //       /// عناوين الحقول (Form Fields) - أزرار التنقل
// //       titleMedium: TextStyle(
// //         fontSize: FontSize.fontSizeMedium, // 14
// //         fontWeight: FontWeights.semiBold,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.4,
// //         letterSpacing: 0.1,
// //       ),

// //       /// تسميات العناصر الصغيرة (Tags - Badges)
// //       titleSmall: TextStyle(
// //         fontSize: FontSize.DesignTokensmall, // 12
// //         fontWeight: FontWeights.semiBold,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.4,
// //         letterSpacing: 0.1,
// //       ),

// //       // ---------------------------------------------------------------
// //       // Body Styles (النصوص الأساسية)
// //       // ---------------------------------------------------------------
// //       /// الفقرات الطويلة - محتوى المدونات
// //       bodyLarge: TextStyle(
// //         fontSize: FontSize.fontSizeLarge, // 16
// //         fontWeight: FontWeights.regular,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.5,
// //         letterSpacing: 0.5,
// //       ),

// //       /// النصوص العادية - محتوى الشاشات
// //       bodyMedium: TextStyle(
// //         fontSize: FontSize.fontSizeMedium, // 14
// //         fontWeight: FontWeights.regular,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.5,
// //         letterSpacing: 0.25,
// //       ),

// //       /// التلميحات - النصوص الثانوية
// //       bodySmall: TextStyle(
// //         fontSize: FontSize.DesignTokensmall, // 12
// //         fontWeight: FontWeights.regular,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textSecondaryDark,
// //         height: 1.5,
// //         letterSpacing: 0.4,
// //       ),

// //       // ---------------------------------------------------------------
// //       // Label Styles (تسميات العناصر)
// //       // ---------------------------------------------------------------
// //       /// تسميات الأزرار الكبيرة (Primary Buttons)
// //       labelLarge: TextStyle(
// //         fontSize: FontSize.fontSizeLarge, // 16
// //         fontWeight: FontWeights.semiBold,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.5,
// //         letterSpacing: 0.1,
// //       ),

// //       /// تسميات الأزرار المتوسطة - عناصر القوائم
// //       labelMedium: TextStyle(
// //         fontSize: FontSize.fontSizeMedium, // 14
// //         fontWeight: FontWeights.semiBold,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textPrimaryDark,
// //         height: 1.5,
// //         letterSpacing: 0.5,
// //       ),

// //       /// التسميات الصغيرة - التلميحات (Tooltips)
// //       labelSmall: TextStyle(
// //         fontSize: FontSize.DesignTokensmall, // 12
// //         fontWeight: FontWeights.semiBold,
// //         fontFamily: AppFontFamily.font,
// //         color: AppColors.textSecondaryDark,
// //         height: 1.5,
// //         letterSpacing: 0.5,
// //       ),
// //     );
// //   }

// //   // ===================================================================
// //   // Light Theme Text Styles
// //   // ===================================================================
// //   /// أنماط النصوص لوضع النور
// //   /// تستخدم ألوان داكنة على خلفيات فاتحة
// //   static TextTheme get lightTextTheme {
// //     return TextTheme(
// //       // نفس أنماط الوضع الداكن مع تغيير الألوان فقط
// //       displayLarge: darkTextTheme.displayLarge!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       displayMedium: darkTextTheme.displayMedium!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       displaySmall: darkTextTheme.displaySmall!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       headlineLarge: darkTextTheme.headlineLarge!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       headlineMedium: darkTextTheme.headlineMedium!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       headlineSmall: darkTextTheme.headlineSmall!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       titleLarge: darkTextTheme.titleLarge!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       titleMedium: darkTextTheme.titleMedium!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       titleSmall: darkTextTheme.titleSmall!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       bodyLarge: darkTextTheme.bodyLarge!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       bodyMedium: darkTextTheme.bodyMedium!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       bodySmall: darkTextTheme.bodySmall!.copyWith(
// //         color: AppColors.textSecondary,
// //       ),
// //       labelLarge: darkTextTheme.labelLarge!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       labelMedium: darkTextTheme.labelMedium!.copyWith(
// //         color: AppColors.textPrimary,
// //       ),
// //       labelSmall: darkTextTheme.labelSmall!.copyWith(
// //         color: AppColors.textSecondary,
// //       ),
// //     );
// //   }

// //   // ===================================================================
// //   // TextStyle Accessors (واجهة الاستخدام)
// //   // ===================================================================
// //   /// واجهة بسيطة لاستدعاء أنماط النصوص مع إمكانية التخصيص

// //   // ---------------------------------------------------------------
// //   // Display Text Accessors
// //   // ---------------------------------------------------------------
// //   /// شاشات التحميل والعروض البصرية الكبيرة
// //   static TextStyle displayLarge(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.displayLarge, color, fontWeight);

// //   /// شاشات الترحيب والعناوين الرئيسية
// //   static TextStyle displayMedium(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.displayMedium, color, fontWeight);

// //   /// عناوين الصفحات الداخلية
// //   static TextStyle displaySmall(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.displaySmall, color, fontWeight);

// //   // ---------------------------------------------------------------
// //   // Headline Accessors
// //   // ---------------------------------------------------------------
// //   /// عناوين الصفحات الرئيسية (الشاشات الكبيرة)
// //   static TextStyle headlineLarge(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.headlineLarge, color, fontWeight);

// //   /// عناوين الأقسام الفرعية
// //   static TextStyle headlineMedium(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.headlineMedium, color, fontWeight);

// //   /// عناوين البطاقات والمجموعات
// //   static TextStyle headlineSmall(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.headlineSmall, color, fontWeight);

// //   // ---------------------------------------------------------------
// //   // Title Accessors
// //   // ---------------------------------------------------------------
// //   /// عناوين القوائم وأسماء الأقسام
// //   static TextStyle titleLarge(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.titleLarge, color, fontWeight);

// //   /// عناوين الحقول وأزرار التنقل
// //   static TextStyle titleMedium(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.titleMedium, color, fontWeight);

// //   /// تسميات العناصر الصغيرة (Tags - Badges)
// //   static TextStyle titleSmall(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.titleSmall, color, fontWeight);

// //   // ---------------------------------------------------------------
// //   // Body Accessors
// //   // ---------------------------------------------------------------
// //   /// الفقرات الطويلة ومحتوى المدونات
// //   static TextStyle bodyLarge(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.bodyLarge, color, fontWeight);

// //   /// النصوص العادية في الشاشات
// //   static TextStyle bodyMedium(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.bodyMedium, color, fontWeight);

// //   /// التلميحات والنصوص الثانوية
// //   static TextStyle bodySmall(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.bodySmall, color, fontWeight);

// //   // ---------------------------------------------------------------
// //   // Label Accessors
// //   // ---------------------------------------------------------------
// //   /// تسميات الأزرار الكبيرة
// //   static TextStyle labelLarge(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.labelLarge, color, fontWeight);

// //   /// تسميات الأزرار المتوسطة وعناصر القوائم
// //   static TextStyle labelMedium(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.labelMedium, color, fontWeight);

// //   /// التسميات الصغيرة والتلميحات
// //   static TextStyle labelSmall(
// //     BuildContext context, {
// //     Color? color,
// //     FontWeight? fontWeight,
// //   }) => _getStyle(context, (theme) => theme.labelSmall, color, fontWeight);

// //   // ===================================================================
// //   // Helper Method
// //   // ===================================================================
// //   /// دالة مساعدة لاسترجاع الأنماط النصية
// //   static TextStyle _getStyle(
// //     BuildContext context,
// //     TextStyle? Function(TextTheme) selector,
// //     Color? color,
// //     FontWeight? fontWeight,
// //   ) {
// //     final theme = Theme.of(context).textTheme;
// //     return selector(theme)!.copyWith(color: color, fontWeight: fontWeight);
// //   }
// // }



// // // import 'package:flutter/material.dart';
// // // // // // import '../constants/app_colors.dart';

// // // class AppFontFamily {
// // //   static String get font => "cairo";
// // // }

// // // mixin Font implements FontWeight {
// // //   static FontWeight get l => FontWeight.w300;
// // //   static FontWeight get r => FontWeight.w400;
// // //   static FontWeight get sb => FontWeight.w600;
// // //   static FontWeight get b => FontWeight.w700;
// // //   static FontWeight get n => FontWeight.normal;
// // // }


// // // class AppTextStyle {

// // //   static TextTheme get darkTextTheme {
// // //     return TextTheme(
// // //       // Display Styles
// // //       displayLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeDisplayLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.15,
// // //         letterSpacing: -0.5,
// // //       ),
// // //       displayMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeDisplayMedium,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.15,
// // //         letterSpacing: -0.5,
// // //       ),
// // //       displaySmall: TextStyle(
// // //         fontSize: FontSize.fontSizeDisplaySmall,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.15,
// // //         letterSpacing: -0.5,
// // //       ),

// // //       // Headline Styles
// // //       headlineLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeXXLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.2,
// // //       ),
// // //       headlineMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeXLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.2,
// // //       ),
// // //       headlineSmall: TextStyle(
// // //         fontSize: FontSize.fontSizeLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.2,
// // //       ),

// // //       // Title Styles
// // //       titleLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeLarge,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.4,
// // //       ),
// // //       titleMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeMedium,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.4,
// // //         letterSpacing: 0.1,
// // //       ),
// // //       titleSmall: TextStyle(
// // //         fontSize: FontSize.DesignTokensmall,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.4,
// // //         letterSpacing: 0.1,
// // //       ),

// // //       // Body Styles
// // //       bodyLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.5,
// // //         letterSpacing: 0.5,
// // //       ),
// // //       bodyMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeMedium,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.5,
// // //         letterSpacing: 0.25,
// // //       ),
// // //       bodySmall: TextStyle(
// // //         fontSize: FontSize.DesignTokensmall,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textSecondaryDark,
// // //         height: 1.5,
// // //         letterSpacing: 0.4,
// // //       ),

// // //       // Label Styles
// // //       labelLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeLarge,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.5,
// // //         letterSpacing: 0.1,
// // //       ),
// // //       labelMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeMedium,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimaryDark,
// // //         height: 1.5,
// // //         letterSpacing: 0.5,
// // //       ),
// // //       labelSmall: TextStyle(
// // //         fontSize: FontSize.DesignTokensmall,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textSecondaryDark,
// // //         height: 1.5,
// // //         letterSpacing: 0.5,
// // //       ),

// // //       // // Overline
// // //       // overline: TextStyle(
// // //       //   fontSize: FontSize.DesignTokensmall,
// // //       //   fontWeight: Font.r,
// // //       //   fontFamily: AppFontFamily.font,
// // //       //   color: AppColors.textSecondaryDark,
// // //       //   height: 1.5,
// // //       //   letterSpacing: 1.5,
// // //       // ),
// // //     );
// // //   }

// // //   static TextTheme get lightTextTheme {
// // //     return TextTheme(
// // //       // Display Styles
// // //       displayLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeDisplayLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.15,
// // //         letterSpacing: -0.5,
// // //       ),
// // //       displayMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeDisplayMedium,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.15,
// // //         letterSpacing: -0.5,
// // //       ),
// // //       displaySmall: TextStyle(
// // //         fontSize: FontSize.fontSizeDisplaySmall,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.15,
// // //         letterSpacing: -0.5,
// // //       ),

// // //       // Headline Styles
// // //       headlineLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeXXLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.2,
// // //       ),
// // //       headlineMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeXLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.2,
// // //       ),
// // //       headlineSmall: TextStyle(
// // //         fontSize: FontSize.fontSizeLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.2,
// // //       ),

// // //       // Title Styles
// // //       titleLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeLarge,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.4,
// // //       ),
// // //       titleMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeMedium,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.4,
// // //         letterSpacing: 0.1,
// // //       ),
// // //       titleSmall: TextStyle(
// // //         fontSize: FontSize.DesignTokensmall,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.4,
// // //         letterSpacing: 0.1,
// // //       ),

// // //       // Body Styles
// // //       bodyLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeLarge,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.5,
// // //         letterSpacing: 0.5,
// // //       ),
// // //       bodyMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeMedium,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.5,
// // //         letterSpacing: 0.25,
// // //       ),
// // //       bodySmall: TextStyle(
// // //         fontSize: FontSize.DesignTokensmall,
// // //         fontWeight: Font.r,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textSecondary,
// // //         height: 1.5,
// // //         letterSpacing: 0.4,
// // //       ),

// // //       // Label Styles
// // //       labelLarge: TextStyle(
// // //         fontSize: FontSize.fontSizeLarge,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.5,
// // //         letterSpacing: 0.1,
// // //       ),
// // //       labelMedium: TextStyle(
// // //         fontSize: FontSize.fontSizeMedium,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textPrimary,
// // //         height: 1.5,
// // //         letterSpacing: 0.5,
// // //       ),
// // //       labelSmall: TextStyle(
// // //         fontSize: FontSize.DesignTokensmall,
// // //         fontWeight: Font.sb,
// // //         fontFamily: AppFontFamily.font,
// // //         color: AppColors.textSecondary,
// // //         height: 1.5,
// // //         letterSpacing: 0.5,
// // //       ),
// // //     );
// // //   }

// // //   static TextStyle displayLarge(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.displayLarge!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle displayMedium(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.displayMedium!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle displaySmall(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.displaySmall!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle headlineLarge(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.headlineLarge!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle headlineMedium(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.headlineMedium!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle headlineSmall(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.headlineSmall!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle titleLarge(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.titleLarge!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle titleMedium(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.titleMedium!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle titleSmall(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.titleSmall!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle bodyLarge(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.bodyLarge!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle bodyMedium(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.bodyMedium!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle bodySmall(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.bodySmall!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle labelLarge(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.labelLarge!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle labelMedium(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.labelMedium!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   static TextStyle labelSmall(
// // //     BuildContext context, {
// // //     Color? color,
// // //     FontWeight? fontWeight,
// // //   }) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.labelSmall!.copyWith(color: color, fontWeight: fontWeight);
// // //   }

// // //   // Specialized text styles for common UI elements
// // //   static TextStyle appBarTitle(BuildContext context) {
// // //     return Theme.of(context).textTheme.titleLarge!.copyWith(
// // //       fontWeight: FontWeight.w600,
// // //       fontSize: FontSize.fontSizeXLarge,
// // //     );
// // //   }

// // //   static TextStyle buttonText(BuildContext context) {
// // //     return Theme.of(context).textTheme.labelLarge!.copyWith(
// // //       fontWeight: FontWeight.w600,
// // //       color: AppColors.onPrimary,
// // //       letterSpacing: 0.8,
// // //     );
// // //   }

// // //   static TextStyle inputLabel(BuildContext context) {
// // //     return Theme.of(context).textTheme.bodyMedium!.copyWith(
// // //       fontWeight: FontWeight.w500,
// // //       color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
// // //     );
// // //   }

// // //   static TextStyle inputText(BuildContext context) {
// // //     return Theme.of(context).textTheme.bodyLarge!;
// // //   }

// // //   static TextStyle errorText(BuildContext context) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.error);
// // //   }

// // //   static TextStyle successText(BuildContext context) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.bodySmall!.copyWith(color: AppColors.success);
// // //   }

// // //   static TextStyle cardTitle(BuildContext context) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold);
// // //   }

// // //   static TextStyle cardSubtitle(BuildContext context) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.bodyMedium!.copyWith(color: AppColors.textSecondary);
// // //   }

// // //   static TextStyle listItemTitle(BuildContext context) {
// // //     return Theme.of(context).textTheme.titleMedium!;
// // //   }

// // //   static TextStyle listItemSubtitle(BuildContext context) {
// // //     return Theme.of(context).textTheme.bodySmall!;
// // //   }

// // //   static TextStyle dialogTitle(BuildContext context) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold);
// // //   }

// // //   static TextStyle dialogContent(BuildContext context) {
// // //     return Theme.of(context).textTheme.bodyLarge!;
// // //   }

// // //   static TextStyle snackbarText(BuildContext context) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.bodyMedium!.copyWith(color: Colors.white);
// // //   }


// // //   static TextStyle bottomNavText(BuildContext context) {
// // //     return Theme.of(context).textTheme.labelSmall!;
// // //   }

 

// // //   // Text styles for specific contexts
// // //   static TextStyle authTitle(BuildContext context) {
// // //     return Theme.of(context).textTheme.headlineMedium!.copyWith(
// // //       fontWeight: FontWeight.bold,
// // //       color: Theme.of(context).colorScheme.primary,
// // //     );
// // //   }

// // //   static TextStyle authSubtitle(BuildContext context) {
// // //     return Theme.of(context).textTheme.bodyLarge!.copyWith(
// // //       color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
// // //     );
// // //   }

// // //   static TextStyle profileName(BuildContext context) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold);
// // //   }

// // //   static TextStyle profileEmail(BuildContext context) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.bodyMedium!.copyWith(color: AppColors.textSecondary);
// // //   }

// // //   static TextStyle productTitle(BuildContext context) {
// // //     return Theme.of(
// // //       context,
// // //     ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold);
// // //   }

// // //   static TextStyle productPrice(BuildContext context) {
// // //     return Theme.of(context).textTheme.titleMedium!.copyWith(
// // //       fontWeight: FontWeight.bold,
// // //       color: Theme.of(context).colorScheme.primary,
// // //     );
// // //   }

// // //   static TextStyle sectionHeader(BuildContext context) {
// // //     return Theme.of(context).textTheme.titleLarge!.copyWith(
// // //       fontWeight: FontWeight.bold,
// // //       color: Theme.of(context).colorScheme.primary,
// // //     );
// // //   }

// // //   static TextStyle emptyStateText(BuildContext context) {
// // //     return Theme.of(context).textTheme.bodyLarge!.copyWith(
// // //       color: AppColors.textSecondary,
// // //       fontWeight: FontWeight.w500,
// // //     );
// // //   }


// // // }
   
