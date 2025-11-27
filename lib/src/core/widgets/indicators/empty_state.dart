import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/app_strings.dart';

class EmptyState extends StatelessWidget {
  final String message;
  final IconData icon;
  final double iconSize;
  final Color iconColor;

  const EmptyState({
    super.key,
    this.message = AppStrings.noData,
    this.icon = Icons.info_outline,
    this.iconSize = 48,
    this.iconColor = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: iconSize, color: iconColor),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../../../core/constants/app_colors.dart';

// class EmptyState extends StatelessWidget {
//   final String title;
//   final String message;
//   final IconData icon;
//   final VoidCallback? onAction;
//   final String actionText;

//   const EmptyState({
//     super.key,
//     required this.title,
//     required this.message,
//     this.icon = Icons.info,
//     this.onAction,
//     this.actionText = 'Try Again',
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 64, color: AppColors.textSecondary),
//             const SizedBox(height: 16),
//             Text(
//               title,
//               style: Get.textTheme.titleLarge,
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               message,
//               style: Get.textTheme.bodyMedium,
//               textAlign: TextAlign.center,
//             ),
//             if (onAction != null) ...[
//               const SizedBox(height: 16),
//               ElevatedButton(onPressed: onAction, child: Text(actionText)),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }
