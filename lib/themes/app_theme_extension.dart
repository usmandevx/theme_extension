import 'dart:ui';

import 'package:flutter/material.dart';

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  // Colors
  final Color primaryColor;
  final Color secondaryColor;
  final Color accentColor;
  final Color errorColor;
  final Color successColor;
  final Color warningColor;

  // Surfaces
  final Color surfaceColor;
  final Color surfaceVariantColor;
  final Color glassSurfaceColor;
  final Color cardColor;
  final Color dialogColor;

  // Text colors
  final Color onPrimaryColor;
  final Color onSecondaryColor;
  final Color onSurfaceColor;
  final Color onBackgroundColor;

  // Blur and glass effect (water-like)
  final double blurSigma;
  final double blurSigmaX;
  final double blurSigmaY;
  final double glassOpacity;

  // Elevations
  final double lowElevation;
  final double mediumElevation;
  final double highElevation;
  final double maxElevation;

  // Border radius
  final double smallBorderRadius;
  final double mediumBorderRadius;
  final double largeBorderRadius;

  // Spacing
  final double smallSpacing;
  final double mediumSpacing;
  final double largeSpacing;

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
