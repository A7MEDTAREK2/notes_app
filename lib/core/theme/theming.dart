import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ☀️ Light Theme
final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFFFF8EE),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
  ),
  cardColor: Colors.white,
  colorScheme: const ColorScheme.light(
    primary: Color(0xFFEF9F27),
    secondary: Color(0xFFFF8FA3),
    surface: Colors.white,
    onSurface: Color(0xFF2D2D2D),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFF2D2D2D)),
    bodyMedium: TextStyle(color: Color(0xFF2D2D2D)),
  ),
  inputDecorationTheme: const InputDecorationTheme(
    fillColor: Color(0xFFF0F3FF),
    filled: true,
  ),
);

// 🌙 Dark Theme - متناسق مع نفس الـ palette
final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF1C1A18), // أسود دافئ زي خلفية الكريمي بس معكوس
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
  ),
  cardColor: const Color(0xFF272421), // كارت دافئ غامق
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFFEF9F27),     // نفس الأصفر تماماً
    secondary: Color(0xFFFF8FA3),   // نفس الپينك تماماً
    surface: Color(0xFF272421),
    onSurface: Color(0xFFFFF8EE),   // النص بقى أبيض كريمي
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFFFFF8EE)),
    bodyMedium: TextStyle(color: Color(0xFFFFF8EE)),
  ),
  inputDecorationTheme: const InputDecorationTheme(
    fillColor: Color(0xFF2E2A26), // الفيلدز غامقة دافئة
    filled: true,
  ),
);

class ThemeCubit extends Cubit<ThemeData> {
  ThemeCubit() : super(lightTheme);

  static const String themeKey = "isDark";

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = state.brightness == Brightness.dark;
    await prefs.setBool(themeKey, !isDark);
    emit(!isDark ? darkTheme : lightTheme);
  }

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(themeKey) ?? false;
    emit(isDark ? darkTheme : lightTheme);
  }
}