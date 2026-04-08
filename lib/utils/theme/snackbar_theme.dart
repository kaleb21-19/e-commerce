import 'package:flutter/material.dart';

import '../constatnts/colors.dart';
import '../constatnts/size.dart';
import 'text_theme.dart';

class TSnackBarTheme {
  static SnackBarThemeData lightSnackBarTheme = SnackBarThemeData(
    backgroundColor: TColors.surface,
    contentTextStyle: TTextTheme.lightTextTheme.bodyMedium?.copyWith(
      color: TColors.textPrimary,
    ),
    actionTextColor: TColors.primary,
    closeIconColor: TColors.textSecondary,
    dismissDirection: DismissDirection.horizontal,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(TSizes.radiusMd),
    ),
    elevation: 4,
    insetPadding: TSizes.screenPadding,
  );

  static SnackBarThemeData darkSnackBarTheme = SnackBarThemeData(
    backgroundColor: TColors.darkSurface,
    contentTextStyle: TTextTheme.darkTextTheme.bodyMedium?.copyWith(
      color: TColors.textOnPrimary,
    ),
    actionTextColor: TColors.primary,
    closeIconColor: TColors.textSecondary,
    dismissDirection: DismissDirection.horizontal,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(TSizes.radiusMd),
    ),
    elevation: 6,
    insetPadding: TSizes.screenPadding,
  );
}
