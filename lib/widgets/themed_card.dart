import 'package:flutter/material.dart';
import '../themes/app_theme_extension.dart';

class ThemedCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? elevation;

  const ThemedCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return Card(
      margin: margin ?? EdgeInsets.all(theme.smallSpacing),
      elevation: elevation ?? theme.mediumElevation,
      color: theme.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(theme.mediumBorderRadius),
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.all(theme.mediumSpacing),
        child: child,
      ),
    );
  }
}
