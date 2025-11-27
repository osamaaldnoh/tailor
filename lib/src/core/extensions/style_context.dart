import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/app_colors.dart';
import 'package:tailoring/src/core/constants/constants.dart';

extension StyleContextExtension on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;
  bool get isDark => Theme.of(this).colorScheme.brightness == Brightness.dark;
  Color get textSecondary =>
      isDark ? AppColorsDark.textSecondary : AppColorsLight.textSecondary;

  TextStyle get displayLarge => textTheme.displayLarge!;
  TextStyle get displayMedium => textTheme.displayMedium!;
  TextStyle get displaySmall => textTheme.displaySmall!;

  TextStyle get headlineLarge => textTheme.headlineLarge!;

  TextStyle get headlineMedium => textTheme.headlineMedium!;
  TextStyle get subHeadlineMedium =>
      textTheme.headlineMedium!.copyWith(color: textSecondary);

  TextStyle get headlineSmall => textTheme.headlineSmall!;
  TextStyle get subHeadlineSmall =>
      textTheme.headlineSmall!.copyWith(color: textSecondary);
  TextStyle get titleLarge => textTheme.titleLarge!;
  TextStyle get subTitleLarge =>
      textTheme.titleLarge!.copyWith(color: textSecondary);
  TextStyle get titleMedium => textTheme.titleMedium!;
  TextStyle get subTitleMedium =>
      textTheme.titleMedium!.copyWith(color: textSecondary);
  TextStyle get titleSmall => textTheme.titleSmall!;
  TextStyle get subTitleSmall =>
      textTheme.titleSmall!.copyWith(color: textSecondary);
  TextStyle get bodyLarge => textTheme.bodyLarge!;
  TextStyle get subBodyLarge =>
      textTheme.bodyLarge!.copyWith(color: textSecondary);
  TextStyle get bodyMedium => textTheme.bodyMedium!;
  TextStyle get subBodyMedium =>
      textTheme.bodyMedium!.copyWith(color: textSecondary);
  TextStyle get bodySmall => textTheme.bodySmall!;
  TextStyle get subBodySmall =>
      textTheme.bodySmall!.copyWith(color: textSecondary);
  TextStyle get labelLarge => textTheme.labelLarge!;
  TextStyle get subLabelLarge =>
      textTheme.labelLarge!.copyWith(color: textSecondary);
  TextStyle get labelMedium => textTheme.labelMedium!;
  TextStyle get subLabelMedium =>
      textTheme.labelMedium!.copyWith(color: textSecondary);
  TextStyle get labelSmall => textTheme.labelSmall!;
  TextStyle get subLabelSmall =>
      textTheme.labelSmall!.copyWith(color: textSecondary);

  TextStyle get xsLabelSmall =>
      textTheme.labelSmall!.copyWith(fontSize: DesignTokens.fontSizeXs);
  TextStyle get xsSubLabelSmall => textTheme.labelSmall!.copyWith(
    fontSize: DesignTokens.fontSizeXs,
    color: textSecondary,
  );
}
