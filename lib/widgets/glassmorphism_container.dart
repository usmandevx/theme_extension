import 'dart:ui';
import 'package:flutter/material.dart';
import '../themes/app_theme_extension.dart';

class GlassmorphismContainerWidget extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? borderRadius;
  final double? blur;
  final double? opacity;

  const GlassmorphismContainerWidget({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius,
    this.blur,
    this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return Container(
      width: width,
      height: height,
      margin: margin ?? EdgeInsets.all(theme.smallSpacing),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          borderRadius ?? theme.mediumBorderRadius,
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blur ?? theme.blurSigmaX,
            sigmaY: blur ?? theme.blurSigmaY,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                borderRadius ?? theme.mediumBorderRadius,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  theme.glassSurfaceColor.withOpacity(
                    opacity ?? theme.glassOpacity,
                  ),
                  theme.glassSurfaceColor.withOpacity(
                    (opacity ?? theme.glassOpacity) * 0.6,
                  ),
                ],
              ),
              border: Border.all(
                color: theme.surfaceColor.withOpacity(0.4),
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
    );
  }
}
