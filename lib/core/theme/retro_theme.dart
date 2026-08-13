import 'package:flutter/material.dart';

abstract final class RetroColors {
  static const background = Color(0xFF07131A);
  static const surface = Color(0xFF112A35);
  static const surfaceLight = Color(0xFF1B4555);
  static const neon = Color(0xFF62F6C9);
  static const accent = Color(0xFFFFCC66);
  static const danger = Color(0xFFFF6577);
}

ThemeData buildRetroTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: RetroColors.background,
    colorScheme: const ColorScheme.dark(
      primary: RetroColors.neon,
      secondary: RetroColors.accent,
      error: RetroColors.danger,
      surface: RetroColors.surface,
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5),
      titleLarge: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.1),
    ),
  );
}
