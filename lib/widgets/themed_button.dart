import 'package:flutter/material.dart';
import '../themes/app_theme_extension.dart';

class ThemedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isPrimary;

  const ThemedButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isPrimary = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? theme.primaryColor : theme.secondaryColor,
        foregroundColor: isPrimary
            ? theme.onPrimaryColor
            : theme.onSecondaryColor,
        elevation: theme.mediumElevation,
        padding: EdgeInsets.symmetric(
          horizontal: theme.mediumSpacing,
          vertical: theme.smallSpacing,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(theme.smallBorderRadius),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }
}
