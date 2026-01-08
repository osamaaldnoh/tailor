import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';
import 'package:tailoring/src/core/enums/input_type.dart';
import 'package:tailoring/src/core/enums/input_variant.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/padding_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';

class DSInputField extends StatefulWidget {
  final String? label;
  final String? title;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final DSInputType type;
  final DSInputVariant variant;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final bool autofocus;
  final bool readOnly;
  final bool showClearButton;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final VoidCallback? onEditingComplete;
  final EdgeInsetsGeometry? contentPadding;
  final double borderRadius;
  final bool isDense;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final TextStyle? labelStyle;
  final TextStyle? titleStyle;
  final TextStyle? inputStyle;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final bool? isRequired;
  final String? initialValue;
  final double? marginTop;

  const DSInputField({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.type = DSInputType.text,
    this.variant = DSInputVariant.outlined,
    this.controller,
    this.onChanged,
    this.validator,
    this.enabled = true,
    this.autofocus = false,
    this.readOnly = false,
    this.showClearButton = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.inputFormatters,
    this.textInputAction,
    this.focusNode,
    this.nextFocus,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.onEditingComplete,
    this.contentPadding,
    this.borderRadius = DesignTokens.radiusS,
    this.isDense = true,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.labelStyle,
    this.hintStyle,
    this.errorStyle,
    this.isRequired = false,
    this.inputStyle,
    this.title,
    this.titleStyle,
    this.initialValue,
    this.marginTop,
  });

  @override
  State<DSInputField> createState() => _DSInputFieldState();
}

class _DSInputFieldState extends State<DSInputField> {
  late bool _obscureText;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.type == DSInputType.password;
    _controller = widget.controller ?? TextEditingController();
    if (widget.initialValue != null) {
      _controller.text = widget.initialValue!;
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.only(top: widget.marginTop ?? 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.title != null) ...[
            RichText(
              text: TextSpan(
                text: widget.title,
                style: widget.titleStyle ?? context.subLabelMedium,
                children: [
                  if (widget.isRequired!)
                    TextSpan(
                      text: ' *',
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                ],
              ),
            ),
            const SizedBox(height: DesignTokens.spaceS),
          ],

          TextFormField(
            controller: _controller,
            focusNode: widget.focusNode,
            obscureText: _obscureText,
            readOnly: widget.readOnly,
            enabled: widget.enabled,
            autofocus: widget.autofocus,
            maxLines: widget.maxLines,
            minLines: widget.minLines,
            maxLength: widget.maxLength,
            keyboardType: _getInputType(),
            textInputAction: widget.textInputAction ?? _getInputAction(),
            inputFormatters: widget.inputFormatters,
            style: _getInputStyle(context),
            decoration: _buildInputDecoration(context, colorScheme),
            onChanged: (value) {
              if (widget.onChanged != null) widget.onChanged!(value);
              setState(() {});
            },
            onTap: widget.onTap,
            onEditingComplete: () {
              widget.onEditingComplete?.call();
              _moveToNextFocus(context);
            },
            validator: widget.validator,
          ),
          if (widget.helperText != null) ...[
            const SizedBox(height: DesignTokens.spaceXS),
            Text(
              widget.helperText!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  InputDecoration _buildInputDecoration(
    BuildContext context,
    ColorScheme scheme,
  ) {
    final hasText = _controller.text.isNotEmpty;

    return InputDecoration(
      hintText: widget.hint,
      errorText: widget.errorText,
      labelText: widget.label,
      errorMaxLines: 3,
      contentPadding: widget.contentPadding ?? _getContentPadding(),
      isDense: widget.isDense,
      filled: _shouldFill(),
      fillColor: _getFillColor(context, scheme),
      prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
      prefixIconConstraints: const BoxConstraints(minHeight: 20, minWidth: 40),
      prefixIconColor: _getIconColor(context),
      suffixIcon: _buildSuffixIcon(scheme, hasText),
      suffixIconConstraints: const BoxConstraints(minHeight: 20, minWidth: 40),
      suffixIconColor: _getIconColor(context),
      border: _buildBorder(scheme),
      enabledBorder: _buildBorder(scheme),
      focusedBorder: _buildFocusedBorder(scheme),
      errorBorder: _buildErrorBorder(scheme),
      focusedErrorBorder: _buildFocusedErrorBorder(scheme),
      disabledBorder: _buildDisabledBorder(scheme),
      labelStyle: _getLabelStyle(context),
      hintStyle: _getHintStyle(context),
      errorStyle: _getErrorStyle(context),
      counterStyle: context.bodySmall.copyWith(color: context.textSecondary),
    );
  }

  bool _shouldFill() {
    return widget.variant == DSInputVariant.filled;
  }

  Color? _getFillColor(BuildContext context, ColorScheme scheme) {
    if (!_shouldFill()) return Colors.transparent;

    if (!widget.enabled) {
      return scheme.onSurface.withOpacity(0.12);
    }

    return widget.fillColor ?? scheme.onBackground;
  }

  Color _getIconColor(BuildContext context) {
    if (!widget.enabled) {
      return context.textDisabledColor;
    }
    return context.textSecondary;
  }

  EdgeInsetsGeometry _getContentPadding() {
    switch (widget.variant) {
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
    final baseStyle = widget.inputStyle ?? context.titleLarge;

    if (!widget.enabled) {
      return baseStyle.copyWith(color: context.textDisabledColor);
    }

    return baseStyle.copyWith(color: context.textPrimary);
  }

  TextStyle _getLabelStyle(BuildContext context) {
    final baseStyle = widget.labelStyle ?? context.titleMedium;

    if (!widget.enabled) {
      return baseStyle.copyWith(color: context.textDisabledColor);
    }

    return baseStyle.copyWith(color: context.textSecondary);
  }

  TextStyle _getHintStyle(BuildContext context) {
    final baseStyle = widget.hintStyle ?? context.subBodyMedium;

    if (!widget.enabled) {
      return baseStyle.copyWith(color: context.textDisabledColor);
    }

    return baseStyle.copyWith(color: context.textSecondary);
  }

  TextStyle _getErrorStyle(BuildContext context) {
    return widget.errorStyle ??
        context.bodySmall.copyWith(color: context.errorColor);
  }

  InputBorder _buildBorder(ColorScheme scheme) {
    final borderColor = widget.borderColor ?? scheme.outline;

    switch (widget.variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide.none,
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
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
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide.none,
        );
    }
  }

  InputBorder _buildFocusedBorder(ColorScheme scheme) {
    final focusedColor = widget.focusedBorderColor ?? scheme.primary;

    switch (widget.variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: focusedColor,
            width: DesignTokens.borderWidthThick,
          ),
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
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
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: focusedColor,
            width: DesignTokens.borderWidthThick,
          ),
        );
    }
  }

  InputBorder _buildErrorBorder(ColorScheme scheme) {
    switch (widget.variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthNormal,
          ),
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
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
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthNormal,
          ),
        );
    }
  }

  InputBorder _buildFocusedErrorBorder(ColorScheme scheme) {
    switch (widget.variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthThick,
          ),
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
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
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: scheme.error,
            width: DesignTokens.borderWidthThick,
          ),
        );
    }
  }

  InputBorder _buildDisabledBorder(ColorScheme scheme) {
    switch (widget.variant) {
      case DSInputVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide.none,
        );

      case DSInputVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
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
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide.none,
        );
    }
  }

  Widget? _buildSuffixIcon(ColorScheme scheme, bool hasText) {
    final widgets = <Widget>[];

    if (widget.type == DSInputType.password) {
      widgets.add(
        IconButton(
          style: const ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(Colors.transparent),
          ),
          icon: Icon(
            _obscureText ? Icons.visibility : Icons.visibility_off,
            size: DesignTokens.sizeIconS,
          ),
          onPressed: () => setState(() => _obscureText = !_obscureText),
        ),
      );
    }

    if (widget.showClearButton && hasText && widget.enabled) {
      widgets.add(
        IconButton(
          style: const ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(Colors.transparent),
          ),
          icon: const Icon(Icons.clear, size: DesignTokens.sizeIconS),
          onPressed: () {
            _controller.clear();
            widget.onChanged?.call('');
            setState(() {});
          },
        ),
      );
    }

    if (widget.suffixIcon != null) {
      widgets.add(widget.suffixIcon!);
    }

    if (widgets.isEmpty) return null;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: widgets.reversed.toList(),
    );
  }

  TextInputType _getInputType() {
    switch (widget.type) {
      case DSInputType.email:
        return TextInputType.emailAddress;
      case DSInputType.number:
        return TextInputType.number;
      case DSInputType.phone:
        return TextInputType.phone;
      case DSInputType.multiline:
        return TextInputType.multiline;
      default:
        return TextInputType.text;
    }
  }

  TextInputAction _getInputAction() {
    return widget.type == DSInputType.multiline
        ? TextInputAction.newline
        : widget.nextFocus != null
        ? TextInputAction.next
        : TextInputAction.done;
  }

  void _moveToNextFocus(BuildContext context) {
    if (widget.nextFocus != null) {
      FocusScope.of(context).requestFocus(widget.nextFocus);
    } else if (widget.textInputAction == TextInputAction.done) {
      FocusScope.of(context).unfocus();
    }
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';
// import 'package:tailoring/src/core/enums/input_type.dart';
// import 'package:tailoring/src/core/enums/input_variant.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/padding_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';

// class DSInputField extends StatefulWidget {
//   final String? label;
//   final String? title;
//   final String? hint;
//   final String? helperText;
//   final String? errorText;
//   final DSInputType type;
//   final DSInputVariant variant;
//   final TextEditingController? controller;
//   final ValueChanged<String>? onChanged;
//   final FormFieldValidator<String>? validator;
//   final bool enabled;
//   final bool autofocus;
//   final bool readOnly;
//   final bool showClearButton;
//   final int? maxLines;
//   final int? minLines;
//   final int? maxLength;
//   final List<TextInputFormatter>? inputFormatters;
//   final TextInputAction? textInputAction;
//   final FocusNode? focusNode;
//   final FocusNode? nextFocus;
//   final IconData? prefixIcon;
//   final Widget? suffixIcon;
//   final VoidCallback? onTap;
//   final VoidCallback? onEditingComplete;
//   final EdgeInsetsGeometry? contentPadding;
//   final double borderRadius;
//   final bool isDense;
//   final Color? fillColor;
//   final Color? borderColor;
//   final Color? focusedBorderColor;
//   final TextStyle? labelStyle;
//   final TextStyle? titleStyle;
//   final TextStyle? inputStyle;
//   final TextStyle? hintStyle;
//   final TextStyle? errorStyle;
//   final bool? isRequired;

//   const DSInputField({
//     super.key,
//     this.label,
//     this.hint,
//     this.helperText,
//     this.errorText,
//     this.type = DSInputType.text,
//     this.variant = DSInputVariant.outlined,
//     this.controller,
//     this.onChanged,
//     this.validator,
//     this.enabled = true,
//     this.autofocus = false,
//     this.readOnly = false,
//     this.showClearButton = false,
//     this.maxLines = 1,
//     this.minLines,
//     this.maxLength,
//     this.inputFormatters,
//     this.textInputAction,
//     this.focusNode,
//     this.nextFocus,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.onTap,
//     this.onEditingComplete,
//     this.contentPadding,
//     this.borderRadius = DesignTokens.radiusS,
//     this.isDense = true,
//     this.fillColor,
//     this.borderColor,
//     this.focusedBorderColor,
//     this.labelStyle,
//     this.hintStyle,
//     this.errorStyle,
//     this.isRequired = false,
//     this.inputStyle,
//     this.title,
//     this.titleStyle,
//   });

//   @override
//   State<DSInputField> createState() => _DSInputFieldState();
// }

// class _DSInputFieldState extends State<DSInputField> {
//   late bool _obscureText;
//   late TextEditingController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _obscureText = widget.type == DSInputType.password;
//     _controller = widget.controller ?? TextEditingController();
//   }

//   @override
//   void dispose() {
//     if (widget.controller == null) {
//       _controller.dispose();
//     }
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (widget.title != null) ...[
//           RichText(
//             text: TextSpan(
//               text: widget.title,
//               style: widget.titleStyle ?? context.subLabelMedium,
//               children: [
//                 if (widget.isRequired!)
//                   TextSpan(
//                     text: ' *',
//                     style: TextStyle(color: theme.colorScheme.error),
//                   ),
//               ],
//             ),
//           ),
//           const SizedBox(height: DesignTokens.spaceS),
//         ],

//         TextFormField(
//           controller: _controller,
//           focusNode: widget.focusNode,
//           obscureText: _obscureText,
//           readOnly: widget.readOnly,
//           enabled: widget.enabled,
//           autofocus: widget.autofocus,
//           maxLines: widget.maxLines,
//           minLines: widget.minLines,
//           maxLength: widget.maxLength,
//           keyboardType: _getInputType(),
//           textInputAction: widget.textInputAction ?? _getInputAction(),
//           inputFormatters: widget.inputFormatters,
//           style: _getInputStyle(context),
//           decoration: _buildInputDecoration(context, colorScheme),
//           onChanged: (value) {
//             if (widget.onChanged != null) widget.onChanged!(value);
//             setState(() {});
//           },
//           onTap: widget.onTap,
//           onEditingComplete: () {
//             widget.onEditingComplete?.call();
//             _moveToNextFocus(context);
//           },
//           validator: widget.validator,
//         ),
//         if (widget.helperText != null) ...[
//           const SizedBox(height: DesignTokens.spaceXS),
//           Text(
//             widget.helperText!,
//             style: theme.textTheme.bodySmall?.copyWith(
//               color: colorScheme.onSurfaceVariant,
//             ),
//           ),
//         ],
//       ],
//     ).tP8;
//   }

//   InputDecoration _buildInputDecoration(
//     BuildContext context,
//     ColorScheme scheme,
//   ) {
//     final hasText = _controller.text.isNotEmpty;

//     return InputDecoration(
//       hintText: widget.hint,
//       errorText: widget.errorText,
//       labelText: widget.label,
//       errorMaxLines: 3,
//       contentPadding: widget.contentPadding ?? _getContentPadding(),
//       isDense: widget.isDense,
//       filled: _shouldFill(),
//       fillColor: _getFillColor(context, scheme),
//       prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
//       prefixIconConstraints: const BoxConstraints(minHeight: 20, minWidth: 40),
//       prefixIconColor: _getIconColor(context),
//       suffixIcon: _buildSuffixIcon(scheme, hasText),
//       suffixIconConstraints: const BoxConstraints(minHeight: 20, minWidth: 40),
//       suffixIconColor: _getIconColor(context),
//       border: _buildBorder(scheme),
//       enabledBorder: _buildBorder(scheme),
//       focusedBorder: _buildFocusedBorder(scheme),
//       errorBorder: _buildErrorBorder(scheme),
//       focusedErrorBorder: _buildFocusedErrorBorder(scheme),
//       disabledBorder: _buildDisabledBorder(scheme),
//       labelStyle: _getLabelStyle(context),
//       hintStyle: _getHintStyle(context),
//       errorStyle: _getErrorStyle(context),
//       counterStyle: context.bodySmall.copyWith(color: context.textSecondary),
//     );
//   }

//   bool _shouldFill() {
//     return widget.variant == DSInputVariant.filled;
//   }

//   Color? _getFillColor(BuildContext context, ColorScheme scheme) {
//     if (!_shouldFill()) return Colors.transparent;

//     if (!widget.enabled) {
//       return scheme.onSurface.withOpacity(0.12);
//     }

//     return widget.fillColor ?? scheme.onBackground;
//   }

//   Color _getIconColor(BuildContext context) {
//     if (!widget.enabled) {
//       return context.textDisabledColor;
//     }
//     return context.textSecondary;
//   }

//   EdgeInsetsGeometry _getContentPadding() {
//     switch (widget.variant) {
//       case DSInputVariant.underlined:
//         return const EdgeInsets.symmetric(
//           horizontal: DesignTokens.spaceM,
//           vertical: DesignTokens.spacexM,
//         );
//       default:
//         return const EdgeInsets.symmetric(
//           horizontal: DesignTokens.spaceM,
//           vertical: DesignTokens.spacexM,
//         );
//     }
//   }

//   TextStyle _getInputStyle(BuildContext context) {
//     final baseStyle = widget.inputStyle ?? context.titleLarge;

//     if (!widget.enabled) {
//       return baseStyle.copyWith(color: context.textDisabledColor);
//     }

//     return baseStyle.copyWith(color: context.textPrimary);
//   }

//   TextStyle _getLabelStyle(BuildContext context) {
//     final baseStyle = widget.labelStyle ?? context.titleMedium;

//     if (!widget.enabled) {
//       return baseStyle.copyWith(color: context.textDisabledColor);
//     }

//     return baseStyle.copyWith(color: context.textSecondary);
//   }

//   TextStyle _getHintStyle(BuildContext context) {
//     final baseStyle = widget.hintStyle ?? context.subBodyMedium;

//     if (!widget.enabled) {
//       return baseStyle.copyWith(color: context.textDisabledColor);
//     }

//     return baseStyle.copyWith(color: context.textSecondary);
//   }

//   TextStyle _getErrorStyle(BuildContext context) {
//     return widget.errorStyle ??
//         context.bodySmall.copyWith(color: context.errorColor);
//   }

//   InputBorder _buildBorder(ColorScheme scheme) {
//     final borderColor = widget.borderColor ?? scheme.outline;

//     switch (widget.variant) {
//       case DSInputVariant.filled:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide.none,
//         );

//       case DSInputVariant.outlined:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: borderColor,
//             width: DesignTokens.borderWidthNormal,
//           ),
//         );

//       case DSInputVariant.underlined:
//         return UnderlineInputBorder(
//           borderSide: BorderSide(
//             color: borderColor,
//             width: DesignTokens.borderWidthNormal,
//           ),
//         );

//       case DSInputVariant.transparent:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide.none,
//         );
//     }
//   }

//   InputBorder _buildFocusedBorder(ColorScheme scheme) {
//     final focusedColor = widget.focusedBorderColor ?? scheme.primary;

//     switch (widget.variant) {
//       case DSInputVariant.filled:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: focusedColor,
//             width: DesignTokens.borderWidthThick,
//           ),
//         );

//       case DSInputVariant.outlined:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: focusedColor,
//             width: DesignTokens.borderWidthThick,
//           ),
//         );

//       case DSInputVariant.underlined:
//         return UnderlineInputBorder(
//           borderSide: BorderSide(
//             color: focusedColor,
//             width: DesignTokens.borderWidthThick,
//           ),
//         );

//       case DSInputVariant.transparent:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: focusedColor,
//             width: DesignTokens.borderWidthThick,
//           ),
//         );
//     }
//   }

//   InputBorder _buildErrorBorder(ColorScheme scheme) {
//     switch (widget.variant) {
//       case DSInputVariant.filled:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: scheme.error,
//             width: DesignTokens.borderWidthNormal,
//           ),
//         );

//       case DSInputVariant.outlined:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: scheme.error,
//             width: DesignTokens.borderWidthNormal,
//           ),
//         );

//       case DSInputVariant.underlined:
//         return UnderlineInputBorder(
//           borderSide: BorderSide(
//             color: scheme.error,
//             width: DesignTokens.borderWidthNormal,
//           ),
//         );

//       case DSInputVariant.transparent:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: scheme.error,
//             width: DesignTokens.borderWidthNormal,
//           ),
//         );
//     }
//   }

//   InputBorder _buildFocusedErrorBorder(ColorScheme scheme) {
//     switch (widget.variant) {
//       case DSInputVariant.filled:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: scheme.error,
//             width: DesignTokens.borderWidthThick,
//           ),
//         );

//       case DSInputVariant.outlined:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: scheme.error,
//             width: DesignTokens.borderWidthThick,
//           ),
//         );

//       case DSInputVariant.underlined:
//         return UnderlineInputBorder(
//           borderSide: BorderSide(
//             color: scheme.error,
//             width: DesignTokens.borderWidthThick,
//           ),
//         );

//       case DSInputVariant.transparent:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: scheme.error,
//             width: DesignTokens.borderWidthThick,
//           ),
//         );
//     }
//   }

//   InputBorder _buildDisabledBorder(ColorScheme scheme) {
//     switch (widget.variant) {
//       case DSInputVariant.filled:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide.none,
//         );

//       case DSInputVariant.outlined:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide(
//             color: scheme.outline.withOpacity(0.1),
//             width: DesignTokens.borderWidthNormal,
//           ),
//         );

//       case DSInputVariant.underlined:
//         return UnderlineInputBorder(
//           borderSide: BorderSide(
//             color: scheme.outline.withOpacity(0.1),
//             width: DesignTokens.borderWidthNormal,
//           ),
//         );

//       case DSInputVariant.transparent:
//         return OutlineInputBorder(
//           borderRadius: BorderRadius.circular(widget.borderRadius),
//           borderSide: BorderSide.none,
//         );
//     }
//   }

//   Widget? _buildSuffixIcon(ColorScheme scheme, bool hasText) {
//     final widgets = <Widget>[];

//     if (widget.type == DSInputType.password) {
//       widgets.add(
//         IconButton(
//           style: const ButtonStyle(
//             backgroundColor: WidgetStatePropertyAll(Colors.transparent),
//           ),
//           icon: Icon(
//             _obscureText ? Icons.visibility : Icons.visibility_off,
//             size: DesignTokens.sizeIconS,
//           ),
//           onPressed: () => setState(() => _obscureText = !_obscureText),
//         ),
//       );
//     }

//     if (widget.showClearButton && hasText && widget.enabled) {
//       widgets.add(
//         IconButton(
//           style: const ButtonStyle(
//             backgroundColor: WidgetStatePropertyAll(Colors.transparent),
//           ),
//           icon: const Icon(Icons.clear, size: DesignTokens.sizeIconS),
//           onPressed: () {
//             _controller.clear();
//             widget.onChanged?.call('');
//             setState(() {});
//           },
//         ),
//       );
//     }

//     if (widget.suffixIcon != null) {
//       widgets.add(widget.suffixIcon!);
//     }

//     if (widgets.isEmpty) return null;

//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: widgets.reversed.toList(),
//     );
//   }

//   TextInputType _getInputType() {
//     switch (widget.type) {
//       case DSInputType.email:
//         return TextInputType.emailAddress;
//       case DSInputType.number:
//         return TextInputType.number;
//       case DSInputType.phone:
//         return TextInputType.phone;
//       case DSInputType.multiline:
//         return TextInputType.multiline;
//       default:
//         return TextInputType.text;
//     }
//   }

//   TextInputAction _getInputAction() {
//     return widget.type == DSInputType.multiline
//         ? TextInputAction.newline
//         : widget.nextFocus != null
//         ? TextInputAction.next
//         : TextInputAction.done;
//   }

//   void _moveToNextFocus(BuildContext context) {
//     if (widget.nextFocus != null) {
//       FocusScope.of(context).requestFocus(widget.nextFocus);
//     } else if (widget.textInputAction == TextInputAction.done) {
//       FocusScope.of(context).unfocus();
//     }
//   }
// }


