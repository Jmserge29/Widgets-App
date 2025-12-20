import 'package:flutter/material.dart';

// A custom button widget with a gradient background
class ButtonGradient extends StatelessWidget {
  final String text;
  final double borderRadius;
  final List<Color>? colosgradient;
  final VoidCallback? onPressed;
  const ButtonGradient({
    required this.text,
    this.onPressed,
    this.borderRadius = 10.0,
    this.colosgradient,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final colorTheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          gradient: LinearGradient(
            transform: GradientRotation(45 * 3.1415927 / 180),
            colors:
                colosgradient ??
                [
                  colorTheme.primary.withOpacity(0.8),
                  colorTheme.primary.withOpacity(0.4),
                ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
          child: Text(text, style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
