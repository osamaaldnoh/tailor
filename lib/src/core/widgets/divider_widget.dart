import 'package:flutter/material.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';

class DividerWidget extends StatelessWidget {
  final double? height;
  final double? thickness;
  const DividerWidget({super.key, this.height, this.thickness = 1});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: context.outlineColor,
      thickness: thickness,
      height: height,
    );
  }
}
