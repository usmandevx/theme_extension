import 'dart:ui';
import 'package:flutter/material.dart';
import '../themes/app_theme_extension.dart';

class GlassmorphismCard extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;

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
