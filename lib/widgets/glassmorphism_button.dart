import 'dart:ui';
import 'package:flutter/material.dart';
import '../themes/app_theme_extension.dart';

class GlassmorphismButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final IconData? icon;

  const GlassmorphismButton({
    super.key,
    required this.text,
    this.onPressed,
    this.width,
    this.height,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return GestureDetector(
      onTap: onPressed,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(theme.smallBorderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: theme.blurSigmaX * 0.8,
            sigmaY: theme.blurSigmaY * 0.8,
          ),
          child: Container(
            width: width ?? 120,
            height: height ?? 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(theme.smallBorderRadius),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  theme.glassSurfaceColor.withOpacity(theme.glassOpacity),
                  theme.glassSurfaceColor.withOpacity(theme.glassOpacity * 0.7),
                ],
              ),
              border: Border.all(
                color: theme.primaryColor.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: theme.mediumSpacing,
                vertical: theme.smallSpacing,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, color: theme.onSurfaceColor, size: 20),
                    SizedBox(width: theme.smallSpacing),
                  ],
                  Text(
                    text,
                    style: TextStyle(
                      color: theme.onSurfaceColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
