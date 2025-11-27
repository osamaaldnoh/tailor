import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/dimensions/app_radius.dart';
import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';
import 'package:tailoring/src/core/extensions/padding_extensions.dart';

class PrimaryCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final double? elevation;
  final double? padding;
  final BorderRadiusGeometry? borderRadius;

  const PrimaryCard({
    super.key,
    required this.child,
    this.color,
    this.elevation = 2,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color ?? Theme.of(context).cardColor,
      elevation: elevation,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? AppRadius.card,
      ),
      child: child.p(padding ?? DesignTokens.spaceM),
    );
  }
}
