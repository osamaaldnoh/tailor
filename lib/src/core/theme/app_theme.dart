import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/app_colors.dart';
import 'package:tailoring/src/core/constants/dimensions/app_radius.dart';
import 'package:tailoring/src/core/constants/dimensions/app_spacing.dart';
import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';
import 'package:tailoring/src/core/constants/text_styles.dart';

class AppTheme {
  static ThemeData get lightTheme => _buildTheme(_lightColorScheme);
  static ThemeData get darkTheme => _buildTheme(_darkColorScheme);

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    final bool isDark = colorScheme.brightness == Brightness.dark;
    final textTheme =
        isDark ? AppTextTheme.darkTextTheme : AppTextTheme.lightTextTheme;
    final customColors = isDark ? _darkCustomColors : _lightCustomColors;

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: colorScheme.background,
      colorScheme: colorScheme,

      // primaryColor: colorScheme.primary,
      // highlightColor: colorScheme.background,
      // cardColor: colorScheme.onBackground,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      fontFamily: 'Cairo',
      visualDensity: VisualDensity.adaptivePlatformDensity,
      extensions: <ThemeExtension<dynamic>>[customColors],
      appBarTheme: _appBarTheme(colorScheme, textTheme),
      bottomAppBarTheme: _bottomAppBarTheme(),
      bottomNavigationBarTheme: _bottomNavigationBarTheme(colorScheme),
      bottomSheetTheme: _bottomSheetTheme(),
      cardTheme: _cardTheme(colorScheme),
      checkboxTheme: _checkboxTheme(colorScheme),
      chipTheme: _chipTheme(colorScheme),
      dialogTheme: _dialogTheme(),
      dividerTheme: _dividerTheme(colorScheme),
      elevatedButtonTheme: _elevatedButtonTheme(colorScheme, textTheme),
      filledButtonTheme: _filledButtonTheme(colorScheme),
      floatingActionButtonTheme: _floatingActionButtonTheme(colorScheme),
      iconButtonTheme: _iconButtonTheme(colorScheme),
      inputDecorationTheme: _inputDecorationTheme(colorScheme, textTheme),
      listTileTheme: _listTileTheme(colorScheme, textTheme),
      navigationBarTheme: _navigationBarTheme(colorScheme),
      outlinedButtonTheme: _outlinedButtonTheme(colorScheme, textTheme),
      snackBarTheme: _snackBarTheme(colorScheme),
      tabBarTheme: _tabBarTheme(colorScheme),
      textButtonTheme: _textButtonTheme(colorScheme, textTheme),
      dropdownMenuTheme: _dropdownMenuTheme(colorScheme, textTheme),
      indicatorColor: colorScheme.primary,
    );
  }

  // نظام الألوان
  static ColorScheme get _lightColorScheme => ColorScheme.light(
    primary: AppColorsLight.primary,
    onPrimary: AppColorsLight.onPrimary,
    primaryContainer: AppColorsLight.bgLight,
    // primaryContainer: AppColorsLight.bgDark,
    secondary: AppColorsLight.primary,
    onSecondary: AppColorsLight.onPrimary,
    secondaryContainer: AppColorsLight.primaryContainer,
    background: AppColorsLight.bgDark,
    onBackground: AppColorsLight.bgColor,
    surface: AppColorsLight.bgColor,
    onSurface: AppColorsLight.bgLight,
    surfaceVariant: AppColorsLight.textPrimary,
    onSurfaceVariant: AppColorsLight.textSecondary,
    onPrimaryContainer: AppColorsLight.textPrimary,
    error: AppColorsLight.error,
    onError: AppColorsLight.onError,
    outline: AppColorsLight.outline,
    // primary: AppColorsLight.primary,
    // onPrimary: AppColorsLight.onPrimary,
    // primaryContainer: AppColorsLight.primaryContainer,
    // secondary: AppColorsLight.primary.withOpacity(0.8),
    // onSecondary: AppColorsLight.onPrimary,
    // secondaryContainer: AppColorsLight.primaryContainer.withOpacity(0.2),
    // onSecondaryContainer: AppColorsLight.textPrimary,
    // error: AppColorsLight.error,
    // onError: AppColorsLight.onError,
    // background: AppColorsLight.bgDark,
    // onBackground: AppColorsLight.bgColor,
    // surface: AppColorsLight.bgLight,
    // onSurface: AppColorsLight.textPrimary,
    // outline: AppColorsLight.outline,
  );
  // // نظام الألوان
  // static ColorScheme get _lightColorScheme => const ColorScheme.light(
  //   primary: AppColorsLight.primary,
  //   onPrimary: AppColorsLight.onPrimary,
  //   primaryContainer: AppColorsLight.bgDark,
  //   secondary: AppColorsLight.primary,
  //   onSecondary: AppColorsLight.onPrimary,
  //   secondaryContainer: AppColorsLight.primaryContainer,
  //   background: AppColorsLight.bgDark,
  //   onBackground: AppColorsLight.bgColor,
  //   surface: AppColorsLight.bgColor,
  //   onSurface: AppColorsLight.bgLight,
  //   surfaceVariant: AppColorsLight.textPrimary,
  //   onSurfaceVariant: AppColorsLight.textSecondary,
  //   onPrimaryContainer: AppColorsLight.primary,
  //   error: AppColorsLight.error,
  //   onError: AppColorsLight.onError,
  //   outline: AppColorsLight.outline,
  // );

  static ColorScheme get _darkColorScheme => const ColorScheme.dark(
    primary: AppColorsDark.primary,
    onPrimary: AppColorsDark.onPrimary,
    primaryContainer: AppColorsDark.bgLight,
    // primaryContainer: AppColorsDark.bgDark,
    secondary: AppColorsDark.primary,
    onSecondary: AppColorsDark.onPrimary,
    secondaryContainer: AppColorsDark.primaryContainer,
    background: AppColorsDark.bgDark,
    onBackground: AppColorsDark.bgColor,
    surface: AppColorsDark.bgColor,
    onSurface: AppColorsDark.bgLight,
    surfaceVariant: AppColorsDark.textPrimary,
    onSurfaceVariant: AppColorsDark.textSecondary,
    onPrimaryContainer: AppColorsDark.textPrimary,
    error: AppColorsDark.error,
    onError: AppColorsDark.onError,
    outline: AppColorsDark.outline,
  );

  // ألوان مخصصة
  static CustomColors get _lightCustomColors => const CustomColors(
    shimmerBase: AppColorsLight.shimmerBase,
    shimmerHighlight: AppColorsLight.shimmerHighlight,
    success: AppColorsLight.success,
    warning: AppColorsLight.warning,
    info: AppColorsLight.info,
  );

  static CustomColors get _darkCustomColors => const CustomColors(
    shimmerBase: AppColorsDark.shimmerBase,
    shimmerHighlight: AppColorsDark.shimmerHighlight,
    success: AppColorsDark.success,
    warning: AppColorsDark.warning,
    info: AppColorsDark.info,
  );

  // تفاصيل تصميم المكونات
  static AppBarTheme _appBarTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return AppBarTheme(
      backgroundColor: colorScheme.background,
      foregroundColor: colorScheme.onSurface,
      elevation: DesignTokens.elevationNone,
      centerTitle: true,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeights.semiBold,
      ),
      iconTheme: IconThemeData(
        color: colorScheme.onPrimary,
        size: DesignTokens.sizeIconS,
      ),
    );
  }

  static BottomAppBarTheme _bottomAppBarTheme() {
    return BottomAppBarTheme(
      elevation: DesignTokens.elevationMedium,
      height: DesignTokens.bottomNavBarHeight,
    );
  }

  static BottomNavigationBarThemeData _bottomNavigationBarTheme(
    ColorScheme colorScheme,
  ) {
    return BottomNavigationBarThemeData(
      backgroundColor: colorScheme.onBackground,
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: colorScheme.onSurfaceVariant,
      selectedIconTheme: IconThemeData(
        color: colorScheme.primary,
        size: DesignTokens.sizeIconS,
      ),
      unselectedIconTheme: IconThemeData(
        color: colorScheme.onSurfaceVariant,
        size: DesignTokens.sizeIconS,
      ),
      type: BottomNavigationBarType.fixed,
    );
  }

  static DropdownMenuThemeData _dropdownMenuTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return DropdownMenuThemeData(
      menuStyle: MenuStyle(
        backgroundColor: MaterialStateProperty.all(colorScheme.surface),
        elevation: MaterialStateProperty.all(DesignTokens.elevationMedium),
        shadowColor: MaterialStateProperty.all(colorScheme.shadow),
        surfaceTintColor: MaterialStateProperty.all(Colors.transparent),
        shape: MaterialStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignTokens.radiusM),
          ),
        ),
      ),
      textStyle: textTheme.headlineSmall,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        contentPadding: AppSpacing.inputField,
        hintStyle: textTheme.titleMedium?.apply(
          color: colorScheme.onSurfaceVariant,
        ),
        labelStyle: textTheme.titleMedium?.apply(
          color: colorScheme.onSurfaceVariant,
        ),
        fillColor: colorScheme.onBackground,
        border: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: DesignTokens.borderWidthThick,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: BorderSide(
            color: colorScheme.error,
            width: DesignTokens.borderWidthThick,
          ),
        ),
      ),
    );
  }

  static BottomSheetThemeData _bottomSheetTheme() {
    return BottomSheetThemeData(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(DesignTokens.radiusXL),
        ),
      ),
    );
  }

  static CardTheme _cardTheme(ColorScheme colorScheme) {
    return CardTheme(
      color: colorScheme.onBackground,
      elevation: DesignTokens.elevationNone,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
    );
  }

  static CheckboxThemeData _checkboxTheme(ColorScheme colorScheme) {
    return CheckboxThemeData(
      fillColor: MaterialStateProperty.resolveWith((states) {
        return states.contains(MaterialState.selected)
            ? colorScheme.primary
            : null;
      }),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusXS),
      ),
    );
  }

  static DialogTheme _dialogTheme() {
    return DialogTheme(
      shape: RoundedRectangleBorder(borderRadius: AppRadius.dialog),
    );
  }

  static DividerThemeData _dividerTheme(ColorScheme colorScheme) {
    return DividerThemeData(
      color: colorScheme.outline.withOpacity(0.3),
      thickness: DesignTokens.borderWidthNormal,
      space: DesignTokens.spaceM,
    );
  }

  static ElevatedButtonThemeData _elevatedButtonTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        disabledBackgroundColor: colorScheme.surface.withOpacity(0.9),
        disabledForegroundColor: colorScheme.onSurface.withOpacity(0.38),

        padding: AppSpacing.button,
        textStyle: textTheme.titleLarge,
        // textStyle: textTheme.labelLarge,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        elevation: DesignTokens.elevationMedium,
        minimumSize: const Size.fromHeight(DesignTokens.buttonHeight),
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }

  static FilledButtonThemeData _filledButtonTheme(ColorScheme colorScheme) {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        padding: AppSpacing.button,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
      ),
    );
  }

  static FloatingActionButtonThemeData _floatingActionButtonTheme(
    ColorScheme colorScheme,
  ) {
    return FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusM),
      ),
    );
  }

  static IconButtonThemeData _iconButtonTheme(ColorScheme colorScheme) {
    return IconButtonThemeData(
      style: IconButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
      ),
    );
  }

  static InputDecorationTheme _inputDecorationTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.onBackground,
      contentPadding: AppSpacing.inputField,
      hintStyle: textTheme.titleMedium?.apply(
        color: colorScheme.onSurfaceVariant,
      ),
      labelStyle: textTheme.titleMedium?.apply(
        color: colorScheme.onSurfaceVariant,
      ),
      prefixIconColor: colorScheme.onSurfaceVariant,
      suffixIconColor: colorScheme.onSurfaceVariant,

      // prefixIconColor: colorScheme.primary,
      // suffixIconColor: colorScheme.primary,
      errorStyle: TextStyle(
        color: colorScheme.error,
        fontSize: DesignTokens.fontSizeSm,
      ),
      border: OutlineInputBorder(
        borderRadius: AppRadius.input,
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.input,
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.input,
        borderSide: BorderSide(
          color: colorScheme.primary,
          width: DesignTokens.borderWidthThick,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.input,
        borderSide: BorderSide(color: colorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: AppRadius.input,
        borderSide: BorderSide(
          color: colorScheme.error,
          width: DesignTokens.borderWidthThick,
        ),
      ),
    );
  }

  static ListTileThemeData _listTileTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return ListTileThemeData(
      titleTextStyle: textTheme.titleLarge,
      subtitleTextStyle: textTheme.bodySmall?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
    );
  }

  static NavigationBarThemeData _navigationBarTheme(ColorScheme colorScheme) {
    return NavigationBarThemeData(
      backgroundColor: colorScheme.surface,
      indicatorColor: colorScheme.primaryContainer,
      labelTextStyle: MaterialStateProperty.resolveWith((states) {
        return TextStyle(
          color:
              states.contains(MaterialState.selected)
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
          fontWeight:
              states.contains(MaterialState.selected)
                  ? FontWeights.semiBold
                  : FontWeight.normal,
        );
      }),
    );
  }

  static ChipThemeData _chipTheme(ColorScheme colorScheme) {
    return ChipThemeData(
      backgroundColor: colorScheme.surfaceVariant,
      deleteIconColor: colorScheme.error,
      disabledColor: colorScheme.onSurface.withOpacity(0.12),
      selectedColor: colorScheme.primaryContainer,
      surfaceTintColor: Colors.transparent,
      elevation: DesignTokens.elevationLow,
      labelPadding: EdgeInsets.symmetric(horizontal: DesignTokens.spaceS),
      padding: EdgeInsets.symmetric(horizontal: DesignTokens.spaceXS),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusS),
      ),
      labelStyle: TextStyle(
        color: colorScheme.onSurface,
        fontSize: DesignTokens.fontSizeSm,
      ),
      secondaryLabelStyle: TextStyle(
        color: colorScheme.onSecondaryContainer,
        fontSize: DesignTokens.fontSizeSm,
      ),
      iconTheme: IconThemeData(
        color: colorScheme.primary,
        size: DesignTokens.sizeIconXxxS,
      ),
    );
  }

  static OutlinedButtonThemeData _outlinedButtonTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.primary,
        padding: AppSpacing.button,
        side: BorderSide(
          color: colorScheme.primary,
          width: DesignTokens.borderWidthNormal,
        ),
        minimumSize: const Size.fromHeight(DesignTokens.buttonHeight),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        textStyle: textTheme.titleLarge,
        // textStyle: textTheme.labelLarge,
      ),
    );
  }

  static SnackBarThemeData _snackBarTheme(ColorScheme colorScheme) {
    return SnackBarThemeData(
      backgroundColor: colorScheme.inverseSurface,
      contentTextStyle: TextStyle(color: colorScheme.onInverseSurface),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusS),
      ),
    );
  }

  static TabBarTheme _tabBarTheme(ColorScheme colorScheme) {
    return TabBarTheme(
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(DesignTokens.radiusM),
        color: colorScheme.primaryContainer,
      ),
      labelColor: colorScheme.primary,
      unselectedLabelColor: colorScheme.onSurfaceVariant,
    );
  }

  static TextButtonThemeData _textButtonTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        // backgroundColor: colorScheme.primary,
        // foregroundColor: colorScheme.onPrimary,
        // disabledBackgroundColor: colorScheme.surface.withOpacity(0.9),
        // disabledForegroundColor: colorScheme.onSurface.withOpacity(0.38),
        // padding: AppSpacing.button,
        // textStyle: textTheme.labelLarge!,
        // .apply(color: colorScheme.onPrimary)
        // shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        elevation: DesignTokens.elevationMedium,
        // visualDensity:
        //     VisualDensity
        //         .adaptivePlatformDensity,
        // minimumSize: const Size.fromHeight(DesignTokens.buttonHeight),
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: colorScheme.primary,
        disabledBackgroundColor: colorScheme.surface.withOpacity(0.9),
        disabledForegroundColor: colorScheme.onSurface.withOpacity(0.38),
        padding: AppSpacing.button,
        textStyle: textTheme.titleLarge,
        // textStyle: textTheme.labelLarge!.apply(color: colorScheme.primary),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        minimumSize: const Size.fromHeight(DesignTokens.buttonHeight),
        // minimumSize: const Size(64, 45),
        // maximumSize: const Size(double.infinity, 55),
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
    );
  }
}

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color success;
  final Color warning;
  final Color info;

  const CustomColors({
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.success,
    required this.warning,
    required this.info,
  });

  @override
  ThemeExtension<CustomColors> copyWith({
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? success,
    Color? warning,
    Color? info,
  }) {
    return CustomColors(
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
    );
  }

  @override
  ThemeExtension<CustomColors> lerp(
    ThemeExtension<CustomColors>? other,
    double t,
  ) {
    if (other is! CustomColors) return this;

    return CustomColors(
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t)!,
      shimmerHighlight:
          Color.lerp(shimmerHighlight, other.shimmerHighlight, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
    );
  }
}
