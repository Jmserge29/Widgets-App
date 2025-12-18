import 'dart:ui';
import 'package:flutter_widgets_app/config/theme/app_palette.dart';
import 'package:flutter_widgets_app/utils/types/app_theme_types.dart';

// Define different themes with their respective colors palettes
class AppPaletteThemes {
  AppPaletteThemes();
  Map<AppThemeTypes, AppPalette> themes = {
    AppThemeTypes.PrimaryTheme: AppPalette(
      primaryColor: const Color(0xFF0D47A1),
      secondaryColor: const Color(0xFF1976D2),
      backgroundColor: const Color(0xFFE3F2FD),
      textColor: const Color(0xFF212121),
    ),
    AppThemeTypes.SecondaryTheme: AppPalette(
      primaryColor: const Color(0xFF004D40),
      secondaryColor: const Color(0xFF00796B),
      backgroundColor: const Color(0xFFE0F2F1),
      textColor: const Color(0xFF212121),
    ),
    AppThemeTypes.TertiaryTheme: AppPalette(
      primaryColor: const Color(0xFF4A148C),
      secondaryColor: const Color(0xFF6A1B9A),
      backgroundColor: const Color(0xFFF3E5F5),
      textColor: const Color(0xFF212121),
    ),
    AppThemeTypes.QuaternaryTheme: AppPalette(
      primaryColor: const Color(0xFFB71C1C),
      secondaryColor: const Color(0xFFD32F2F),
      backgroundColor: const Color(0xFFFFEBEE),
      textColor: const Color(0xFF212121),
    ),
  };
}
