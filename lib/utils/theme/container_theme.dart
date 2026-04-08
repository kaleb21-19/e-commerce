import 'package:flutter/material.dart';
import 'package:new_app/utils/constatnts/colors.dart';
import 'package:new_app/utils/constatnts/size.dart';

class TContainerTheme {
  TContainerTheme._();

  // =========================================================
  // LIGHT THEME CARD
  // =========================================================
  static final CardThemeData lightCardTheme = CardThemeData(
    color: TColors.surface,
    elevation: 1,
    shadowColor: Colors.black.withValues(alpha: 0.06),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(TSizes.radiusMd),
    ),
  );

  // =========================================================
  // DARK THEME CARD
  // =========================================================
  static final CardThemeData darkCardTheme = CardThemeData(
    color: TColors.darkSurface,
    elevation: 1,
    shadowColor: Colors.black.withValues(alpha: 0.25),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(TSizes.radiusMd),
    ),
  );

  // =========================================================
  // REUSABLE CONTAINERS
  // =========================================================
  static final BoxDecoration lightContainer = BoxDecoration(
    color: TColors.surface,
    borderRadius: BorderRadius.circular(TSizes.radiusMd),
    boxShadow: TColors.lightShadow,
  );

  static final BoxDecoration darkContainer = BoxDecoration(
    color: TColors.darkSurface,
    borderRadius: BorderRadius.circular(TSizes.radiusMd),
    boxShadow: TColors.darkShadow,
  );
}
