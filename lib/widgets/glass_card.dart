import 'dart:ui';
import 'package:flutter/material.dart';
import '../themes/app_theme_extension.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const GlassCard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return Container(
      width: width,
      height: height,
      margin: margin ?? EdgeInsets.all(theme.smallSpacing),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(theme.mediumBorderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: theme.blurSigma,
            sigmaY: theme.blurSigma,
          ),
          child: Container(
            padding: padding ?? EdgeInsets.all(theme.mediumSpacing),
            decoration: BoxDecoration(
              color: theme.glassSurfaceColor.withOpacity(theme.glassOpacity),
              borderRadius: BorderRadius.circular(theme.mediumBorderRadius),
              border: Border.all(
                color: theme.surfaceColor.withOpacity(0.2),
                width: 1.0,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
