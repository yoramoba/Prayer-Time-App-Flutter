import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const _seed = Color(0xff14746f);

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seed,
        brightness: brightness,
      ),
      scaffoldBackgroundColor: isDark
          ? const Color(0xff071a18)
          : const Color(0xfff7f4ed),
      useMaterial3: true,
      fontFamily: 'Roboto',
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        color: isDark ? const Color(0xff102c29) : Colors.white,
      ),
    );
  }
}
