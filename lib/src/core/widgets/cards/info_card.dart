import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/constants.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/padding_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? iconColor;
  final Color? cardColor;

  const InfoCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.iconColor,
    this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor ?? Theme.of(context).cardColor,
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor ?? context.primaryColor),
              context.spaceS,
              Text(title, style: context.titleMedium),
            ],
          ),
          context.spaceS,
          Text(value, style: context.bodyLarge),
        ],
      ),
    ).p(DesignTokens.spaceM);
  }
}
