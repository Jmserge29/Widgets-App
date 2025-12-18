import 'package:flutter/material.dart';
import 'package:flutter_widgets_app/config/theme/app_palette_themes.dart';
import 'package:flutter_widgets_app/utils/types/app_theme_types.dart';

// Define configuration for the app theme
class AppTheme {
  AppTheme._();

  // Factory method to create ThemeData based on AppThemeTypes
  static ThemeData fromAppThemeType(AppThemeTypes themeType) {
    // First Step: Get the color palette for the theme type selected
    final themeSelected = AppPaletteThemes().themes[themeType]!;

    // Second Step:
    final colorScheme = ColorScheme.fromSeed(
      background: themeSelected.backgroundColor,
      seedColor: themeSelected.primaryColor,
      secondary: themeSelected.secondaryColor,
      primary: themeSelected.primaryColor,
    );

    // Third Step: Create and return Object ThemeData
    return ThemeData(
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(centerTitle: true),
      scaffoldBackgroundColor: themeSelected.backgroundColor,
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: themeSelected.textColor),
      ),
    );
  }
}
