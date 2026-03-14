import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// A state management controller for theme switching and persistence.
///
/// This controller manages the application's theme mode using Provider pattern,
/// enabling reactive theme switching across the entire widget tree. It supports
/// light, dark, and system theme modes with smooth transitions.
///
/// Features:
/// - Reactive theme state management
/// - Support for light, dark, and system themes
/// - Automatic UI updates on theme changes
/// - Convenient static access methods
/// - Toggle functionality for quick theme switching
///
/// Usage:
/// ```dart
/// // Access controller
/// final controller = ThemeController.of(context);
///
/// // Toggle theme
/// controller.toggleTheme();
///
/// // Set specific theme
/// controller.setThemeMode(ThemeMode.dark);
///
/// // Listen to changes in widgets
/// Consumer<ThemeController>(
///   builder: (context, controller, child) {
///     return Text('Current theme: ${controller.themeMode}');
///   },
/// );
/// ```
class ThemeController extends ChangeNotifier {
  /// Current theme mode of the application.
  ///
  /// Defaults to [ThemeMode.system] which follows the device's theme setting.
  /// Can be changed using [setThemeMode()] or [toggleTheme()].
  ThemeMode _themeMode = ThemeMode.system;

  /// Gets the current theme mode.
  ///
  /// Returns the active theme mode which can be:
  /// - [ThemeMode.light]: Always use light theme
  /// - [ThemeMode.dark]: Always use dark theme
  /// - [ThemeMode.system]: Follow system preference
  ThemeMode get themeMode => _themeMode;

  /// Sets the theme mode and notifies all listeners.
  ///
  /// This method updates the theme mode and triggers a rebuild of all
  /// widgets that depend on the theme state. The change is immediate
  /// and affects the entire application.
  ///
  /// @param mode The new theme mode to apply
  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  /// Toggles between light and dark themes.
  ///
  /// This method cycles through theme modes:
  /// - If currently light → switches to dark
  /// - If currently dark → switches to light
  /// - If currently system → switches to light (default behavior)
  ///
  /// Useful for theme toggle buttons in the UI.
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

  /// Static method to access the ThemeController from any BuildContext.
  ///
  /// This provides convenient access to the theme controller without
  /// needing to manually traverse the widget tree with Provider.of().
  ///
  /// @param context The build context to find the controller in
  /// @return The ThemeController instance
  /// @throws ProviderNotFoundException if no ThemeController is found
  static ThemeController of(BuildContext context) {
    return Provider.of<ThemeController>(context, listen: false);
  }
}