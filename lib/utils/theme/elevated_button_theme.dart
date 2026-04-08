import 'package:flutter/material.dart';
import 'package:new_app/utils/constatnts/colors.dart';
import 'package:new_app/utils/constatnts/size.dart';

import 'text_theme.dart';

class TButtonTheme {
  TButtonTheme._();

  // =========================================================
  // LIGHT THEME
  // =========================================================
  static final ElevatedButtonThemeData lightElevatedButtonTheme =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: TColors.primary,
          foregroundColor: TColors.textOnPrimary,
          textStyle: TTextTheme.lightTextTheme.labelLarge,
          padding: EdgeInsets.symmetric(
            vertical: TSizes.hMd,
            horizontal: TSizes.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(TSizes.radiusMd),
          ),
        ),
      );

  static final OutlinedButtonThemeData lightOutlinedButtonTheme =
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          textStyle: TTextTheme.lightTextTheme.labelLarge,
          foregroundColor: TColors.primary,
          side: BorderSide(color: TColors.primary, width: 1.4),
          padding: EdgeInsets.symmetric(
            vertical: TSizes.hMd,
            horizontal: TSizes.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(TSizes.radiusMd),
          ),
        ),
      );

  static final TextButtonThemeData lightTextButtonTheme = TextButtonThemeData(
    style: TextButton.styleFrom(
      textStyle: TTextTheme.lightTextTheme.labelLarge,
      foregroundColor: TColors.primary,
      padding: EdgeInsets.symmetric(
        vertical: TSizes.hMd,
        horizontal: TSizes.md,
      ),
    ),
  );

  // =========================================================
  // DARK THEME
  // =========================================================
  static final ElevatedButtonThemeData darkElevatedButtonTheme =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: TColors.primary,
          foregroundColor: TColors.textOnPrimary,
          textStyle: TTextTheme.darkTextTheme.labelLarge,
          padding: EdgeInsets.symmetric(
            vertical: TSizes.hMd,
            horizontal: TSizes.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(TSizes.radiusMd),
          ),
        ),
      );

  static final OutlinedButtonThemeData darkOutlinedButtonTheme =
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          textStyle: TTextTheme.darkTextTheme.labelLarge,
          foregroundColor: TColors.primary,
          side: BorderSide(color: TColors.primary, width: 1.4),
          padding: EdgeInsets.symmetric(
            vertical: TSizes.hMd,
            horizontal: TSizes.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(TSizes.radiusMd),
          ),
        ),
      );

  static final TextButtonThemeData darkTextButtonTheme = TextButtonThemeData(
    style: TextButton.styleFrom(
      textStyle: TTextTheme.darkTextTheme.labelLarge,
      foregroundColor: TColors.primary,
      padding: EdgeInsets.symmetric(
        vertical: TSizes.hMd,
        horizontal: TSizes.md,
      ),
    ),
  );
}
