import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/dimensions/app_spacing.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:get/get.dart';

class EmptyWidget extends StatelessWidget {
  final String imageName;
  final String label;
  const EmptyWidget({super.key, required this.imageName, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.m,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // const SizedBox(height: 30),
            Image.asset(imageName, fit: BoxFit.cover, width: Get.width - 100),
            const SizedBox(height: 60),
            Text(
              label,
              style: context.bodyLarge.copyWith(fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}
