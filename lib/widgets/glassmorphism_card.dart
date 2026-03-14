import 'dart:ui';
import 'package:flutter/material.dart';
import '../themes/app_theme_extension.dart';

/// A card widget with advanced glassmorphism effects and water-like blur distortion.
///
/// This widget creates a frosted glass appearance with realistic water surface
/// distortion effects. It uses asymmetric blur values (different horizontal
/// and vertical sigma) to simulate the rippling effect of water surfaces.
///
/// Features:
/// - Water-like blur distortion with asymmetric sigma values
/// - Semi-transparent glass surface with gradient overlays
/// - Rounded corners with theme-consistent border radius
/// - Interactive tap gestures with visual feedback
/// - Automatic theme integration for consistent styling
///
/// The blur effect is achieved using Flutter's native BackdropFilter with
/// ImageFilter.blur, providing better performance than third-party packages.
///
/// Usage:
/// ```dart
/// GlassmorphismCard(
///   child: Text('Hello World'),
///   width: 200,
///   height: 100,
///   onTap: () => print('Card tapped'),
/// );
/// ```
class GlassmorphismCard extends StatelessWidget {
  /// The widget to display inside the glassmorphism card.
  final Widget child;

  /// Optional width of the card. If null, uses intrinsic width.
  final double? width;

  /// Optional height of the card. If null, uses intrinsic height.
  final double? height;

  /// Padding around the child content.
  final EdgeInsetsGeometry? padding;

  /// Margin around the entire card.
  final EdgeInsetsGeometry? margin;

  /// Callback function when the card is tapped.
  /// If null, the card is not interactive.
  final VoidCallback? onTap;

  /// Creates a glassmorphism card with water-like blur effects.
  ///
  /// The card automatically applies theme-consistent styling including
  /// spacing, border radius, and glassmorphism effects.
  const GlassmorphismCard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        margin: margin ?? EdgeInsets.all(theme.smallSpacing),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(theme.mediumBorderRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: theme.blurSigmaX,
              sigmaY: theme.blurSigmaY,
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(theme.mediumBorderRadius),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    theme.glassSurfaceColor.withOpacity(theme.glassOpacity),
                    theme.glassSurfaceColor.withOpacity(
                      theme.glassOpacity * 0.7,
                    ),
                  ],
                ),
                border: Border.all(
                  color: theme.surfaceColor.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Padding(
                padding: padding ?? EdgeInsets.all(theme.mediumSpacing),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
