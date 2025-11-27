import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/app_icons.dart';
import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomIconWidget extends StatelessWidget {
  final IconData icon;
  final double? size;
  final Color? color;
  const CustomIconWidget({
    super.key,
    required this.icon,
    this.size = DesignTokens.sizeIconXxS,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return FaIcon(icon, size: size, color: color);
  }
}

class CustomIconButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? bgColor;
  final Color? iconColor;
  const CustomIconButtonWidget({
    super.key,
    this.onPressed,
    this.icon = AppIcons.chevronRight,
    this.bgColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            bgColor ?? context.transparent,
          ),
          shape: WidgetStatePropertyAll(CircleBorder()),
          side:
              bgColor == null
                  ? WidgetStatePropertyAll(
                    BorderSide(color: context.outlineColor),
                  )
                  : null,
        ),
        onPressed: onPressed,

        // color: iconColor ?? context.textPrimary,
        icon: CustomIconWidget(
          icon: icon!,
          size: 20,
          color: iconColor ?? context.textPrimary,
        ),
      ),
    );
  }
}
