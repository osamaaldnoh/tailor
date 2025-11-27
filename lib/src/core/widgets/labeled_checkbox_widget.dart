import 'package:flutter/material.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';

class LabeledCheckbox extends StatelessWidget {
  final bool value;
  final String label;
  final ValueChanged<bool> onChanged;
  final double marginTop;
  final bool hasBorder;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final Color? borderColor;
  final double checkboxSize;
  final CrossAxisAlignment crossAxisAlignment;

  const LabeledCheckbox({
    Key? key,
    required this.value,
    required this.label,
    required this.onChanged,
    this.marginTop = 0.0,
    this.hasBorder = true,
    this.padding,
    this.borderRadius,
    this.borderColor,
    this.checkboxSize = 22.0,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: marginTop),
      padding: _getPadding(context),
      decoration: _getDecoration(context),
      child: _buildCheckboxRow(context),
    );
  }

  Widget _buildCheckboxRow(BuildContext context) {
    return Row(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildCheckbox(context),
        const SizedBox(width: 8.0),
        _buildLabel(context),
      ],
    );
  }

  Widget _buildCheckbox(BuildContext context) {
    return SizedBox(
      width: checkboxSize,
      height: checkboxSize,
      child: Checkbox(
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
        checkColor: context.onPrimary,
        activeColor: context.primaryColor,
        value: value,
        onChanged: _handleCheckboxChanged,
      ),
    );
  }

  Widget _buildLabel(BuildContext context) {
    return Expanded(
      child: CustomTextWidget(
        text: label,
        textAlign: TextAlign.start,
        style: context.subBodyMedium,
      ),
    );
  }

  void _handleCheckboxChanged(bool? newValue) {
    if (newValue != null) {
      onChanged(newValue);
    }
  }

  EdgeInsetsGeometry _getPadding(BuildContext context) {
    if (!hasBorder) return EdgeInsets.zero;

    return padding ??
        const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0);
  }

  BoxDecoration? _getDecoration(BuildContext context) {
    if (!hasBorder) return null;

    return BoxDecoration(
      borderRadius: borderRadius ?? BorderRadius.circular(8.0),
      border: Border.all(color: borderColor ?? context.outlineColor),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/widgets/custom_text.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';

// class LabeledCheckbox extends StatelessWidget {
//   final bool value;
//   final String label;
//   final void Function(bool? value) onChanged;
//   final double marginTop;
//   final bool? isBorder ;

//   const LabeledCheckbox({
//     Key? key,
//     required this.value,
//     required this.label,
//     required this.onChanged,
//     this.marginTop = 0,
//     this.isBorder =true,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return 
//     isBorder == true ?Container(
//       margin: EdgeInsets.only(top: marginTop),
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: context.outlineColor),
//                 ),
//                 child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.start,
//         spacing: 8,
//         children: [
//           SizedBox(
//             width: 22, // أو الحجم اللي يناسبك بالضبط
//             height: 22,
//             child: Checkbox(
//               materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
//               visualDensity: VisualDensity.compact,
//               checkColor: context.onPrimary,
//               activeColor: context.primaryColor,
//               value: value,
//               onChanged: onChanged,
//             ),
//           ),

//           CustomTextWidget(
//             text: label,
//             textAlign: TextAlign.center,
//             style: context.subBodyMedium,
//           ),
//         ],
//       ),
//               ):
//     Container(
//       margin: EdgeInsets.only(top: marginTop),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.start,
//         spacing: 8,
//         children: [
//           SizedBox(
//             width: 22, // أو الحجم اللي يناسبك بالضبط
//             height: 22,
//             child: Checkbox(
//               materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
//               visualDensity: VisualDensity.compact,
//               checkColor: context.onPrimary,
//               activeColor: context.primaryColor,
//               value: value,
//               onChanged: onChanged,
//             ),
//           ),

//           CustomTextWidget(
//             text: label,
//             textAlign: TextAlign.center,
//             style: context.subBodyMedium,
//           ),
//         ],
//       ),
//     );
//   }
// }


