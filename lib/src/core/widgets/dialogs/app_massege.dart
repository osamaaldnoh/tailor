import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:tailoring/src/core/constants/dimensions/app_radius.dart';
import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';
import 'package:tailoring/src/core/enums/button_variant.dart';
import 'package:tailoring/src/core/extensions/padding_extensions.dart';
import 'package:tailoring/src/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/asset_constants.dart';
import 'package:tailoring/src/core/constants/dimensions/app_spacing.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_messages_string.dart';
import 'package:tailoring/src/core/extensions/message_extensions.dart';
import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// ================================== [Service Classes] ==================================

abstract class MessageService {
  Future<bool?> showToast({
    required ToastType toastType,
    required String message,
    Color? backgroundColor,
    Color? textColor,
  });

  void showSnackBar({
    required String message,
    String? title,
    SnackPosition? position,
    required ToastType toastType,
    Duration duration = const Duration(seconds: 4),
  });

  Future<bool> showConfirmationDialog({
    String title = AppMessagesString.exitConfirmationTitle,
    String message = AppMessagesString.exitConfirmationMessage,
    String confirmText = 'نعم',
    String cancelText = 'لا',
    Color? backgroundColor,
    Color? confirmTextColor,
    Color? cancelTextColor,
    Color? buttonColor,
    VoidCallback? onConfirm,
  });

  void showSuccessDialog({
    String? message,
    String? animationPath,
    Duration autoCloseDuration = const Duration(seconds: 2),
  });

  void showDeleteDialog({
    required String message,
    required VoidCallback onConfirm,
    BuildContext? context,
  });

  void showPostConfirmationDialog({
    required String title,
    required String message,
    required VoidCallback onConfirm,
    required Future<bool> Function() postOperation,
    String? confirmImagePath,
  });
}

class MessageServiceImpl implements MessageService {
  @override
  Future<bool?> showToast({
    required ToastType toastType,
    required String message,
    Color? backgroundColor,
    Color? textColor,
  }) {
    return Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: backgroundColor ?? toastType.getColor(),
      textColor: textColor ?? Colors.white,
      fontSize: 14.0,
    );
  }

  @override
  void showSnackBar({
    required String message,
    String? title,
    SnackPosition? position,
    required ToastType toastType,
    Duration duration = const Duration(seconds: 4),
  }) {
    // Get.closeAllSnackbars();

    final color = toastType.getColor();
    final context = Get.context;
    if (context == null) return;

    Get.rawSnackbar(
      snackPosition: position ?? SnackPosition.TOP,
      backgroundColor: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      borderRadius: 16,
      duration: duration,
      animationDuration: const Duration(milliseconds: 350),
      boxShadows: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
      messageText: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(toastType.getIcon(), color: color, size: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title?.isNotEmpty == true
                      ? title!
                      : toastType.getDefaultTitle(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.normal,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => Get.closeAllSnackbars(),
            child: const Padding(
              padding: EdgeInsets.only(left: 8.0),
              child: Icon(Icons.close, size: 18, color: Colors.black45),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Future<bool> showConfirmationDialog({
    String title = AppMessagesString.exitConfirmationTitle,
    String message = AppMessagesString.exitConfirmationMessage,
    String confirmText = 'نعم',
    String cancelText = 'لا',
    Color? backgroundColor,
    Color? confirmTextColor,
    Color? cancelTextColor,
    Color? buttonColor,
    VoidCallback? onConfirm,
  }) async {
    final context = Get.context;
    if (context == null) return false;

    bool result = false;

    await Get.dialog(
      Dialog(
        backgroundColor: backgroundColor ?? context.onBackground,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.dialog),
        child: ConfirmationDialogContent(
          title: title,
          message: message,
          confirmText: confirmText,
          cancelText: cancelText,
          onConfirm: () {
            result = true;
            onConfirm?.call();
            Get.back();
          },
          onCancel: () {
            result = false;
            Get.back();
          },
        ),
      ),
      barrierDismissible: false,
    );

    return result;
  }

  @override
  void showSuccessDialog({
    String? message,
    String? animationPath,
    Duration autoCloseDuration = const Duration(seconds: 2),
  }) {
    Get.dialog(
      SuccessDialog(
        message: message,
        animationPath: animationPath,
        autoCloseDuration: autoCloseDuration,
      ),
      barrierDismissible: false,
    );
  }

  @override
  void showDeleteDialog({
    required String message,
    required VoidCallback onConfirm,
    BuildContext? context,
  }) {
    final ctx = context ?? Get.context;
    if (ctx == null) return;

    showCupertinoModalPopup(
      context: ctx,
      builder:
          (context) =>
              DeleteConfirmationDialog(message: message, onConfirm: onConfirm),
    );
  }

  @override
  void showPostConfirmationDialog({
    required String title,
    required String message,
    required VoidCallback onConfirm,
    required Future<bool> Function() postOperation,
    String? confirmImagePath,
  }) {
    Get.dialog(
      PostConfirmationDialog(
        title: title,
        message: message,
        confirmImagePath: confirmImagePath,
        onConfirm: () async {
          Get.back();
          bool result = await postOperation();
          if (result) {
            showSuccessDialog();
          }
        },
      ),
    );
  }
}

/// ================================== [Dialog Widget Classes] ==================================

class ConfirmationDialogContent extends StatelessWidget {
  final String title;
  final String message;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const ConfirmationDialogContent({
    super.key,
    required this.title,
    required this.message,
    required this.confirmText,
    required this.cancelText,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomTextWidget(text: title, style: context.headlineSmall),
        context.spaceM,
        CustomTextWidget(text: message, style: context.bodySmall),
        context.spaceL,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: DSButton(
                label: confirmText,
                padding: AppSpacing.buttonSmall,
                onPressed: onConfirm,
              ),
            ),
            context.spaceM,
            Expanded(
              child: DSButton(
                variant: DSButtonVariant.text,
                label: cancelText,
                padding: AppSpacing.buttonSmall,
                onPressed: onCancel,
              ),
            ),
          ],
        ),
      ],
    ).p20;
  }
}

class SuccessDialog extends StatelessWidget {
  final String? message;
  final String? animationPath;
  final Duration autoCloseDuration;

  const SuccessDialog({
    super.key,
    this.message,
    this.animationPath,
    required this.autoCloseDuration,
  });

  @override
  Widget build(BuildContext context) {
    Timer(autoCloseDuration, () => Get.back());

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              animationPath ?? AssetConstants.successAnimation,
              width: 120,
              height: 120,
              repeat: false,
            ),
            const SizedBox(height: 16),
            Text(
              message ?? 'تم الترحيل بنجاح!',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class DeleteConfirmationDialog extends StatelessWidget {
  final String message;
  final VoidCallback onConfirm;

  const DeleteConfirmationDialog({
    super.key,
    required this.message,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: context.onBackground,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.dialog),
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              context.spaceXL,
              Container(
                padding: AppSpacing.m,
                decoration: BoxDecoration(
                  color: context.errorColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.warning_amber_rounded,
                  size: DesignTokens.sizeIconM,
                  color: context.errorColor,
                ),
              ),
              context.spaceM,
              CustomTextWidget(
                text: 'تأكيد الحذف',
                style: context.headlineMedium,
              ),
              context.spaceS,
              CustomTextWidget(text: message, style: context.titleMedium),
              context.spaceM,
              Row(
                children: [
                  Expanded(
                    child: DSButton(
                      variant: DSButtonVariant.danger,
                      label: "نعم",
                      onPressed: () {
                        onConfirm();
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  context.spaceM,
                  Expanded(
                    child: DSButton(
                      variant: DSButtonVariant.secondary,
                      label: "لا",
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ],
              ).hP20,
              context.spaceM,
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              onTap: () => Get.back(),
              child:
                  FaIcon(
                    FontAwesomeIcons.xmark,
                    color: context.textSecondary,
                    size: DesignTokens.sizeIconS,
                  ).p16,
            ),
          ),
        ],
      ),
    );
  }
}

class PostConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final String? confirmImagePath;
  final VoidCallback onConfirm;

  const PostConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    this.confirmImagePath,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: context.onBackground,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.dialog),
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              context.spaceXL,
              SizedBox(
                width: 60,
                height: 60,
                child: Image.asset(
                  confirmImagePath ?? AssetConstants.confirmImage,
                ),
              ),
              context.spaceM,
              CustomTextWidget(text: title, style: context.bodyLarge),
              context.spaceM,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    Expanded(
                      child: DSButton(label: "نعم", onPressed: onConfirm),
                    ),
                    context.spaceM,
                    Expanded(
                      child: DSButton(
                        variant: DSButtonVariant.secondary,
                        label: "لا",
                        onPressed: () => Get.back(),
                      ),
                    ),
                  ],
                ),
              ),
              context.spaceM,
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              onTap: () => Get.back(),
              child:
                  Icon(
                    Icons.close,
                    color: context.textSecondary,
                    size: DesignTokens.sizeIconS,
                  ).p16,
            ),
          ),
        ],
      ),
    );
  }
}

/// ================================== [Service Provider] ==================================

class MessageServiceProvider {
  static final MessageService _instance = MessageServiceImpl();

  static MessageService get instance => _instance;

  // Shortcut methods for quick access
  static Future<bool?> toast({
    required ToastType toastType,
    required String message,
    Color? backgroundColor,
    Color? textColor,
  }) => _instance.showToast(
    toastType: toastType,
    message: message,
    backgroundColor: backgroundColor,
    textColor: textColor,
  );

  static void snackBar({
    required String message,
    String? title,
    SnackPosition? position,
    required ToastType toastType,
    Duration duration = const Duration(seconds: 1),
  }) => _instance.showSnackBar(
    message: message,
    title: title,
    position: position,
    toastType: toastType,
    duration: duration,
  );

  static Future<bool> confirmationDialog({
    String title = AppMessagesString.exitConfirmationTitle,
    String message = AppMessagesString.exitConfirmationMessage,
    String confirmText = 'نعم',
    String cancelText = 'لا',
    Color? backgroundColor,
    Color? confirmTextColor,
    Color? cancelTextColor,
    Color? buttonColor,
    VoidCallback? onConfirm,
  }) => _instance.showConfirmationDialog(
    title: title,
    message: message,
    confirmText: confirmText,
    cancelText: cancelText,
    backgroundColor: backgroundColor,
    confirmTextColor: confirmTextColor,
    cancelTextColor: cancelTextColor,
    buttonColor: buttonColor,
    onConfirm: onConfirm,
  );

  static void successDialog({
    String? message,
    String? animationPath,
    Duration autoCloseDuration = const Duration(seconds: 2),
  }) => _instance.showSuccessDialog(
    message: message,
    animationPath: animationPath,
    autoCloseDuration: autoCloseDuration,
  );

  static void deleteDialog({
    required String message,
    required VoidCallback onConfirm,
    BuildContext? context,
  }) => _instance.showDeleteDialog(
    message: message,
    onConfirm: onConfirm,
    context: context,
  );

  static void postConfirmationDialog({
    required String title,
    required String message,
    required VoidCallback onConfirm,
    required Future<bool> Function() postOperation,
    String? confirmImagePath,
  }) => _instance.showPostConfirmationDialog(
    title: title,
    message: message,
    onConfirm: onConfirm,
    postOperation: postOperation,
    confirmImagePath: confirmImagePath,
  );
}

// import 'dart:async';
// import 'package:tailoring/src/core/constants/dimensions/app_radius.dart';
// import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';
// import 'package:tailoring/src/core/enums/button_variant.dart';
// import 'package:tailoring/src/core/extensions/padding_extensions.dart';
// import 'package:tailoring/src/core/widgets/custom_text.dart';
// import 'package:flutter/material.dart';
// import 'package:tailoring/src/core/constants/asset_constants.dart';
// import 'package:tailoring/src/core/constants/dimensions/app_spacing.dart';
// import 'package:tailoring/src/core/enums/status.dart';
// import 'package:tailoring/src/core/extensions/context_extensions.dart';
// import 'package:tailoring/src/core/extensions/style_context.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/constants/app_messages_string.dart';
// import 'package:tailoring/src/core/extensions/message_extensions.dart';
// import 'package:tailoring/src/core/widgets/buttons/custom_button.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:lottie/lottie.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// /// ================================== [الواجهة الرئيسية للرسائل] ==================================
// abstract class MessageService {
//   Future<bool?> showToast({
//     required ToastType toastType,
//     required String message,
//     Color? backgroundColor,
//     Color? textColor,
//   });

//   void showSnackBar({
//     required String message,
//     String? title,
//     SnackPosition? position,
//     required ToastType toastType,
//     Duration duration = const Duration(seconds: 4),
//   });

//   Future<bool> showConfirmationDialog({
//     String title = AppMessagesString.exitConfirmationTitle,
//     String message = AppMessagesString.exitConfirmationMessage,
//     String confirmText = 'نعم',
//     String cancelText = 'لا',
//     Color? backgroundColor,
//     Color? confirmTextColor,
//     Color? cancelTextColor,
//     Color? buttonColor,
//     VoidCallback? onConfirm,
//   });

//   void showSuccessDialog({
//     String? message,
//     String? animationPath,
//     Duration autoCloseDuration = const Duration(seconds: 2),
//   });

//   void showDeleteDialog({
//     required String message,
//     required VoidCallback onConfirm,
//     BuildContext? context,
//   });

//   void showPostConfirmationDialog({
//     required String title,
//     required String message,
//     required VoidCallback onConfirm,
//     required Future<bool> Function() postOperation,
//     String? confirmImagePath,
//   });
// }

// /// ================================== [تنفيذ الخدمة الكاملة] ==================================
// class MessageServiceImpl implements MessageService {
//   @override
//   Future<bool?> showToast({
//     required ToastType toastType,
//     required String message,
//     Color? backgroundColor,
//     Color? textColor,
//   }) {
//     return Fluttertoast.showToast(
//       msg: message,
//       toastLength: Toast.LENGTH_SHORT,
//       gravity: ToastGravity.BOTTOM,
//       backgroundColor: backgroundColor ?? toastType.getColor(),
//       textColor: textColor ?? Colors.white,
//       fontSize: 14.0,
//     );
//   }

//   @override
//   void showSnackBar({
//     required String message,
//     String? title,
//     SnackPosition? position,
//     required ToastType toastType,
//     Duration duration = const Duration(seconds: 4),
//   }) {
//     Get.closeAllSnackbars();

//     final color = toastType.getColor();
//     final context = Get.context;
//     if (context == null) return;

//     Get.rawSnackbar(
//       snackPosition: position ?? SnackPosition.TOP,
//       backgroundColor: Colors.white,
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       borderRadius: 16,
//       duration: duration,
//       animationDuration: const Duration(milliseconds: 350),
//       boxShadows: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.06),
//           blurRadius: 10,
//           offset: const Offset(0, 4),
//         ),
//       ],
//       messageText: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Container(
//             width: 4,
//             height: 40,
//             decoration: BoxDecoration(
//               color: color,
//               borderRadius: BorderRadius.circular(4),
//             ),
//           ),
//           const SizedBox(width: 10),
//           Container(
//             alignment: Alignment.center,
//             padding: const EdgeInsets.all(6),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.15),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(toastType.getIcon(), color: color, size: 16),
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title?.isNotEmpty == true
//                       ? title!
//                       : toastType.getDefaultTitle(),
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 Text(
//                   message,
//                   style: const TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.normal,
//                     color: Colors.black54,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: () => Get.closeAllSnackbars(),
//             child: const Padding(
//               padding: EdgeInsets.only(left: 8.0),
//               child: Icon(Icons.close, size: 18, color: Colors.black45),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Future<bool> showConfirmationDialog({
//     String title = AppMessagesString.exitConfirmationTitle,
//     String message = AppMessagesString.exitConfirmationMessage,
//     String confirmText = 'نعم',
//     String cancelText = 'لا',
//     Color? backgroundColor,
//     Color? confirmTextColor,
//     Color? cancelTextColor,
//     Color? buttonColor,
//     VoidCallback? onConfirm,
//   }) async {
//     final context = Get.context;
//     if (context == null) return false;

//     bool result = false;

//     await Get.dialog(
//       Dialog(
//         backgroundColor: backgroundColor ?? context.onBackground,
//         shape: RoundedRectangleBorder(borderRadius: AppRadius.dialog),
//         child:
//             Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 CustomTextWidget(text: title, style: context.headlineSmall),
//                 context.spaceM,
//                 CustomTextWidget(text: message, style: context.bodySmall),
//                 context.spaceL,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Expanded(
//                       child: DSButton(
//                         // variant: DSButtonVariant.text,
//                         label: confirmText,
//                         padding: AppSpacing.buttonSmall,
//                         onPressed: () {
//                           result = true;
//                           onConfirm?.call();
//                           Get.back();
//                         },
//                       ),
//                       // TextButton(
//                       //   style: TextButton.styleFrom(
//                       //     // padding: AppSpacing.vxs,
//                       //     padding: AppSpacing.buttonSmall,
//                       //     visualDensity: VisualDensity.compact,
//                       //     alignment: Alignment.center,
//                       //     //   backgroundColor: buttonColor ?? context.primaryColor,
//                       //     //   foregroundColor:
//                       //     //       confirmTextColor ?? context.onPrimary,
//                       //     //   shape: RoundedRectangleBorder(
//                       //     //     borderRadius: BorderRadius.circular(30),
//                       //     //   ),
//                       //   ),
//                       //   onPressed: () {
//                       //     result = true;
//                       //     onConfirm?.call();
//                       //     Get.back();
//                       //   },
//                       //   child: Text(confirmText),
//                       // ),
//                     ),
//                     context.spaceM,
//                     Expanded(
//                       child: DSButton(
//                         variant: DSButtonVariant.text,
//                         label: cancelText,
//                         padding: AppSpacing.buttonSmall,
//                         onPressed: () {
//                           result = false;
//                           Get.back();
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ).p20,
//       ),
//       barrierDismissible: false,
//     );

//     return result;
//   }

//   @override
//   void showSuccessDialog({
//     String? message,
//     String? animationPath,
//     Duration autoCloseDuration = const Duration(seconds: 2),
//   }) {
//     Get.dialog(
//       Dialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Lottie.asset(
//                 animationPath ?? AssetConstants.successAnimation,
//                 width: 120,
//                 height: 120,
//                 repeat: false,
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 message ?? 'تم الترحيل بنجاح!',
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.green,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       ),
//       barrierDismissible: false,
//     );

//     Timer(autoCloseDuration, () => Get.back());
//   }

//   @override
//   void showDeleteDialog({
//     required String message,
//     required VoidCallback onConfirm,
//     BuildContext? context,
//   }) {
//     final ctx = context ?? Get.context;
//     if (ctx == null) return;

//     showDialog(
//       context: ctx,
//       builder:
//           (context) =>
//               DeleteConfirmationDialog(message: message, onConfirm: onConfirm),
//     );
//   }

//   @override
//   void showPostConfirmationDialog({
//     required String title,
//     required String message,
//     required VoidCallback onConfirm,
//     required Future<bool> Function() postOperation,
//     String? confirmImagePath,
//   }) {
//     Get.dialog(
//       PostConfirmationDialog(
//         title: title,
//         message: message,
//         confirmImagePath: confirmImagePath,
//         onConfirm: () async {
//           Get.back();
//           bool result = await postOperation();
//           if (result) {
//             showSuccessDialog();
//           }
//         },
//       ),
//     );
//   }
// }

// /// ================================== [نافذة تأكيد الحذف] ==================================
// class DeleteConfirmationDialog extends StatelessWidget {
//   final String message;
//   final VoidCallback onConfirm;

//   const DeleteConfirmationDialog({
//     super.key,
//     required this.message,
//     required this.onConfirm,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: context.onBackground,
//       shape: RoundedRectangleBorder(borderRadius: AppRadius.dialog),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Stack(
//             children: [
//               Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   context.spaceXL,
//                   Container(
//                     padding: AppSpacing.m,
//                     decoration: BoxDecoration(
//                       color: context.errorColor.withOpacity(0.15),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       Icons.warning_amber_rounded,
//                       size: DesignTokens.sizeIconM,
//                       color: context.errorColor,
//                     ),
//                   ),
//                   context.spaceM,
//                   CustomTextWidget(
//                     text: 'تأكيد الحذف',
//                     style: context.headlineMedium,
//                   ),
//                   context.spaceS,
//                   CustomTextWidget(text: message, style: context.titleMedium),
//                   context.spaceM,
//                   Row(
//                     children: [
//                       Expanded(
//                         child: DSButton(
//                           variant: DSButtonVariant.danger,
//                           label: "نعم",
//                           onPressed: () {
//                             onConfirm();
//                             Navigator.pop(context);
//                           },
//                         ),
//                         // ElevatedButton(
//                         //   style: ElevatedButton.styleFrom(
//                         //     backgroundColor: context.errorColor,
//                         //     foregroundColor: context.onPrimary,
//                         //     shape: RoundedRectangleBorder(
//                         //       borderRadius: BorderRadius.circular(12),
//                         //     ),
//                         //   ),
//                         //   onPressed: () {
//                         //     onConfirm();
//                         //     Navigator.pop(context);
//                         //   },
//                         //   child: Text(
//                         //     "نعم",
//                         //     style: context.bodyLarge?.apply(
//                         //       color: context.onPrimary,
//                         //     ),
//                         //   ),
//                         // ),
//                       ),
//                       context.spaceM,
//                       Expanded(
//                         child: DSButton(
//                           variant: DSButtonVariant.secondary,
//                           label: "لا",
//                           onPressed: () => Navigator.pop(context),
//                         ),
//                         //  OutlinedButton(
//                         //   style: OutlinedButton.styleFrom(
//                         //     backgroundColor: const Color(
//                         //       0xFF9E9E9E,
//                         //     ).withOpacity(.25),
//                         //     side: BorderSide.none,
//                         //     shape: RoundedRectangleBorder(
//                         //       borderRadius: BorderRadius.circular(12),
//                         //     ),
//                         //   ),
//                         //   onPressed: () => Navigator.pop(context),
//                         //   child: Text(
//                         //     "لا",
//                         //     style: context.bodyLarge?.apply(
//                         //       color: Theme.of(context).hintColor,
//                         //     ),
//                         //   ),
//                         // ),
//                       ),
//                     ],
//                   ).hP20,
//                   context.spaceM,
//                 ],
//               ),
//               Align(
//                 alignment: Alignment.topRight,
//                 child: GestureDetector(
//                   onTap: () => Get.back(),
//                   child:
//                       FaIcon(
//                         FontAwesomeIcons.xmark,
//                         color: context.textSecondary,
//                         size: DesignTokens.sizeIconS,
//                       ).p16,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// ================================== [نافذة تأكيد الترحيل] ==================================
// class PostConfirmationDialog extends StatelessWidget {
//   final String title;
//   final String message;
//   final String? confirmImagePath;
//   final VoidCallback onConfirm;

//   const PostConfirmationDialog({
//     super.key,
//     required this.title,
//     required this.message,
//     this.confirmImagePath,
//     required this.onConfirm,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: context.onBackground,
//       shape: RoundedRectangleBorder(borderRadius: AppRadius.dialog),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Stack(
//             children: [
//               Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   context.spaceXL,
//                   SizedBox(
//                     width: 60,
//                     height: 60,
//                     child: Image.asset(
//                       confirmImagePath ?? AssetConstants.confirmImage,
//                     ),
//                   ),
//                   context.spaceM,
//                   CustomTextWidget(text: title, style: context.bodyLarge),
//                   context.spaceM,
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 30),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: DSButton(label: "نعم", onPressed: onConfirm),
//                         ),
//                         context.spaceM,
//                         Expanded(
//                           child: DSButton(
//                             variant: DSButtonVariant.secondary,
//                             label: "لا",
//                             onPressed: () => Get.back(),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   context.spaceM,
//                 ],
//               ),
//               Align(
//                 alignment: Alignment.topRight,
//                 child: GestureDetector(
//                   onTap: () => Get.back(),
//                   child:
//                       Icon(
//                         Icons.close,
//                         color: context.textSecondary,
//                         size: DesignTokens.sizeIconS,
//                       ).p16,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
