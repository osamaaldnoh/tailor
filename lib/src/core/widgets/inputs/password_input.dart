import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/app_icons.dart';

class PasswordInput extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? Function(String?)? validator;
  final bool enabled;
  final InputDecoration? decoration;

  const PasswordInput({
    super.key,
    required this.controller,
    required this.label,
    this.validator,
    this.enabled = true,
    this.decoration,
  });

  @override
  State<PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscureText,
      enabled: widget.enabled,
      decoration:
          widget.decoration ??
          InputDecoration(
            labelText: widget.label,
            suffixIcon: IconButton(
              icon: Icon(
                _obscureText ? AppIcons.visibility : AppIcons.visibilityOff,
              ),
              onPressed: () => setState(() => _obscureText = !_obscureText),
            ),
          ),
      validator: widget.validator,
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:get/Get.dart';
// import 'package:flutter/services.dart';

// class PasswordInput extends StatefulWidget {
//   final String label;
//   final TextEditingController? controller;
//   final ValueChanged<String>? onChanged;
//   final FormFieldValidator<String>? validator;
//   final TextInputAction? textInputAction;
//   final Function(String)? onSubmitted;
//   final FocusNode? focusNode;
//   final bool enabled;

//   const PasswordInput({
//     super.key,
//     required this.label,
//     this.controller,
//     this.onChanged,
//     this.validator,
//     this.textInputAction,
//     this.onSubmitted,
//     this.focusNode,
//     this.enabled = true,
//   });

//   @override
//   State<PasswordInput> createState() => _PasswordInputState();
// }

// class _PasswordInputState extends State<PasswordInput> {
//   bool _obscureText = true;

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       controller: widget.controller,
//       onChanged: widget.onChanged,
//       validator: widget.validator,
//       obscureText: _obscureText,
//       textInputAction: widget.textInputAction,
//       onFieldSubmitted: widget.onSubmitted,
//       focusNode: widget.focusNode,
//       enabled: widget.enabled,
//       inputFormatters: [
//         FilteringTextInputFormatter.deny(RegExp(r'\s')),
//       ],
//       decoration: InputDecoration(
//         labelText: widget.label,
//         border: const OutlineInputBorder(),
//         filled: true,
//         fillColor: Get.theme.colorScheme.surfaceVariant.withOpacity(0.5),
//         suffixIcon: IconButton(
//           icon: Icon(
//             _obscureText ? Icons.visibility : Icons.visibility_off,
//           ),
//           onPressed: () {
//             setState(() {
//               _obscureText = !_obscureText;
//             });
//           },
//         ),
//         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       ),
//       style: Get.textTheme.bodyLarge,
//     );
//   }
// }
