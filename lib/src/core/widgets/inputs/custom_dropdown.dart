import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:tailoring/src/core/constants/app_icons.dart';
import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';
import 'package:tailoring/src/core/enums/input_variant.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/padding_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';

class CustomDropdown<T> extends StatelessWidget {
  final List<T> items;
  final T? value;
  final String? hint;
  final String? label;
  final void Function(T?)? onChanged;
  final String Function(T)? itemBuilder;
  final bool enabled;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextStyle? style;
  final TextStyle? titleStyle;
  final String? title;
  final bool isRequired;
  final double? menuRadius;
  final double? borderRadius;
  final double? marginTop;

  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final bool showBorder;
  final EdgeInsetsGeometry? contentPadding;

  // New properties for variant support
  final DSInputVariant variant;
  final String? helperText;
  final String? errorText;
  final bool isDense;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final TextStyle? inputStyle;

  const CustomDropdown({
    super.key,
    required this.items,
    this.value,
    this.hint,
    this.label,
    this.onChanged,
    required this.itemBuilder,
    this.enabled = true,
    this.prefixIcon,
    this.suffixIcon,
    this.style,
    this.titleStyle,
    this.title,
    this.isRequired = false,
    this.menuRadius,
    this.borderRadius,
    this.marginTop,
    this.contentPadding,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.showBorder = true,
    this.variant = DSInputVariant.outlined,
    this.helperText,
    this.errorText,
    this.isDense = true,
    this.labelStyle,
    this.hintStyle,
    this.errorStyle,
    this.inputStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(top: marginTop ?? 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) _buildTitle(context, theme),
          DropdownButtonFormField2<T>(
            value: items.contains(value) ? value : null,
            isExpanded: true,
            items:
                items.map((T item) {
                  return DropdownMenuItem<T>(
                    value: item,
                    child: Text(
                      itemBuilder!(item),
                      style: _getInputStyle(context),
                    ),
                  );
                }).toList(),
            onChanged: enabled ? onChanged : null,
            decoration: _buildInputDecoration(context, theme),
            iconStyleData: IconStyleData(
              icon:
                  suffixIcon ??
                  const CustomIconWidget(icon: AppIcons.chevronDown, size: 12),
            ),

            dropdownStyleData: DropdownStyleData(
              maxHeight: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(menuRadius ?? 12),
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              elevation: 2,
              offset: const Offset(0, -4),
            ),
            menuItemStyleData: const MenuItemStyleData(
              padding: EdgeInsets.symmetric(horizontal: 10),
            ),
            hint:
                hint != null
                    ? Text(hint!, style: _getHintStyle(context))
                    : null,
          ),
          if (helperText != null) _buildHelperText(context, theme),
        ],
      ),
    );
  }

  Widget _buildTitle(BuildContext context, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: title,
            style: titleStyle ?? context.subLabelMedium,
            children: [
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: theme.colorScheme.error),
                ),
            ],
          ),
        ),
        const SizedBox(height: DesignTokens.spaceS),
      ],
    );
  }

  Widget _buildHelperText(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(top: DesignTokens.spaceXS),
      child: Text(
        helperText!,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(BuildContext context, ThemeData theme) {
    final colorScheme = theme.colorScheme;

    return InputDecoration(
      labelText: label,
      hintText: hint,
      errorText: errorText,
      prefixIcon: prefixIcon,
      suffixIcon: null,
      filled: _shouldFill(),
      fillColor: _getFillColor(context, colorScheme),
      contentPadding: contentPadding ?? _getContentPadding(),
      isDense: isDense,
      errorMaxLines: 3,
      suffixIconConstraints: const BoxConstraints(minHeight: 20, minWidth: 40),
      prefixIconConstraints: const BoxConstraints(minHeight: 20, minWidth: 40),
      border: _buildBorder(colorScheme),
      enabledBorder: _buildBorder(colorScheme),
      focusedBorder: _buildFocusedBorder(colorScheme),
      errorBorder: _buildErrorBorder(colorScheme),
      focusedErrorBorder: _buildFocusedErrorBorder(colorScheme),
      disabledBorder: _buildDisabledBorder(colorScheme),
      labelStyle: _getLabelStyle(context),
      hintStyle: _getHintStyle(context),
      errorStyle: _getErrorStyle(context),
    );
  }

  bool _shouldFill() {
    return variant == DSInputVariant.filled;
  }

  Color? _getFillColor(BuildContext context, ColorScheme scheme) {
    if (!_shouldFill()) return Colors.transparent;

    if (!enabled) {
      return scheme.onSurface.withOpacity(0.12);
    }

    return fillColor ?? scheme.onBackground;
  }

  EdgeInsetsGeometry _getContentPadding() {
    switch (variant) {
      case DSInputVariant.underlined:
        return const EdgeInsets.symmetric(
          horizontal: DesignTokens.spaceM,
          vertical: DesignTokens.spacexM,
        );
      default:
        return const EdgeInsets.symmetric(
          horizontal: DesignTokens.spaceM,
          vertical: DesignTokens.spacexM,
        );
    }
  }

  TextStyle _getInputStyle(BuildContext context) {
    final baseStyle = inputStyle ?? context.titleLarge;

    if (!enabled) {
      return baseStyle.copyWith(color: context.textDisabledColor);
    }

    return baseStyle.copyWith(color: context.textPrimary);
  }

  TextStyle _getLabelStyle(BuildContext context) {
    final baseStyle = labelStyle ?? context.titleMedium;

    if (!enabled) {
      return baseStyle.copyWith(color: context.textDisabledColor);
    }

    return baseStyle.copyWith(color: context.textSecondary);
  }

  TextStyle _getHintStyle(BuildContext context) {
    final baseStyle = hintStyle ?? context.subBodyMedium;

    if (!enabled) {
      return baseStyle.copyWith(color: context.textDisabledColor);
    }

    return baseStyle.copyWith(color: context.textSecondary);
  }

  TextStyle _getErrorStyle(BuildContext context) {
    return errorStyle ?? context.bodySmall.copyWith(color: context.errorColor);
  }

  InputBorder _buildBorder(ColorScheme scheme) {
    final borderColor = this.borderColor ?? scheme.outline;

    switch (variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide.none,
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: borderColor,
            width: DesignTokens.borderWidthNormal,
          ),
        );

      case DSInputVariant.underlined:
        return UnderlineInputBorder(
          borderSide: BorderSide(
            color: borderColor,
            width: DesignTokens.borderWidthNormal,
          ),
        );

      case DSInputVariant.transparent:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide.none,
        );
    }
  }

  InputBorder _buildFocusedBorder(ColorScheme scheme) {
    final focusedColor = focusedBorderColor ?? scheme.primary;

    switch (variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: focusedColor,
            width: DesignTokens.borderWidthThick,
          ),
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: focusedColor,
            width: DesignTokens.borderWidthThick,
          ),
        );

      case DSInputVariant.underlined:
        return UnderlineInputBorder(
          borderSide: BorderSide(
            color: focusedColor,
            width: DesignTokens.borderWidthThick,
          ),
        );

      case DSInputVariant.transparent:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: focusedColor,
            width: DesignTokens.borderWidthThick,
          ),
        );
    }
  }

  InputBorder _buildErrorBorder(ColorScheme scheme) {
    switch (variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthNormal,
          ),
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthNormal,
          ),
        );

      case DSInputVariant.underlined:
        return UnderlineInputBorder(
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthNormal,
          ),
        );

      case DSInputVariant.transparent:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthNormal,
          ),
        );
    }
  }

  InputBorder _buildFocusedErrorBorder(ColorScheme scheme) {
    switch (variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthThick,
          ),
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthThick,
          ),
        );

      case DSInputVariant.underlined:
        return UnderlineInputBorder(
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthThick,
          ),
        );

      case DSInputVariant.transparent:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthThick,
          ),
        );
    }
  }

  InputBorder _buildDisabledBorder(ColorScheme scheme) {
    switch (variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide.none,
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide(
            color: scheme.outline.withOpacity(0.1),
            width: DesignTokens.borderWidthNormal,
          ),
        );

      case DSInputVariant.underlined:
        return UnderlineInputBorder(
          borderSide: BorderSide(
            color: scheme.outline.withOpacity(0.1),
            width: DesignTokens.borderWidthNormal,
          ),
        );

      case DSInputVariant.transparent:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? DesignTokens.radiusS,
          ),
          borderSide: BorderSide.none,
        );
    }
  }
}

// import 'package:flutter/material.dart';
// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:tailoring/src/core/constants/app_icons.dart';
// import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';

// class CustomDropdown<T> extends StatelessWidget {
//   final List<T> items;
//   final T? value;
//   final String? hint;
//   final String? label;
//   final void Function(T?)? onChanged;
//   final String Function(T)? itemBuilder;
//   final bool enabled;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;
//   final TextStyle? style;
//   final TextStyle? titleStyle;
//   final String? title;
//   final bool isRequired;
//   final double? menuRadius;
//   final double? borderRadius;
//   final double? marginTop;

//   final Color? fillColor;
//   final Color? borderColor;
//   final bool showBorder;
//   final EdgeInsetsGeometry? contentPadding;

//   const CustomDropdown({
//     super.key,
//     required this.items,
//     this.value,
//     this.hint,
//     this.label,
//     this.onChanged,
//     required this.itemBuilder,
//     this.enabled = true,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.style,
//     this.titleStyle,
//     this.title,
//     this.isRequired = false,
//     this.menuRadius,
//     this.borderRadius,
//     this.marginTop,
//     this.contentPadding,
//     this.fillColor,
//     this.borderColor,
//     this.showBorder = true,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Padding(
//       padding: EdgeInsets.only(top: marginTop ?? 8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (title != null) _buildTitle(context, theme),
//           DropdownButtonFormField2<T>(
//             value: items.contains(value) ? value : null,
//             isExpanded: true,
//             items:
//                 items.map((T item) {
//                   return DropdownMenuItem<T>(
//                     value: item,
//                     child: Text(
//                       itemBuilder!(item),
//                       style: style ?? theme.textTheme.bodyLarge,
//                     ),
//                   );
//                 }).toList(),
//             onChanged: enabled ? onChanged : null,
//             decoration: _buildInputDecoration(context, theme),
//             iconStyleData: IconStyleData(
//               icon:
//                   suffixIcon ??
//                   const CustomIconWidget(icon: AppIcons.chevronDown, size: 12),
//             ),

//             dropdownStyleData: DropdownStyleData(
//               maxHeight: 150,

//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(menuRadius ?? 12),
//                 color: Theme.of(context).cardColor,
//               ),
//               elevation: 2,
//               offset: const Offset(0, -4),
//             ),
//             menuItemStyleData: const MenuItemStyleData(
//               padding: EdgeInsets.symmetric(horizontal: 16),
//             ),
//             hint: hint != null ? Text(hint!) : null,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTitle(BuildContext context, ThemeData theme) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         RichText(
//           text: TextSpan(
//             text: title,
//             style: titleStyle ?? theme.textTheme.bodyMedium,
//             children: [
//               if (isRequired)
//                 TextSpan(
//                   text: ' *',
//                   style: TextStyle(color: theme.colorScheme.error),
//                 ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//       ],
//     );
//   }

//   InputDecoration _buildInputDecoration(BuildContext context, ThemeData theme) {
//     return InputDecoration(
//       labelText: label,
//       hintText: hint,
//       prefixIcon: prefixIcon,
//       suffixIcon: null,
//       filled: true,
//       fillColor:
//           fillColor ??
//           theme.inputDecorationTheme.fillColor ??
//           theme.colorScheme.onBackground,
//       // contentPadding:
//       //     contentPadding ??
//       //     const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       border: _buildBorder(theme),
//       enabledBorder: _buildBorder(theme),
//       focusedBorder: _buildFocusedBorder(theme),
//       errorBorder: _buildErrorBorder(theme),
//       focusedErrorBorder: _buildFocusedErrorBorder(theme),
//       // isDense: true,
//     );
//   }

//   InputBorder _buildBorder(ThemeData theme) {
//     if (!showBorder) return InputBorder.none;

//     return OutlineInputBorder(
//       borderRadius: BorderRadius.circular(borderRadius ?? 12),
//       borderSide: BorderSide(
//         color: borderColor ?? theme.colorScheme.outline.withOpacity(0.3),
//       ),
//     );
//   }

//   InputBorder _buildFocusedBorder(ThemeData theme) {
//     if (!showBorder) return InputBorder.none;

//     return OutlineInputBorder(
//       borderRadius: BorderRadius.circular(borderRadius ?? 12),
//       borderSide: BorderSide(
//         color: borderColor ?? theme.colorScheme.primary,
//         width: 1.5,
//       ),
//     );
//   }

//   InputBorder _buildErrorBorder(ThemeData theme) {
//     return OutlineInputBorder(
//       borderRadius: BorderRadius.circular(borderRadius ?? 12),
//       borderSide: BorderSide(color: theme.colorScheme.error, width: 1.5),
//     );
//   }

//   InputBorder _buildFocusedErrorBorder(ThemeData theme) {
//     return OutlineInputBorder(
//       borderRadius: BorderRadius.circular(borderRadius ?? 12),
//       borderSide: BorderSide(color: theme.colorScheme.error, width: 2.0),
//     );
//   }
// }
