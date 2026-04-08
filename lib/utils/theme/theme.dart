import 'package:flutter/material.dart';

import 'app_bar_theme.dart';
import 'container_theme.dart';
import 'elevated_button_theme.dart';
import 'input_field_theme.dart';
import 'snackbar_theme.dart';
import 'text_theme.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,

    textTheme: TTextTheme.lightTextTheme,
    elevatedButtonTheme: TButtonTheme.lightElevatedButtonTheme,
    textButtonTheme: TButtonTheme.lightTextButtonTheme,
    outlinedButtonTheme: TButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: TInputDecorationTheme.lightInputDecorationTheme,
    cardTheme: TContainerTheme.lightCardTheme,
    bottomSheetTheme: BottomSheetThemeData(),
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    snackBarTheme: TSnackBarTheme.lightSnackBarTheme,
  );
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    textTheme: TTextTheme.darkTextTheme,
    elevatedButtonTheme: TButtonTheme.darkElevatedButtonTheme,
    textButtonTheme: TButtonTheme.darkTextButtonTheme,
    outlinedButtonTheme: TButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: TInputDecorationTheme.darkInputDecorationTheme,
    cardTheme: TContainerTheme.darkCardTheme,
    bottomSheetTheme: BottomSheetThemeData(),
  );
}
