import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeMode == ThemeMode.light) {
      _themeMode = ThemeMode.dark;
    } else if (_themeMode == ThemeMode.dark) {
      _themeMode = ThemeMode.light;
    } else {
      // For system, default to light
      _themeMode = ThemeMode.light;
    }
    notifyListeners();
  }

  static ThemeController of(BuildContext context) {
    return Provider.of<ThemeController>(context, listen: false);
  }
}