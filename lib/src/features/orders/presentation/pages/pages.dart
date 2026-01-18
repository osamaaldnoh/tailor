import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/app_colors.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/types/orders_type.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        title: CustomTextWidget(
          text: "المبيعات",
          style: context.headlineMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColorsLight.textPrimary,
          ),
        ),

        // shadowColor: context.transparent,
        centerTitle: true,
        elevation: 0,
        backgroundColor:
            context.background, // استخدام لون الخلفية بدلاً من الشفافية
        // foregroundColor: context.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            // Grid Items
            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.only(bottom: 100),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                crossAxisCount: 2,
                childAspectRatio: 1.0,

                children:
                    ordersTypes.items
                        .map(
                          (e) => _FeatureCard(
                            color: e.color,
                            icon: e.icon,
                            title: e.title,
                            onTap: e.onTap,
                          ),
                        )
                        .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final Color color;
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.color,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            // color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: context.outlineColor, width: 1.5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon with simple border
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  // border: Border.all(color: color, width: 2),
                ),
                child: Center(
                  child: CustomIconWidget(
                    icon: icon,
                    color: context.iconColors.withOpacity(.8),
                    size: 32,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Title
              Text(
                title,
                textAlign: TextAlign.center,
                style: context.titleMedium?.copyWith(
                  // fontWeight: FontWeight.w600,
                  color: AppColorsLight.iconColors,
                  // height: 1.3,
                ),
                // maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
