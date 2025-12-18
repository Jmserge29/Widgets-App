import 'package:flutter/material.dart';
import 'package:flutter_widgets_app/config/theme/app_theme.dart';
import 'package:flutter_widgets_app/presentation/home/home_screen.dart';
import 'package:flutter_widgets_app/utils/types/app_theme_types.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.fromAppThemeType(AppThemeTypes.TertiaryTheme),
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
