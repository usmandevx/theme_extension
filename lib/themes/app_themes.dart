import 'package:flutter/material.dart';
import 'app_theme_extension.dart';

class AppThemes {
  static final AppThemeExtension lightExtension = AppThemeExtension(
    primaryColor: const Color(0xFF1976D2),
    secondaryColor: const Color(0xFF03DAC6),
    accentColor: const Color(0xFFFFC107),
    errorColor: const Color(0xFFB00020),
    successColor: const Color(0xFF4CAF50),
    warningColor: const Color(0xFFFF9800),
    surfaceColor: const Color(0xFFFFFFFF),
    surfaceVariantColor: const Color(0xFFF5F5F5),
    glassSurfaceColor: const Color(0x80FFFFFF),
    cardColor: const Color(0xFFFFFFFF),
    dialogColor: const Color(0xFFFFFFFF),
    onPrimaryColor: const Color(0xFFFFFFFF),
    onSecondaryColor: const Color(0xFF000000),
    onSurfaceColor: const Color(0xFF000000),
    onBackgroundColor: const Color(0xFF000000),
    blurSigma: 15.0, // Higher for water-like effect
    blurSigmaX: 18.0, // Different X blur for water distortion
    blurSigmaY: 12.0, // Different Y blur for water distortion
    glassOpacity: 0.7,
    lowElevation: 2.0,
    mediumElevation: 4.0,
    highElevation: 8.0,
    maxElevation: 16.0,
    smallBorderRadius: 4.0,
    mediumBorderRadius: 8.0,
    largeBorderRadius: 16.0,
    smallSpacing: 8.0,
    mediumSpacing: 16.0,
    largeSpacing: 24.0,
  );

  static final AppThemeExtension darkExtension = AppThemeExtension(
    primaryColor: const Color(0xFF90CAF9),
    secondaryColor: const Color(0xFF80DEEA),
    accentColor: const Color(0xFFFFD54F),
    errorColor: const Color(0xFFEF5350),
    successColor: const Color(0xFF81C784),
    warningColor: const Color(0xFFFFB74D),
    surfaceColor: const Color(0xFF121212),
    surfaceVariantColor: const Color(0xFF1E1E1E),
    glassSurfaceColor: const Color(0x80121212),
    cardColor: const Color(0xFF1E1E1E),
    dialogColor: const Color(0xFF1E1E1E),
    onPrimaryColor: const Color(0xFF000000),
    onSecondaryColor: const Color(0xFF000000),
    onSurfaceColor: const Color(0xFFFFFFFF),
    onBackgroundColor: const Color(0xFFFFFFFF),
    blurSigma: 18.0, // Even higher for dark theme water effect
    blurSigmaX: 22.0, // More pronounced X blur for dark theme
    blurSigmaY: 14.0, // Different Y blur for water distortion
    glassOpacity: 0.5,
    lowElevation: 2.0,
    mediumElevation: 4.0,
    highElevation: 8.0,
    maxElevation: 16.0,
    smallBorderRadius: 4.0,
    mediumBorderRadius: 8.0,
    largeBorderRadius: 16.0,
    smallSpacing: 8.0,
    mediumSpacing: 16.0,
    largeSpacing: 24.0,
  );

  static ThemeData lightTheme = ThemeData.light().copyWith(
    extensions: [lightExtension],
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF1976D2),
      secondary: Color(0xFF03DAC6),
      surface: Color(0xFFFFFFFF),
      background: Color(0xFFFFFFFF),
      error: Color(0xFFB00020),
      onPrimary: Color(0xFFFFFFFF),
      onSecondary: Color(0xFF000000),
      onSurface: Color(0xFF000000),
      onBackground: Color(0xFF000000),
    ),
  );

  static ThemeData darkTheme = ThemeData.dark().copyWith(
    extensions: [darkExtension],
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF90CAF9),
      secondary: Color(0xFF80DEEA),
      surface: Color(0xFF121212),
      background: Color(0xFF121212),
      error: Color(0xFFEF5350),
      onPrimary: Color(0xFF000000),
      onSecondary: Color(0xFF000000),
      onSurface: Color(0xFFFFFFFF),
      onBackground: Color(0xFFFFFFFF),
    ),
  );
}
