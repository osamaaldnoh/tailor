// lib/presentation/widgets/design_system/ds_loading_indicator.dart

import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/constants.dart';

enum DSLoadingSize { small, medium, large }

class DSLoadingIndicator extends StatelessWidget {
  final DSLoadingSize size;
  final Color? color;
  final double strokeWidth;
  final bool useAdaptive;

  const DSLoadingIndicator({
    super.key,
    this.size = DSLoadingSize.medium,
    this.color,
    this.strokeWidth = 3.0,
    this.useAdaptive = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _getColors(context);
    final dimensions = _getDimensions();

    if (useAdaptive) {
      return SizedBox(
        width: dimensions,
        height: dimensions,
        child: CircularProgressIndicator.adaptive(
          valueColor: AlwaysStoppedAnimation<Color>(colors),
          strokeWidth: strokeWidth,
        ),
      );
    }

    return SizedBox(
      width: dimensions,
      height: dimensions,
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(colors),
        strokeWidth: strokeWidth,
      ),
    );
  }

  double _getDimensions() {
    switch (size) {
      case DSLoadingSize.small:
        return DesignTokens.sizeIconS;
      case DSLoadingSize.large:
        return DesignTokens.sizeIconL;
      default:
        return DesignTokens.sizeIconM;
    }
  }

  Color _getColors(BuildContext context) {
    return color ?? Theme.of(context).colorScheme.primary;
  }
}
