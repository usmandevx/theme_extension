import 'package:flutter/material.dart';
import 'app_theme_extension.dart';

/// A collection of pre-configured theme definitions for the application.
///
/// This class provides ready-to-use theme configurations that combine
/// Material Design's [ThemeData] with custom [AppThemeExtension] properties.
/// It includes both light and dark theme variants optimized for different
/// environments and user preferences.
///
/// The themes are designed to work seamlessly with the glassmorphism widgets
/// and provide consistent visual hierarchy across the entire application.
///
/// Usage:
/// ```dart
/// // Apply light theme
/// MaterialApp(
///   theme: AppThemes.lightTheme,
///   // ...
/// )
///
/// // Apply dark theme
/// MaterialApp(
///   theme: AppThemes.darkTheme,
///   // ...
/// )
///
/// // Access theme extension
/// final theme = Theme.of(context).extension<AppThemeExtension>()!;
/// ```
class AppThemes {
  /// Light theme configuration optimized for bright environments.
  ///
  /// Features:
  /// - High contrast colors for excellent readability
  /// - Subtle glassmorphism effects with moderate blur
  /// - Clean, professional appearance suitable for daytime use
  /// - Optimized color palette for light backgrounds
  ///
  /// Glassmorphism settings:
  /// - Blur: 18.0σ horizontal, 12.0σ vertical (water-like distortion)
  /// - Opacity: 0.7 (balanced transparency)
  /// - Surface: Semi-transparent white overlays
  static final AppThemeExtension lightExtension = AppThemeExtension(
    primaryColor: const Color(0xFF1976D2), // Material Blue 700
    secondaryColor: const Color(0xFF03DAC6), // Teal A400
    accentColor: const Color(0xFFFFC107), // Amber 500
    errorColor: const Color(0xFFB00020), // Red A700
    successColor: const Color(0xFF4CAF50), // Green 500
    warningColor: const Color(0xFFFF9800), // Orange 500
    surfaceColor: const Color(0xFFFFFFFF), // Pure white
    surfaceVariantColor: const Color(0xFFF5F5F5), // Light gray
    glassSurfaceColor: const Color(0x80FFFFFF), // 50% white
    cardColor: const Color(0xFFFFFFFF), // Pure white
    dialogColor: const Color(0xFFFFFFFF), // Pure white
    onPrimaryColor: const Color(0xFFFFFFFF), // White text on blue
    onSecondaryColor: const Color(0xFF000000), // Black text on teal
    onSurfaceColor: const Color(0xFF000000), // Black text on white
    onBackgroundColor: const Color(0xFF000000), // Black text on white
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

  /// Dark theme configuration optimized for low-light environments.
  ///
  /// Features:
  /// - Easy on the eyes in dark environments
  /// - Enhanced glassmorphism effects with stronger blur
  /// - Deep, rich colors that reduce eye strain
  /// - Optimized for nighttime use and battery saving
  ///
  /// Glassmorphism settings:
  /// - Blur: 22.0σ horizontal, 14.0σ vertical (enhanced water distortion)
  /// - Opacity: 0.5 (more transparent for dark backgrounds)
  /// - Surface: Semi-transparent dark overlays
  static final AppThemeExtension darkExtension = AppThemeExtension(
    primaryColor: const Color(0xFF90CAF9), // Blue 200 (lighter for dark theme)
    secondaryColor: const Color(0xFF80DEEA), // Cyan 200
    accentColor: const Color(0xFFFFD54F), // Yellow 300
    errorColor: const Color(0xFFEF5350), // Red 400
    successColor: const Color(0xFF81C784), // Green 400
    warningColor: const Color(0xFFFFB74D), // Orange 400
    surfaceColor: const Color(0xFF121212), // Material Dark surface
    surfaceVariantColor: const Color(0xFF1E1E1E), // Darker variant
    glassSurfaceColor: const Color(0x80121212), // 50% dark surface
    cardColor: const Color(0xFF1E1E1E), // Dark card background
    dialogColor: const Color(0xFF1E1E1E), // Dark dialog background
    onPrimaryColor: const Color(0xFF000000), // Black text on light blue
    onSecondaryColor: const Color(0xFF000000), // Black text on light cyan
    onSurfaceColor: const Color(0xFFFFFFFF), // White text on dark
    onBackgroundColor: const Color(0xFFFFFFFF), // White text on dark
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

  /// Complete light theme configuration combining Material Design with custom extensions.
  ///
  /// This theme includes:
  /// - Material Design 3 color scheme optimized for light mode
  /// - Custom [AppThemeExtension] with glassmorphism support
  /// - Consistent spacing, elevation, and border radius values
  /// - Optimized for readability and modern UI aesthetics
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

  /// Complete dark theme configuration combining Material Design with custom extensions.
  ///
  /// This theme includes:
  /// - Material Design 3 color scheme optimized for dark mode
  /// - Custom [AppThemeExtension] with enhanced glassmorphism effects
  /// - Consistent spacing, elevation, and border radius values
  /// - Optimized for low-light environments and reduced eye strain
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
