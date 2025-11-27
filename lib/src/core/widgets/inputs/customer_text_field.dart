import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// class CustomTypeAheadFormFieldWidget extends StatelessWidget {
//   const CustomTypeAheadFormFieldWidget({
//     super.key,
//     required this.suggestionsCallback,
//     this.controller,
//     this.focusNode,
//     this.nextFocus,
//     this.titleText,
//     this.labelText,
//     this.hintText = 'Write something...',
//     this.isEnabled = true,
//     this.borderColor,
//     this.focusedBorderColor,
//     this.disabledBorderColor,
//     this.showBorder = false,
//     this.borderRadius = DesignTokens.buttonAndInputRadius,
//     this.filled = true,
//     this.fillColor,
//     this.prefixIcon,
//     this.prefixIconColor,
//     this.prefixIconSize = 20,
//     this.suffixIcon,
//     this.suffixIconColor,
//     this.suffixIconSize = 12,
//     this.onChange,
//     this.onSuggestionSelected,
//     this.onTap,
//     this.prefixOnTap,
//     this.suffixOnTap,
//     this.validator,
//     this.capitalization = TextCapitalization.none,
//     this.textAlign = TextAlign.start,
//     this.inputType = TextInputType.text,
//     this.inputAction = TextInputAction.next,
//     this.autofocus = false,
//     this.readOnly = false,
//     this.maxLines = 1,
//     this.minLines,
//     this.maxLength,
//     this.isRequiredFill = false,
//     this.inputFormatters,
//     this.textStyle,
//     this.hintStyle,
//     this.labelStyle,
//     this.height = 40,
//     this.onTapEmpty,
//     this.textEmpty = "Not Found...",
//     this.contentPadding,
//   });

//   final TextEditingController? controller;
//   final FocusNode? focusNode;
//   final FocusNode? nextFocus;
//   final String? titleText;
//   final String? labelText;
//   final String hintText;
//   final bool isEnabled;
//   final Color? borderColor;
//   final Color? focusedBorderColor;
//   final Color? disabledBorderColor;
//   final bool showBorder;
//   final double borderRadius;
//   final bool filled;
//   final Color? fillColor;

//   final IconData? prefixIcon;
//   final Color? prefixIconColor;
//   final double prefixIconSize;
//   final IconData? suffixIcon;
//   final Color? suffixIconColor;
//   final double suffixIconSize;
//   final void Function(String)? onChange;
//   final void Function(String)? onSuggestionSelected;
//   final void Function()? onTap;
//   final void Function()? prefixOnTap;
//   final void Function()? suffixOnTap;
//   final String? Function(String?)? validator;
//   final TextCapitalization capitalization;
//   final TextAlign textAlign;
//   final TextInputType inputType;
//   final TextInputAction inputAction;
//   final bool autofocus;
//   final bool readOnly;
//   final bool isRequiredFill;
//   final int maxLines;
//   final int? minLines;
//   final int? maxLength;
//   final List<TextInputFormatter>? inputFormatters;
//   final TextStyle? textStyle;
//   final TextStyle? hintStyle;
//   final TextStyle? labelStyle;
//   final Future<List<String>> Function(String) suggestionsCallback;
//   final double height;
//   final VoidCallback? onTapEmpty;
//   final String? textEmpty;
//   final EdgeInsetsGeometry? contentPadding;

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final inputTheme = theme.inputDecorationTheme;

//     InputDecoration baseDecoration = InputDecoration(
//       filled: inputTheme.filled,
//       fillColor: fillColor ?? inputTheme.fillColor,
//       contentPadding: contentPadding ?? inputTheme.contentPadding,
//       hintStyle: hintStyle ?? inputTheme.hintStyle,
//       labelStyle: labelStyle ?? inputTheme.labelStyle,
//       prefixStyle: inputTheme.prefixStyle,
//       suffixStyle: inputTheme.suffixStyle,
//       errorStyle: inputTheme.errorStyle,
//       floatingLabelStyle: inputTheme.floatingLabelStyle,
//     );
//     return Container(
//       margin: const EdgeInsets.only(top: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (titleText != null)
//             RichText(
//               text: TextSpan(
//                 text: titleText,
//                 style: labelStyle ?? theme.textTheme.bodyMedium,
//                 children: [
//                   if (isRequiredFill)
//                     TextSpan(
//                       text: ' *',
//                       style: TextStyle(color: theme.colorScheme.error),
//                     ),
//                 ],
//               ),
//             ),
//           if (titleText != null) const SizedBox(height: 8),
//           TypeAheadField<String>(
//             controller: controller,
//             suggestionsCallback: suggestionsCallback,
//             debounceDuration: const Duration(milliseconds: 300),
//             builder: (context, controller, focusNode) {
//               return TextFormField(
//                 controller: controller,
//                 focusNode: focusNode,
//                 validator: validator,
//                 textAlign: textAlign,
//                 readOnly: readOnly,
//                 onTap: onTap,
//                 autovalidateMode: AutovalidateMode.onUserInteraction,
//                 textInputAction: inputAction,
//                 keyboardType: inputType,

//                 cursorColor: theme.colorScheme.primary,
//                 textCapitalization: capitalization,
//                 enabled: isEnabled,
//                 autofocus: autofocus,
//                 maxLines: maxLines,
//                 minLines: minLines,
//                 maxLength: maxLength,
//                 inputFormatters: inputFormatters,
//                 style: textStyle ?? theme.textTheme.bodyLarge,
//                 onChanged: onChange,
//                 onFieldSubmitted: (_) {
//                   if (nextFocus != null) {
//                     FocusScope.of(context).requestFocus(nextFocus);
//                   }
//                 },
//                 decoration: baseDecoration.copyWith(
//                   hintText: hintText,
//                   // hintStyle: hintStyle ??
//                   //     Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   //           color: context.primaryColor.withOpacity(.3),
//                   //         ),
//                   labelText: labelText,
//                   // labelStyle: labelStyle ?? Theme.of(context).textTheme.titleMedium,
//                   // filled: filled,
//                   // fillColor: fillColor ?? Theme.of(context).highlightColor,
//                   // isDense: true,
//                   border: _inputBorder(context, borderColor),
//                   enabledBorder: _inputBorder(context, borderColor),
//                   disabledBorder: _inputBorder(context, disabledBorderColor),
//                   focusedBorder: _inputBorder(
//                     context,
//                     focusedBorderColor,
//                     isFocused: true,
//                   ),
//                   errorBorder: _inputBorder(context, context.errorColor),
//                   focusedErrorBorder: _inputBorder(
//                     context,
//                     context.errorColor,
//                     isFocused: true,
//                   ),
//                   prefixIcon: _buildIcon(
//                     prefixIcon,
//                     prefixIconColor,
//                     prefixIconSize,
//                     prefixOnTap,
//                     context,
//                   ),
//                   suffixIcon: _buildIcon(
//                     suffixIcon,
//                     suffixIconColor,
//                     suffixIconSize,
//                     suffixOnTap,
//                     context,
//                   ),
//                 ),
//               );
//             },
//             constraints: const BoxConstraints(maxHeight: 200),
//             decorationBuilder: (context, child) {
//               return Material(
//                 color: context.onBackground,
//                 borderRadius: BorderRadius.circular(8),
//                 child: child,
//               );
//             },
//             itemBuilder:
//                 (context, suggestion) => ListTile(title: Text(suggestion)),
//             emptyBuilder:
//                 (context) => Container(
//                   color: context.onBackground,
//                   child: ListTile(
//                     onTap: onTapEmpty,
//                     title: Text(textEmpty!, style: context.bodyMedium),
//                   ),
//                 ),
//             onSelected: onSuggestionSelected,
//           ),
//         ],
//       ),
//     );
//   }

//   OutlineInputBorder _inputBorder(
//     BuildContext context,
//     Color? color, {
//     bool isFocused = false,
//   }) {
//     return OutlineInputBorder(
//       borderRadius: BorderRadius.circular(borderRadius),
//       borderSide:
//           showBorder
//               ? BorderSide(
//                 color: (color ?? context.primaryColor).withOpacity(
//                   isFocused ? 0.8 : 0.1,
//                 ),
//                 width: 1.0,
//               )
//               : BorderSide.none,
//     );
//   }

//   Widget? _buildIcon(
//     IconData? icon,
//     Color? color,
//     double size,
//     VoidCallback? onTap,
//     BuildContext context,
//   ) {
//     if (icon == null) return null;
//     return GestureDetector(
//       onTap: onTap,
//       child: Icon(
//         icon,
//         color: color ?? Theme.of(context).iconTheme.color,
//         size: size,
//       ),
//     );
//   }
// }

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final String? title;
  final bool isRequired;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final TextCapitalization textCapitalization;
  final bool obscureText;
  final bool readOnly;
  final bool autofocus;
  final bool enabled;
  final int? maxLines;
  final int? minLines;
  final bool? showBorder;

  final int? maxLength;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final GestureTapCallback? onTap;
  final FormFieldValidator<String>? validator;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefix;
  final Widget? suffix;
  final VoidCallback? onSuffixTap;
  final VoidCallback? onPrefixTap;
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? border;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;
  final InputBorder? disabledBorder;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final TextStyle? titleStyle;
  final Color? fillColor;
  final double? borderRadius;
  final double? marginTop;
  final String? initialValue;

  const CustomTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.title,
    this.isRequired = false,
    this.focusNode,
    this.nextFocus,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.readOnly = false,
    this.autofocus = false,
    this.enabled = true,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.validator,
    this.inputFormatters,
    this.prefix,
    this.suffix,
    this.onSuffixTap,
    this.onPrefixTap,
    this.contentPadding,
    this.border,
    this.focusedBorder,
    this.errorBorder,
    this.focusedErrorBorder,
    this.disabledBorder,
    this.style,
    this.hintStyle,
    this.labelStyle,
    this.titleStyle,
    this.fillColor,
    this.borderRadius,
    this.marginTop,
    this.initialValue,
    this.showBorder,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final inputTheme = theme.inputDecorationTheme;

    // إنشاء تصميم الإدخال الأساسي من الثيم
    InputDecoration baseDecoration = InputDecoration(
      filled: inputTheme.filled,
      fillColor: fillColor ?? inputTheme.fillColor,
      contentPadding: contentPadding ?? inputTheme.contentPadding,
      hintStyle: hintStyle ?? inputTheme.hintStyle,
      labelStyle: labelStyle ?? inputTheme.labelStyle,
      prefixStyle: inputTheme.prefixStyle,
      suffixStyle: inputTheme.suffixStyle,
      errorStyle: inputTheme.errorStyle,
      floatingLabelStyle: inputTheme.floatingLabelStyle,
    );

    return Padding(
      padding: EdgeInsets.only(top: marginTop ?? 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            RichText(
              text: TextSpan(
                text: title,
                style: titleStyle ?? theme.textTheme.bodyMedium,
                children: [
                  if (isRequired)
                    TextSpan(
                      text: ' *',
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          TextFormField(
            controller: controller,
            initialValue: initialValue,
            focusNode: focusNode,
            textInputAction: textInputAction,
            keyboardType: keyboardType,
            textCapitalization: textCapitalization,
            obscureText: obscureText,
            readOnly: readOnly,
            autofocus: autofocus,
            enabled: enabled,
            maxLines: maxLines,
            minLines: minLines,
            maxLength: maxLength,
            inputFormatters: inputFormatters,
            style: style ?? theme.textTheme.bodyLarge,
            cursorColor: theme.colorScheme.primary,
            decoration: baseDecoration.copyWith(
              labelText: label,
              hintText: hint,
              prefixIcon:
                  prefix != null
                      ? GestureDetector(onTap: onPrefixTap, child: prefix)
                      : null,
              suffixIcon:
                  suffix != null
                      ? GestureDetector(onTap: onSuffixTap, child: suffix)
                      : null,
              border: border ?? _buildBorder(theme),
              enabledBorder: border ?? _buildBorder(theme),
              disabledBorder: disabledBorder ?? _buildBorder(theme),
              focusedBorder: focusedBorder ?? _buildFocusedBorder(theme),
              errorBorder: errorBorder ?? _buildErrorBorder(theme),
              focusedErrorBorder:
                  focusedErrorBorder ?? _buildFocusedErrorBorder(theme),
            ),
            onChanged: onChanged,
            onTap: onTap,
            onFieldSubmitted: (value) {
              if (nextFocus != null) {
                FocusScope.of(context).requestFocus(nextFocus);
              }
              onFieldSubmitted?.call(value);
            },
            validator: validator,
          ),
        ],
      ),
    );
  }

  InputBorder _buildBorder(ThemeData theme) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 12),
      borderSide: BorderSide(color: theme.colorScheme.outline.withOpacity(0.3)),
    );
  }

  InputBorder _buildFocusedBorder(ThemeData theme) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 12),
      borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
    );
  }

  InputBorder _buildErrorBorder(ThemeData theme) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 12),
      borderSide: BorderSide(color: theme.colorScheme.error, width: 1),
    );
  }

  InputBorder _buildFocusedErrorBorder(ThemeData theme) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 12),
      borderSide: BorderSide(color: theme.colorScheme.error, width: 2),
    );
  }
}




// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';

// class CustomTypeAheadFormFieldWidget extends StatelessWidget {
//   const CustomTypeAheadFormFieldWidget({
//     super.key,
//     required this.suggestionsCallback,
//     this.controller,
//     this.focusNode,
//     this.nextFocus,
//     this.titleText,
//     this.labelText,
//     this.hintText = 'Write something...',
//     this.isEnabled = true,
//     this.borderColor,
//     this.focusedBorderColor,
//     this.disabledBorderColor,
//     this.showBorder = false,
//     this.borderRadius = 30,
//     this.filled = true,
//     this.fillColor,
//     this.prefixIcon,
//     this.prefixIconColor,
//     this.prefixIconSize = 20,
//     this.suffixIcon,
//     this.suffixIconColor,
//     this.suffixIconSize = 12,
//     this.onChange,
//     this.onSuggestionSelected,
//     this.onTap,
//     this.prefixOnTap,
//     this.suffixOnTap,
//     this.validator,
//     this.capitalization = TextCapitalization.none,
//     this.textAlign = TextAlign.start,
//     this.inputType = TextInputType.text,
//     this.inputAction = TextInputAction.next,
//     this.autofocus = false,
//     this.readOnly = false,
//     this.maxLines = 1,
//     this.minLines,
//     this.maxLength,
//     this.isRequiredFill = false,
//     this.inputFormatters,
//     this.textStyle,
//     this.hintStyle,
//     this.labelStyle,
//     this.height = 40,
//     this.onTapEmpty,
//     this.textEmpty = "Not Found...",
//   });

//   final TextEditingController? controller;
//   final FocusNode? focusNode;
//   final FocusNode? nextFocus;
//   final String? titleText;
//   final String? labelText;
//   final String hintText;
//   final bool isEnabled;
//   final Color? borderColor;
//   final Color? focusedBorderColor;
//   final Color? disabledBorderColor;
//   final bool showBorder;
//   final double borderRadius;
//   final bool filled;
//   final Color? fillColor;

//   final IconData? prefixIcon;
//   final Color? prefixIconColor;
//   final double prefixIconSize;
//   final IconData? suffixIcon;
//   final Color? suffixIconColor;
//   final double suffixIconSize;
//   final void Function(String)? onChange;
//   final void Function(String)? onSuggestionSelected;
//   final void Function()? onTap;
//   final void Function()? prefixOnTap;
//   final void Function()? suffixOnTap;
//   final String? Function(String?)? validator;
//   final TextCapitalization capitalization;
//   final TextAlign textAlign;
//   final TextInputType inputType;
//   final TextInputAction inputAction;
//   final bool autofocus;
//   final bool readOnly;
//   final bool isRequiredFill;
//   final int maxLines;
//   final int? minLines;
//   final int? maxLength;
//   final List<TextInputFormatter>? inputFormatters;
//   final TextStyle? textStyle;
//   final TextStyle? hintStyle;
//   final TextStyle? labelStyle;
//   final Future<List<String>> Function(String) suggestionsCallback;
//   final double height;
//   final VoidCallback? onTapEmpty;
//   final String? textEmpty;
//   // final EdgeInsetsGeometry? contentPadding;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(top: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (titleText != null)
//             RichText(
//               text: TextSpan(
//                 text: titleText ?? "",
//                 style:
//                     labelStyle ??
//                     context.bodyLarge!.apply(
//                       color: context.primaryColor.withOpacity(.5),
//                     ),
//                 children: [
//                   if (isRequiredFill)
//                     const TextSpan(
//                       text: " *",
//                       style: TextStyle(fontSize: 16, color: Colors.red),
//                     ),
//                 ],
//               ),
//             ),
//           if (titleText != null) const SizedBox(height: 8),
//           TypeAheadField<String>(
//             controller: controller,
//             suggestionsCallback: suggestionsCallback,

//             debounceDuration: const Duration(milliseconds: 300),

//             builder: (context, controller, focusNode) {
//               return TextFormField(
//                 controller: controller,
//                 focusNode: focusNode,
//                 validator: validator,
//                 textAlign: textAlign,
//                 readOnly: readOnly,
//                 onTap: onTap,
//                 autovalidateMode: AutovalidateMode.onUserInteraction,
//                 textInputAction: inputAction,
//                 keyboardType: inputType,

//                 cursorColor: Theme.of(context).primaryColor,
//                 textCapitalization: capitalization,
//                 enabled: isEnabled,
//                 autofocus: autofocus,
//                 maxLines: maxLines,
//                 minLines: minLines,
//                 maxLength: maxLength,
//                 inputFormatters: inputFormatters,
//                 decoration: InputDecoration(
//                   hintText: hintText,
//                   hintStyle:
//                       hintStyle ??
//                       Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: context.primaryColor.withOpacity(.3),
//                       ),
//                   labelText: labelText?.isNotEmpty == true ? labelText : null,

//                   labelStyle:
//                       labelStyle ?? Theme.of(context).textTheme.titleMedium,
//                   filled: filled,
//                   fillColor: fillColor ?? Theme.of(context).highlightColor,
//                   isDense: true,
//                   // contentPadding: contentPadding,
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(borderRadius),
//                     borderSide:
//                         showBorder
//                             ? BorderSide(
//                               color:
//                                   borderColor ??
//                                   context.primaryColor.withOpacity(.1),
//                               width: 1,
//                             )
//                             : BorderSide.none,
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(borderRadius),
//                     borderSide:
//                         showBorder
//                             ? BorderSide(
//                               color:
//                                   borderColor ??
//                                   context.primaryColor.withOpacity(.1),
//                               width: 1,
//                             )
//                             : BorderSide.none,
//                   ),
//                   disabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(borderRadius),
//                     borderSide:
//                         showBorder
//                             ? BorderSide(
//                               color:
//                                   borderColor ??
//                                   context.primaryColor.withOpacity(.1),
//                               width: 1,
//                             )
//                             : BorderSide.none,
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(borderRadius),
//                     borderSide:
//                         showBorder
//                             ? BorderSide(
//                               color:
//                                   focusedBorderColor ??
//                                   context.primaryColor.withOpacity(.8),
//                               width: 1.0,
//                             )
//                             : BorderSide.none,
//                   ),
//                   errorBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(borderRadius),
//                     borderSide: BorderSide(
//                       color:
//                           focusedBorderColor ??
//                           context.errorColor.withOpacity(.8),
//                       width: 1.0,
//                     ),
//                   ),
//                   focusedErrorBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(borderRadius),
//                     borderSide: BorderSide(
//                       color:
//                           focusedBorderColor ??
//                           context.errorColor.withOpacity(.8),
//                       width: 1.0,
//                     ),
//                   ),

//                   prefixIcon:
//                       prefixIcon != null
//                           ? GestureDetector(
//                             onTap: prefixOnTap,
//                             child: Icon(
//                               prefixIcon,
//                               color:
//                                   prefixIconColor ??
//                                   Theme.of(context).iconTheme.color,
//                               size: prefixIconSize ?? 24.0,
//                             ),
//                           )
//                           : null,
//                   suffixIcon:
//                       suffixIcon != null
//                           ? GestureDetector(
//                             onTap: suffixOnTap,
//                             child: Icon(
//                               suffixIcon,
//                               color:
//                                   suffixIconColor ??
//                                   Theme.of(context).iconTheme.color,
//                               size: suffixIconSize ?? 24.0,
//                             ),
//                           )
//                           : null,
//                 ),
//                 onFieldSubmitted:
//                     (text) =>
//                         nextFocus != null
//                             ? FocusScope.of(context).requestFocus(nextFocus)
//                             : null,
//                 onChanged: onChange,
//               );
//             },
//             constraints: BoxConstraints(maxHeight: 200),
//             decorationBuilder: (context, child) {
//               return Material(
//                 color: context.onBackground,
//                 type: MaterialType.card,
//                 // elevation: 4,
//                 borderRadius: BorderRadius.circular(8),
//                 child: child,
//               );
//             },

//             itemBuilder: (context, suggestion) {
//               return ListTile(title: Text(suggestion));
//             },
//             emptyBuilder:
//                 (context) => Container(
//                   color: context.onBackground,
//                   child: ListTile(
//                     onTap: onTapEmpty,

//                     title: Text(textEmpty!, style: context.bodyMedium),
//                   ),
//                 ),
//             onSelected: onSuggestionSelected,
//           ),
//         ],
//       ),
//     );
//   }
// }













// class CustomTextFieldWidget extends StatelessWidget {
//   final String? labelText;
//   final String? hintText;
//   final TextEditingController? controller;
//   final FocusNode? focusNode;
//   final FocusNode? nextFocus;
//   final bool autofocus;
//   final bool isEnabled;
//   final bool readOnly;
//   final bool isPassword;
//   final bool showBorder;
//   final bool filled;
//   final bool showCursor;
//   final bool enableSuggestions;
//   final bool autocorrect;
//   final int maxLines;
//   final int? minLines;
//   final int? maxLength;
//   final TextInputType inputType;
//   final TextInputAction inputAction;
//   final TextCapitalization capitalization;
//   final double borderRadius;
//   final Color? borderColor;
//   final Color? focusedBorderColor;
//   final Color? backgroundColor;
//   final List<TextInputFormatter>? inputFormatters;
//   final EdgeInsetsGeometry? contentPadding;
//   final IconData? prefixIcon;
//   final IconData? suffixIcon;
//   final Color? prefixIconColor;
//   final Color? suffixIconColor;
//   final double? prefixIconSize;
//   final double? suffixIconSize;
//   final void Function()? onTap;
//   final void Function()? suffixOnTap;
//   final void Function()? prefixOnTap;
//   final Function(String)? onChanged;
//   final Function(String)? onFieldSubmitted;
//   final String? Function(String?)? validator;
//   final TextStyle? textStyle;
//   final TextAlign textAlign;
//   final TextStyle? hintStyle;
//   final TextStyle? labelStyle;
//   final String? titleText;
//   final bool isRequiredFill;
//   final double height;
//   final double? marginTop;
//   final String? initialValue;

//   const CustomTextFieldWidget({
//     super.key,
//     this.labelText,
//     this.titleText,
//     this.hintText = 'Enter text...',
//     this.controller,
//     this.focusNode,
//     this.nextFocus,
//     this.autofocus = false,
//     this.isEnabled = true,
//     this.readOnly = false,
//     this.isPassword = false,
//     this.showBorder = false,
//     this.filled = true,
//     this.showCursor = true,
//     this.enableSuggestions = true,
//     this.autocorrect = true,
//     this.maxLines = 1,
//     this.minLines,
//     this.maxLength,
//     this.inputType = TextInputType.text,
//     this.inputAction = TextInputAction.next,
//     this.capitalization = TextCapitalization.none,
//     this.borderRadius = 30.0,
//     this.borderColor,
//     this.focusedBorderColor,
//     this.backgroundColor,
//     this.inputFormatters,
//     this.contentPadding = PaddingMargin.inputFieldPadding,
//     // const EdgeInsets.symmetric(
//     //   horizontal: PaddingManager.p16,
//     //   vertical: 10,
//     // ),
//     this.prefixIcon,
//     this.suffixIcon,
//     this.prefixIconColor,
//     this.suffixIconColor,
//     this.prefixIconSize,
//     this.suffixIconSize,
//     this.onTap,
//     this.suffixOnTap,
//     this.prefixOnTap,
//     this.onChanged,
//     this.onFieldSubmitted,
//     this.validator,
//     this.textAlign = TextAlign.start,
//     this.textStyle,
//     this.hintStyle,
//     this.labelStyle,
//     this.isRequiredFill = false,
//     this.height = 40,
//     this.marginTop = MarginManager.m10,
//     this.initialValue,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(top: marginTop ?? MarginManager.m10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (titleText != null)
//             RichText(
//               text: TextSpan(
//                 text: titleText ?? "",
//                 style:
//                     labelStyle ??
//                     context.bodyLarge.apply(
//                       color: context.primaryColor.withOpacity(.5),
//                     ),
//                 children: [
//                   if (isRequiredFill)
//                     const TextSpan(
//                       text: " *",
//                       style: TextStyle(fontSize: 16, color: Colors.red),
//                     ),
//                 ],
//               ),
//             ),
//           if (titleText != null) const SizedBox(height: 8),

//           TextFormField(
//             controller: controller,
//             focusNode: focusNode,
//             initialValue: initialValue,
//             textInputAction: inputAction,
//             keyboardType: inputType,
//             textCapitalization: capitalization,
//             maxLines: maxLines,
//             minLines: minLines,
//             autovalidateMode: AutovalidateMode.onUserInteraction,
//             autofocus: autofocus,
//             readOnly: readOnly,
//             enabled: isEnabled,
//             obscureText: isPassword,
//             inputFormatters: inputFormatters,
//             validator: validator,
//             onChanged: onChanged,
//             onTap: onTap,
//             showCursor: showCursor,
//             enableSuggestions: enableSuggestions,
//             autocorrect: autocorrect,
//             cursorColor: context.primaryColor,

//             style: textStyle ?? context.headlineSmall!,
//             textAlign: textAlign,
//             decoration: InputDecoration(
//               contentPadding: contentPadding,
//               isDense: true,

//               labelText: labelText?.isNotEmpty == true ? labelText : null,
//               hintText: hintText,
//               hintStyle:
//                   hintStyle ??
//                   context.bodyLarge?.copyWith(
//                     color: context.primaryColor.withOpacity(.4),
//                   ),

//               labelStyle: labelStyle ?? Theme.of(context).textTheme.titleMedium,
//               filled: filled,
//               fillColor: backgroundColor ?? Theme.of(context).highlightColor,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(borderRadius),
//                 borderSide:
//                     showBorder
//                         ? BorderSide(
//                           color:
//                               borderColor ??
//                               context.primaryColor.withOpacity(.1),
//                           width: 1,
//                         )
//                         : BorderSide.none,
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(borderRadius),
//                 borderSide:
//                     showBorder
//                         ? BorderSide(
//                           color:
//                               borderColor ??
//                               context.primaryColor.withOpacity(.1),
//                           width: 1,
//                         )
//                         : BorderSide.none,
//               ),
//               disabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(borderRadius),
//                 borderSide:
//                     showBorder
//                         ? BorderSide(
//                           color:
//                               borderColor ??
//                               context.primaryColor.withOpacity(.1),
//                           width: 1,
//                         )
//                         : BorderSide.none,
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(borderRadius),
//                 borderSide:
//                     showBorder
//                         ? BorderSide(
//                           color:
//                               focusedBorderColor ??
//                               context.primaryColor.withOpacity(.8),
//                           width: 1.0,
//                         )
//                         : BorderSide.none,
//               ),
//               errorBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(borderRadius),
//                 borderSide: BorderSide(
//                   color:
//                       focusedBorderColor ?? context.errorColor.withOpacity(.8),
//                   width: 1.0,
//                 ),
//               ),
//               focusedErrorBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(borderRadius),
//                 borderSide: BorderSide(
//                   color:
//                       focusedBorderColor ?? context.errorColor.withOpacity(.8),
//                   width: 1.0,
//                 ),
//               ),

//               prefixIcon:
//                   prefixIcon != null
//                       ? Padding(
//                         padding: const EdgeInsets.only(
//                           left: 12,
//                           right: 12,
//                         ), // هنا الإزاحة
//                         child: Icon(
//                           prefixIcon,
//                           color:
//                               prefixIconColor ??
//                               context.primaryColor.withOpacity(.4),
//                           size: prefixIconSize ?? 20.0,
//                         ),
//                       )
//                       : null,

//               prefixIconConstraints: const BoxConstraints(
//                 minHeight: 20,
//                 minWidth: 20,
//               ),
//               suffixIcon:
//                   suffixIcon != null
//                       ? Padding(
//                         padding: const EdgeInsets.only(
//                           right: 12,
//                           left: 12,
//                         ), // وهنا نفس الفكرة
//                         child: GestureDetector(
//                           onTap: suffixOnTap,
//                           child: Icon(
//                             suffixIcon,
//                             color:
//                                 suffixIconColor ??
//                                 context.primaryColor.withOpacity(.4),
//                             size: suffixIconSize ?? 20.0,
//                             // color:
//                             //     suffixIconColor ??
//                             //     Theme.of(context).iconTheme.color,
//                             // size: suffixIconSize ?? 24.0,
//                           ),
//                         ),
//                       )
//                       : null,
//               suffixIconConstraints: const BoxConstraints(
//                 minHeight: 20,
//                 minWidth: 40,
//               ),
//             ),
//             onFieldSubmitted: (text) {
//               if (nextFocus != null) {
//                 FocusScope.of(context).requestFocus(nextFocus);
//               }
//               if (onFieldSubmitted != null) {
//                 onFieldSubmitted!(text);
//               }
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
