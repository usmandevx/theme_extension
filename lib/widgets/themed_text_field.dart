import 'package:flutter/material.dart';
import '../themes/app_theme_extension.dart';

class ThemedTextField extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const ThemedTextField({
    super.key,
    this.labelText,
    this.hintText,
    this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        filled: true,
        fillColor: theme.surfaceVariantColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(theme.smallBorderRadius),
          borderSide: BorderSide(color: theme.surfaceColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(theme.smallBorderRadius),
          borderSide: BorderSide(color: theme.surfaceColor.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(theme.smallBorderRadius),
          borderSide: BorderSide(color: theme.primaryColor, width: 2.0),
        ),
        labelStyle: TextStyle(color: theme.onSurfaceColor),
        hintStyle: TextStyle(color: theme.onSurfaceColor.withOpacity(0.6)),
      ),
      style: TextStyle(color: theme.onSurfaceColor),
    );
  }
}
