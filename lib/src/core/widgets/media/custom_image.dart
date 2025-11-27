import 'dart:typed_data';

import 'package:tailoring/src/core/constants/asset_constants.dart';
import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {
  const CustomImage({
    this.image = AssetConstants.placeholder,
    super.key,
    this.width = 100,
    this.height = 100,
    this.bgColor,
    this.borderWidth = 0,
    this.borderColor,
    this.trBackground = false,
    this.fit = BoxFit.cover,
    this.radius = 15,
    this.borderRadius,
    this.isShadow = true,
    this.imageMemory,
  });

  final Uint8List? imageMemory;
  final String image;
  final double width;
  final double height;
  final double borderWidth;
  final bool isShadow;
  final Color? borderColor;
  final Color? bgColor;
  final bool trBackground;
  final double radius;
  final BorderRadiusGeometry? borderRadius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: borderRadius ?? BorderRadius.circular(radius),
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(radius),
        child:
            imageMemory != null && imageMemory != []
                ? Image.memory(imageMemory!, fit: fit)
                : Image.asset(image, fit: fit),
      ),
    );
  }
}
