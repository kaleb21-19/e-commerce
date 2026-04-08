import 'package:flutter/material.dart';
import 'package:new_app/utils/constatnts/colors.dart';
import 'package:new_app/utils/constatnts/size.dart';
import 'text_theme.dart';

class TInputDecorationTheme {
  TInputDecorationTheme._();

  // =========================================================
  // LIGHT THEME
  // =========================================================
  static final InputDecorationTheme lightInputDecorationTheme =
      InputDecorationTheme(
        filled: true,
        fillColor: TColors.inputLight,

        contentPadding: EdgeInsets.symmetric(
          vertical: TSizes.inputPaddingVertical,
          horizontal: TSizes.inputPaddingHorizontal,
        ),

        hintStyle: TTextTheme.lightTextTheme.labelLarge?.copyWith(
          color: TColors.textTertiary,
        ),

        labelStyle: TTextTheme.lightTextTheme.labelLarge?.copyWith(
          color: TColors.textSecondary,
        ),

        floatingLabelStyle: TTextTheme.lightTextTheme.labelLarge?.copyWith(
          color: TColors.primary, // state = focus
        ),

        prefixIconColor: TColors.iconLight,
        suffixIconColor: TColors.iconLight,

        errorStyle: TTextTheme.lightTextTheme.bodySmall?.copyWith(
          color: TColors.error,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(TSizes.radiusMd),
          borderSide: BorderSide(color: TColors.borderLight),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(TSizes.radiusMd),
          borderSide: BorderSide(color: TColors.primary, width: 1.6),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(TSizes.radiusMd),
          borderSide: BorderSide(color: TColors.error, width: 1.4),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(TSizes.radiusMd),
          borderSide: BorderSide(color: TColors.error, width: 1.6),
        ),
      );

  // =========================================================
  // DARK THEME
  // =========================================================
  static final InputDecorationTheme darkInputDecorationTheme =
      InputDecorationTheme(
        filled: true,
        fillColor: TColors.inputDark,

        contentPadding: EdgeInsets.symmetric(
          vertical: TSizes.inputPaddingVertical,
          horizontal: TSizes.inputPaddingHorizontal,
        ),

        hintStyle: TTextTheme.darkTextTheme.bodyMedium?.copyWith(
          color: TColors.textTertiary,
        ),

        labelStyle: TTextTheme.darkTextTheme.bodyMedium?.copyWith(
          color: TColors.textSecondary,
        ),

        floatingLabelStyle: TTextTheme.darkTextTheme.bodyMedium?.copyWith(
          color: TColors.primary,
        ),

        prefixIconColor: TColors.iconDark,
        suffixIconColor: TColors.iconDark,

        errorStyle: TTextTheme.darkTextTheme.bodySmall?.copyWith(
          color: TColors.error,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(TSizes.radiusMd),
          borderSide: BorderSide(color: TColors.borderDark),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(TSizes.radiusMd),
          borderSide: BorderSide(color: TColors.primary, width: 1.6),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(TSizes.radiusMd),
          borderSide: BorderSide(color: TColors.error),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(TSizes.radiusMd),
          borderSide: BorderSide(color: TColors.error, width: 1.6),
        ),
      );
}
