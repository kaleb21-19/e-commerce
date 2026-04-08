import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constatnts/colors.dart';

class AppSnackBar {
  static void success(BuildContext context, String message) {
    _show(context, message: message, backgroundColor: TColors.success);
  }

  static void error(BuildContext context, String message) {
    _show(context, message: message, backgroundColor: TColors.error);
  }

  static void info(BuildContext context, String message) {
    _show(context, message: message, backgroundColor: TColors.info);
  }

  static void _show(
    BuildContext context, {
    required String message,
    required Color backgroundColor,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        padding: EdgeInsets.all(20.h),
        content: Text(
          message,
          style: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(color: TColors.textOnPrimary),
        ),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
