import 'dart:ui';

import 'package:flutter/material.dart';

/// A comprehensive theme extension that provides centralized access to all design tokens
/// including colors, spacing, typography, elevations, and advanced glassmorphism effects.
///
/// This extension enables:
/// - Consistent theming across the entire application
/// - Runtime theme switching with smooth animations
/// - Advanced glassmorphism effects with water-like blur distortion
/// - Centralized design token management
///
/// Usage:
/// ```dart
/// final theme = Theme.of(context).extension<AppThemeExtension>()!;
/// final primaryColor = theme.primaryColor;
/// final spacing = theme.mediumSpacing;
/// ```
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  /// Primary brand color used for main actions, buttons, and key UI elements.
  /// Typically the most prominent color in the design system.
  final Color primaryColor;

  /// Secondary color used for complementary elements and accents.
  /// Provides visual hierarchy and supports the primary color.
  final Color secondaryColor;

  /// Accent color used for highlights, special states, and attention-grabbing elements.
  /// Often used for ratings, notifications, or special features.
  final Color accentColor;

  /// Color used to indicate errors, validation failures, or destructive actions.
  /// Should provide high contrast and be easily distinguishable.
  final Color errorColor;

  /// Color used to indicate success states, positive feedback, or completion.
  /// Provides reassurance and positive user feedback.
  final Color successColor;

  /// Color used to indicate warnings, cautions, or important notices.
  /// Should be attention-grabbing but not as alarming as error states.
  final Color warningColor;

  /// Main surface color for backgrounds, cards, and elevated surfaces.
  /// The foundation color that other elements are placed upon.
  final Color surfaceColor;

  /// Variant of the surface color used for subtle differentiation.
  /// Useful for creating visual hierarchy in layered interfaces.
  final Color surfaceVariantColor;

  /// Semi-transparent color used for glassmorphism effects.
  /// Should have an alpha channel for transparency effects.
  final Color glassSurfaceColor;

  /// Background color specifically for card components.
  /// May differ from surface color for better visual separation.
  final Color cardColor;

  /// Background color for dialog and modal components.
  /// Often needs to be distinct from regular surfaces for proper layering.
  final Color dialogColor;

  /// Text and icon color to use on primary colored backgrounds.
  /// Must provide sufficient contrast with [primaryColor].
  final Color onPrimaryColor;

  /// Text and icon color to use on secondary colored backgrounds.
  /// Must provide sufficient contrast with [secondaryColor].
  final Color onSecondaryColor;

  /// Text and icon color to use on surface colored backgrounds.
  /// Must provide sufficient contrast with [surfaceColor].
  final Color onSurfaceColor;

  /// Text and icon color to use on general background areas.
  /// Must provide sufficient contrast with background colors.
  final Color onBackgroundColor;

  /// Legacy blur sigma value for backward compatibility.
  /// @deprecated Use [blurSigmaX] and [blurSigmaY] for water-like effects.
  final double blurSigma;

  /// Horizontal blur sigma for glassmorphism effects.
  /// Higher values create more pronounced horizontal distortion,
  /// simulating water surface ripples.
  final double blurSigmaX;

  /// Vertical blur sigma for glassmorphism effects.
  /// Different from [blurSigmaX] to create realistic water-like distortion
  /// where horizontal and vertical blur intensities vary.
  final double blurSigmaY;

  /// Opacity level for glassmorphism surfaces.
  /// Controls how transparent the glass effect appears.
  /// Typical range: 0.3 - 0.8
  final double glassOpacity;

  /// Low elevation value for subtle shadows.
  /// Used for elements that need minimal visual separation.
  final double lowElevation;

  /// Medium elevation value for standard component shadows.
  /// Most commonly used elevation level.
  final double mediumElevation;

  /// High elevation value for prominent elements.
  /// Used for dialogs, menus, and important UI elements.
  final double highElevation;

  /// Maximum elevation value for the most prominent elements.
  /// Reserved for critical UI components like tooltips or modals.
  final double maxElevation;

  /// Small border radius for subtle rounded corners.
  /// Used for chips, small buttons, and minor elements.
  final double smallBorderRadius;

  /// Medium border radius for standard rounded corners.
  /// Most commonly used border radius in the design system.
  final double mediumBorderRadius;

  /// Large border radius for prominent rounded elements.
  /// Used for cards, dialogs, and major UI components.
  final double largeBorderRadius;

  /// Small spacing value for tight layouts.
  /// Used between closely related elements.
  final double smallSpacing;

  /// Medium spacing value for standard layouts.
  /// Most commonly used spacing in the design system.
  final double mediumSpacing;

  /// Large spacing value for generous layouts.
  /// Used for major section breaks and breathing room.
  final double largeSpacing;

  /// Creates a comprehensive theme extension with all design tokens.
  ///
  /// All parameters are required to ensure complete theme definitions.
  /// Use [AppThemes.lightExtension] or [AppThemes.darkExtension] for
  /// pre-configured theme instances.
  const AppThemeExtension({
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
    required this.errorColor,
    required this.successColor,
    required this.warningColor,
    required this.surfaceColor,
    required this.surfaceVariantColor,
    required this.glassSurfaceColor,
    required this.cardColor,
    required this.dialogColor,
    required this.onPrimaryColor,
    required this.onSecondaryColor,
    required this.onSurfaceColor,
    required this.onBackgroundColor,
    required this.blurSigma,
    required this.blurSigmaX,
    required this.blurSigmaY,
    required this.glassOpacity,
    required this.lowElevation,
    required this.mediumElevation,
    required this.highElevation,
    required this.maxElevation,
    required this.smallBorderRadius,
    required this.mediumBorderRadius,
    required this.largeBorderRadius,
    required this.smallSpacing,
    required this.mediumSpacing,
    required this.largeSpacing,
  });

  /// Creates a copy of this theme extension with optionally modified properties.
  ///
  /// This method enables creating variations of the theme for specific use cases
  /// or gradual theme transitions. Only non-null parameters will override
  /// the current values.
  ///
  /// Example:
  /// ```dart
  /// final customTheme = theme.copyWith(
  ///   primaryColor: Colors.blue,
  ///   glassOpacity: 0.8,
  /// );
  /// ```
  @override
  ThemeExtension<AppThemeExtension> copyWith({
    Color? primaryColor,
    Color? secondaryColor,
    Color? accentColor,
    Color? errorColor,
    Color? successColor,
    Color? warningColor,
    Color? surfaceColor,
    Color? surfaceVariantColor,
    Color? glassSurfaceColor,
    Color? cardColor,
    Color? dialogColor,
    Color? onPrimaryColor,
    Color? onSecondaryColor,
    Color? onSurfaceColor,
    Color? onBackgroundColor,
    double? blurSigma,
    double? blurSigmaX,
    double? blurSigmaY,
    double? glassOpacity,
    double? lowElevation,
    double? mediumElevation,
    double? highElevation,
    double? maxElevation,
    double? smallBorderRadius,
    double? mediumBorderRadius,
    double? largeBorderRadius,
    double? smallSpacing,
    double? mediumSpacing,
    double? largeSpacing,
  }) {
    return AppThemeExtension(
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      accentColor: accentColor ?? this.accentColor,
      errorColor: errorColor ?? this.errorColor,
      successColor: successColor ?? this.successColor,
      warningColor: warningColor ?? this.warningColor,
      surfaceColor: surfaceColor ?? this.surfaceColor,
      surfaceVariantColor: surfaceVariantColor ?? this.surfaceVariantColor,
      glassSurfaceColor: glassSurfaceColor ?? this.glassSurfaceColor,
      cardColor: cardColor ?? this.cardColor,
      dialogColor: dialogColor ?? this.dialogColor,
      onPrimaryColor: onPrimaryColor ?? this.onPrimaryColor,
      onSecondaryColor: onSecondaryColor ?? this.onSecondaryColor,
      onSurfaceColor: onSurfaceColor ?? this.onSurfaceColor,
      onBackgroundColor: onBackgroundColor ?? this.onBackgroundColor,
      blurSigma: blurSigma ?? this.blurSigma,
      blurSigmaX: blurSigmaX ?? this.blurSigmaX,
      blurSigmaY: blurSigmaY ?? this.blurSigmaY,
      glassOpacity: glassOpacity ?? this.glassOpacity,
      lowElevation: lowElevation ?? this.lowElevation,
      mediumElevation: mediumElevation ?? this.mediumElevation,
      highElevation: highElevation ?? this.highElevation,
      maxElevation: maxElevation ?? this.maxElevation,
      smallBorderRadius: smallBorderRadius ?? this.smallBorderRadius,
      mediumBorderRadius: mediumBorderRadius ?? this.mediumBorderRadius,
      largeBorderRadius: largeBorderRadius ?? this.largeBorderRadius,
      smallSpacing: smallSpacing ?? this.smallSpacing,
      mediumSpacing: mediumSpacing ?? this.mediumSpacing,
      largeSpacing: largeSpacing ?? this.largeSpacing,
    );
  }

  /// Linearly interpolates between this theme extension and another.
  ///
  /// This method enables smooth theme transitions during animations or
  /// gradual theme changes. The [t] parameter represents the interpolation
  /// factor, where 0.0 returns this theme and 1.0 returns the [other] theme.
  ///
  /// Used internally by Flutter's theme animation system for smooth
  /// transitions when switching between light and dark themes.
  ///
  /// @param other The theme extension to interpolate towards
  /// @param t The interpolation factor (0.0 to 1.0)
  /// @return A new theme extension representing the interpolated state
  @override
  ThemeExtension<AppThemeExtension> lerp(
    covariant ThemeExtension<AppThemeExtension>? other,
    double t,
  ) {
    if (other is! AppThemeExtension) {
      return this;
    }
    return AppThemeExtension(
      primaryColor: Color.lerp(primaryColor, other.primaryColor, t)!,
      secondaryColor: Color.lerp(secondaryColor, other.secondaryColor, t)!,
      accentColor: Color.lerp(accentColor, other.accentColor, t)!,
      errorColor: Color.lerp(errorColor, other.errorColor, t)!,
      successColor: Color.lerp(successColor, other.successColor, t)!,
      warningColor: Color.lerp(warningColor, other.warningColor, t)!,
      surfaceColor: Color.lerp(surfaceColor, other.surfaceColor, t)!,
      surfaceVariantColor: Color.lerp(
        surfaceVariantColor,
        other.surfaceVariantColor,
        t,
      )!,
      glassSurfaceColor: Color.lerp(
        glassSurfaceColor,
        other.glassSurfaceColor,
        t,
      )!,
      cardColor: Color.lerp(cardColor, other.cardColor, t)!,
      dialogColor: Color.lerp(dialogColor, other.dialogColor, t)!,
      onPrimaryColor: Color.lerp(onPrimaryColor, other.onPrimaryColor, t)!,
      onSecondaryColor: Color.lerp(
        onSecondaryColor,
        other.onSecondaryColor,
        t,
      )!,
      onSurfaceColor: Color.lerp(onSurfaceColor, other.onSurfaceColor, t)!,
      onBackgroundColor: Color.lerp(
        onBackgroundColor,
        other.onBackgroundColor,
        t,
      )!,
      blurSigma: lerpDouble(blurSigma, other.blurSigma, t)!,
      blurSigmaX: lerpDouble(blurSigmaX, other.blurSigmaX, t)!,
      blurSigmaY: lerpDouble(blurSigmaY, other.blurSigmaY, t)!,
      glassOpacity: lerpDouble(glassOpacity, other.glassOpacity, t)!,
      lowElevation: lerpDouble(lowElevation, other.lowElevation, t)!,
      mediumElevation: lerpDouble(mediumElevation, other.mediumElevation, t)!,
      highElevation: lerpDouble(highElevation, other.highElevation, t)!,
      maxElevation: lerpDouble(maxElevation, other.maxElevation, t)!,
      smallBorderRadius: lerpDouble(
        smallBorderRadius,
        other.smallBorderRadius,
        t,
      )!,
      mediumBorderRadius: lerpDouble(
        mediumBorderRadius,
        other.mediumBorderRadius,
        t,
      )!,
      largeBorderRadius: lerpDouble(
        largeBorderRadius,
        other.largeBorderRadius,
        t,
      )!,
      smallSpacing: lerpDouble(smallSpacing, other.smallSpacing, t)!,
      mediumSpacing: lerpDouble(mediumSpacing, other.mediumSpacing, t)!,
      largeSpacing: lerpDouble(largeSpacing, other.largeSpacing, t)!,
    );
  }
}
