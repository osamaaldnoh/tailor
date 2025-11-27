import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/app_colors.dart';
import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';

extension ContextExtensions on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  double get statusBarHeight => MediaQuery.of(this).padding.top;
  double get bottomBarHeight => MediaQuery.of(this).padding.bottom;

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // Colors
  ColorScheme get appColors => Theme.of(this).colorScheme;

  Color get primaryColor => appColors.primary;
  Color get onPrimary => appColors.onPrimary;
  Color get bgDark => appColors.primaryContainer;
  Color get primaryContainer => appColors.primaryContainer;
  Color get transparent => Colors.transparent;

  Color get background => appColors.background;
  Color get onBackground => appColors.onBackground;

  // Color get bgColor => appColors.surface;
  Color get bgLight => appColors.onSurface;
  Color get textPrimary => appColors.surfaceVariant;
  Color get textSecondaryColor => appColors.onSurfaceVariant;
  Color get textDisabledColor => AppColorsLight.textDisabled;

  Color get iconColors => AppColorsLight.iconColors;
  Color get lightIconColors => AppColorsLight.lightIconColors;

  Color get successColor => AppColorsLight.success;

  Color get errorColor => appColors.error;
  Color get onErrorColor => appColors.onError;
  Color get outlineColor => appColors.outline;

  // Spacing helpers
  SizedBox get spaceXXS =>
      const SizedBox.square(dimension: DesignTokens.spaceXXS);
  SizedBox get spaceXS =>
      const SizedBox.square(dimension: DesignTokens.spaceXS);
  SizedBox get spaceS => const SizedBox.square(dimension: DesignTokens.spaceS);
  SizedBox get spaceM => const SizedBox.square(dimension: DesignTokens.spaceM);
  SizedBox get spaceL => const SizedBox.square(dimension: DesignTokens.spaceL);
  SizedBox get spaceXL =>
      const SizedBox.square(dimension: DesignTokens.spaceXL);

  // Edge insets helpers
  EdgeInsets get paddingXXS => const EdgeInsets.all(DesignTokens.spaceXXS);
  EdgeInsets get paddingXS => const EdgeInsets.all(DesignTokens.spaceXS);
  EdgeInsets get paddingS => const EdgeInsets.all(DesignTokens.spaceS);
  EdgeInsets get paddingM => const EdgeInsets.all(DesignTokens.spaceM);

  // Radius helpers
  BorderRadius get radiusXS => BorderRadius.circular(DesignTokens.radiusXS);
  BorderRadius get radiusS => BorderRadius.circular(DesignTokens.radiusS);
  BorderRadius get radiusM => BorderRadius.circular(DesignTokens.radiusM);
  BorderRadius get radiusL => BorderRadius.circular(DesignTokens.radiusL);

  void pushNamed(String routeName, {Object? arguments}) {
    Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  void pop([dynamic result]) {
    Navigator.of(this).pop(result);
  }

  Future<T?> showAppDialog<T>(Widget dialog) =>
      showDialog<T>(context: this, builder: (_) => dialog);
  Future<T?> showCupertinoModalPopupDialog<T>(Widget dialog) =>
      showCupertinoModalPopup<T>(context: this, builder: (_) => dialog);
}

// import 'package:flutter/material.dart';

// extension ContextExtensions on BuildContext {
//   double get screenWidth => MediaQuery.of(this).size.width;
//   double get screenHeight => MediaQuery.of(this).size.height;

//   TextTheme get textTheme => Theme.of(this).textTheme;
//   ColorScheme get colorScheme => Theme.of(this).colorScheme;

//   void showSnackbar(String message, {bool isError = true}) {
//     ScaffoldMessenger.of(this).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: isError ? Colors.red : Colors.green,
//       ),
//     );
//   }

//   void push(Widget page) {
//     Navigator.of(this).push(MaterialPageRoute(builder: (_) => page));
//   }

//   void pushReplacement(Widget page) {
//     Navigator.of(this).pushReplacement(MaterialPageRoute(builder: (_) => page));
//   }

//   void pop() {
//     Navigator.of(this).pop();
//   }
// }
