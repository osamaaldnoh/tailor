import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/dimensions/app_radius.dart';
import 'package:tailoring/src/core/constants/dimensions/app_spacing.dart';
import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';
import 'package:tailoring/src/core/enums/button_variant.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';
import 'package:tailoring/src/core/widgets/indicators/ds_loading_indicator.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final bool hasBorder;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final Color? textColor;

  final double borderRadius;
  final double? fontSize;
  final IconData? icon;
  final double? borderWidth;
  final FontWeight? fontWeight;
  final double? marginTop;

  const CustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.hasBorder = false,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderRadius = DesignTokens.radiusZero,
    this.fontSize,
    this.icon,
    this.borderWidth,
    this.fontWeight,
    this.marginTop,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.only(top: marginTop ?? 8.0),
      child: TextButton(
        onPressed: onPressed,
        style: ButtonStyle(
          // الخلفية وألوان الحالات
          backgroundColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.disabled)) {
              return colorScheme.onSurface.withOpacity(0.12);
            }
            return backgroundColor ?? colorScheme.primary;
          }),

          // المقدمة (لون النص والأيقونة)
          foregroundColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.disabled)) {
              return colorScheme.onSurface.withOpacity(0.38);
            }
            return foregroundColor ?? colorScheme.onPrimary;
          }),

          // التصميم والشكل
          shape:
              borderRadius == 0 || hasBorder == false
                  ? theme.textButtonTheme.style!.shape
                  : MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(borderRadius),
                      side:
                          hasBorder
                              ? BorderSide(
                                color: borderColor ?? colorScheme.primary,
                                width: borderWidth ?? 1.0,
                              )
                              : BorderSide.none,
                    ),
                  ),

          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              Padding(
                padding: AppSpacing.vxs,
                child: SizedBox(
                  width: DesignTokens.spaceXL,
                  child: Padding(
                    padding: AppSpacing.vxs,
                    child: CustomIconWidget(icon: icon!),
                  ),
                ),
              ),
            Flexible(child: CustomTextWidget(text: text)),
          ],
        ),
      ),
    );
  }
}

class DSButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final DSButtonVariant variant;
  final bool isFullWidth;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const DSButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = DSButtonVariant.primary,
    this.isFullWidth = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = !isDisabled && !isLoading;
    final buttonContent =
        isLoading
            ? SizedBox(
              width: 24,
              height: 24,
              child: DSLoadingIndicator(),
              // CircularProgressIndicator(
              //   strokeWidth: 2,
              //   color: _getContentColor(context),
              // ),
            )
            : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: DesignTokens.sizeIconS,
                    color: _getContentColor(context),
                  ),
                  const SizedBox(width: DesignTokens.spaceS),
                ],
                Text(label, style: TextStyle(color: _getContentColor(context))),
              ],
            );

    final buttonStyle = _getButtonStyle(context, isEnabled);

    return Opacity(
      opacity: isEnabled ? 1.0 : DesignTokens.opacityMedium,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: isFullWidth ? double.infinity : 0,
          minHeight: height ?? DesignTokens.buttonHeight,
        ),
        child:
            variant == DSButtonVariant.text
                ? TextButton(
                  onPressed: isEnabled ? onPressed : null,
                  style: buttonStyle,
                  child: buttonContent,
                )
                : variant == DSButtonVariant.outlined
                ? OutlinedButton(
                  onPressed: isEnabled ? onPressed : null,
                  style: buttonStyle,
                  child: buttonContent,
                )
                : ElevatedButton(
                  onPressed: isEnabled ? onPressed : null,
                  style: buttonStyle,
                  child: buttonContent,
                ),
      ),
    );
  }

  ButtonStyle _getButtonStyle(BuildContext context, bool isEnabled) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (variant) {
      case DSButtonVariant.primary:
        return ElevatedButton.styleFrom(
          padding: padding,
          backgroundColor:
              isEnabled
                  ? colorScheme.primary
                  : colorScheme.primary.withOpacity(0.5),
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        );
      case DSButtonVariant.secondary:
        return ElevatedButton.styleFrom(
          padding: padding,
          backgroundColor:
              isEnabled
                  ? context.lightIconColors.withOpacity(.1)
                  : colorScheme.onSurface.withOpacity(0.5),
          foregroundColor: colorScheme.surface,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        );
      case DSButtonVariant.outlined:
        return OutlinedButton.styleFrom(
          padding: padding,
          side: BorderSide(
            width: DesignTokens.borderWidthNormal,
            color:
                isEnabled
                    ? colorScheme.primary
                    : colorScheme.primary.withOpacity(0.5),
          ),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        );
      case DSButtonVariant.text:
        return TextButton.styleFrom(
          padding: padding,
          foregroundColor:
              isEnabled
                  ? colorScheme.primary
                  : colorScheme.primary.withOpacity(0.5),
        );
      case DSButtonVariant.danger:
        return ElevatedButton.styleFrom(
          padding: padding,
          backgroundColor:
              isEnabled
                  ? context.errorColor
                  : context.errorColor.withOpacity(0.5),
          foregroundColor: context.onErrorColor,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        );

      case DSButtonVariant.disabled:
        return ElevatedButton.styleFrom(
          padding: padding,
          backgroundColor:
              isEnabled
                  ? colorScheme.surface.withOpacity(.9)
                  : colorScheme.surface.withOpacity(0.5),
          foregroundColor: colorScheme.onSurface,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        );
    }
  }

  Color _getContentColor(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (variant) {
      case DSButtonVariant.primary:
        return colorScheme.onPrimary;
      case DSButtonVariant.secondary:
        return context.iconColors;
      case DSButtonVariant.outlined:
        return colorScheme.primary;
      case DSButtonVariant.text:
        return context.textSecondary;
      case DSButtonVariant.danger:
        return context.onErrorColor;
      case DSButtonVariant.disabled:
        return colorScheme.onSurfaceVariant;
    }
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('label', label));
    properties.add(EnumProperty<DSButtonVariant>('variant', variant));
    properties.add(DiagnosticsProperty<bool>('isFullWidth', isFullWidth));
    properties.add(DiagnosticsProperty<bool>('isLoading', isLoading));
    properties.add(DiagnosticsProperty<bool>('isDisabled', isDisabled));
  }
}
