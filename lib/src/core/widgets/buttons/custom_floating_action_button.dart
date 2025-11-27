import 'package:flutter/material.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';

import '../custom_icon_widget.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final IconData icon;
  final double iconSize;

  const CustomFloatingActionButton({
    super.key,
    required this.onPressed,
    this.backgroundColor,
    this.iconColor,
    required this.icon,
    this.iconSize = 25.0,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: backgroundColor ?? context.primaryColor,
      onPressed: onPressed,
      child: CustomIconWidget(
        icon: icon,
        color: iconColor ?? context.onPrimary,
        size: iconSize,
      ),
    );
  }
}
