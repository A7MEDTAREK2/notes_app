import 'package:flutter/material.dart';
import 'colors manegments.dart';

class TxtStyle {
  static const TextStyle size14w800primary = TextStyle(color: Colorsmanegments.secoundry, fontSize: 14, fontWeight: FontWeight.w800);
  static const TextStyle size24w400primary = TextStyle(color: Colorsmanegments.primary, fontSize: 24 , fontWeight: FontWeight.w400);
  static const TextStyle size12w400black = TextStyle(color: Colorsmanegments.black, fontSize: 12, fontWeight: FontWeight.w400);
  static const TextStyle size24w400white = TextStyle(color: Colorsmanegments.primary, fontSize: 24 , fontWeight: FontWeight.w400);
  static const TextStyle size12w400white = TextStyle(color: Colorsmanegments.primary, fontSize: 12, fontWeight: FontWeight.w400);
  static const TextStyle size24w400black = TextStyle(color: Colorsmanegments.black, fontSize: 24, fontWeight: FontWeight.w900);

  // theme
  static TextStyle settingsTitle(bool isDark) => TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: isDark ? Colors.white : const Color(0xFF2D2D2D),
  );

  static TextStyle cardTitle(bool isDark) => TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: isDark ? Colors.white : const Color(0xFF2D2D2D),
  );

  static TextStyle settingItem(bool isDark) => TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: isDark ? Colors.white : const Color(0xFF2D2D2D),
  );

  static TextStyle sectionTitle(bool isDark) => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: isDark ? Colors.white : const Color(0xFF2D2D2D),
  );

  static TextStyle subText(bool isDark) => TextStyle(
    fontSize: 13,
    color: isDark ? Colors.white60 : Colors.grey,
  );

  static TextStyle emailText(bool isDark) => TextStyle(
    fontSize: 12,
    color: isDark ? Colors.white38 : Colors.black26,
  );

  static TextStyle versionText(bool isDark) => TextStyle(
    fontSize: 13,
    color: isDark ? Colors.white38 : Colors.black26,
  );

}