import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:money_planning_app/utils/base_colors.dart';
import 'package:money_planning_app/utils/snack_bar_types.dart';

class SnackBar {
  SnackBar._();

  static Future<void> showSnackBar({
    required String message,
    String? title, // Need key translate, not just plain text (ex. 'success'.tr)
    SnackBarTypes type = SnackBarTypes.info,
    Duration duration = const Duration(seconds: 3),
  }) async {
    if (Get.isSnackbarOpen) await Get.closeCurrentSnackbar();
    final textScheme = Get.theme.textTheme;

    Get.showSnackbar(GetSnackBar(
      snackPosition: SnackPosition.TOP,
      duration: duration,
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      borderRadius: 24,
      backgroundColor: BaseColors.white,
      boxShadows: [
        BoxShadow(
          color: BaseColors.black.withValues(alpha: 0.12),
          blurRadius: 12,
          offset: const Offset(0, 4),
        )
      ],
      icon: Icon(
        type.icon,
        color: type.color,
        size: 38,
      ),
      titleText: Text(
        (title ?? type.titleKey).tr,
        style: textScheme.titleSmall!
            .copyWith(color: BaseColors.black, fontWeight: FontWeight.w600),
      ),
      messageText: Text(
        message,
        style: textScheme.bodyMedium!.copyWith(
            color: BaseColors.black.withValues(alpha: 0.8),
            fontWeight: FontWeight.w400),
      ),
      mainButton: IconButton(
        onPressed: () => Get.closeCurrentSnackbar(),
        icon: Icon(Icons.close, size: 20, color: BaseColors.black),
      ),
      isDismissible: true, // swipe to dismiss
      forwardAnimationCurve: Curves.easeOutCubic,
      reverseAnimationCurve: Curves.easeInCubic,
    ));
  }

  static Future<void> success(String message, {String? title}) =>
      showSnackBar(message: message, title: title, type: SnackBarTypes.success);
  static Future<void> error(String message, {String? title}) =>
      showSnackBar(message: message, title: title, type: SnackBarTypes.error);
  static Future<void> warning(String message, {String? title}) =>
      showSnackBar(message: message, title: title, type: SnackBarTypes.warning);
  static Future<void> info(String message, {String? title}) =>
      showSnackBar(message: message, title: title, type: SnackBarTypes.success);
}
