import 'package:flutter/material.dart';

extension ThemeModeCheck on ThemeMode {
  bool get isLight => this == ThemeMode.light;
  bool get isDark => this == ThemeMode.dark;
}

extension ThemeModeL10n on ThemeMode {
  String localize(BuildContext context) {
    switch (this) {
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.light:
        return 'Light';
      default:
        return "";
    }
  }
}
