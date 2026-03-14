import 'dart:ui';
import 'package:flutter/material.dart';
import '../themes/app_theme_extension.dart';

class GlassmorphismDialog extends StatelessWidget {
  final String title;
  final String content;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  const GlassmorphismDialog({
    super.key,
    required this.title,
    required this.content,
    this.confirmText = 'OK',
    this.cancelText = 'Cancel',
    this.onConfirm,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(theme.mediumBorderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: theme.blurSigmaX,
            sigmaY: theme.blurSigmaY,
          ),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(theme.mediumBorderRadius),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  theme.glassSurfaceColor.withOpacity(theme.glassOpacity),
                  theme.glassSurfaceColor.withOpacity(theme.glassOpacity * 0.8),
                ],
              ),
              border: Border.all(
                color: theme.surfaceColor.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(theme.mediumSpacing),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: theme.onSurfaceColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: theme.smallSpacing),
                  Text(
                    content,
                    style: TextStyle(
                      fontSize: 16,
                      color: theme.onSurfaceColor.withOpacity(0.8),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: theme.mediumSpacing),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      if (cancelText != null)
                        TextButton(
                          onPressed:
                              onCancel ?? () => Navigator.of(context).pop(),
                          child: Text(
                            cancelText!,
                            style: TextStyle(color: theme.onSurfaceColor),
                          ),
                        ),
                      if (confirmText != null)
                        ElevatedButton(
                          onPressed:
                              onConfirm ?? () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.primaryColor,
                            foregroundColor: theme.onPrimaryColor,
                          ),
                          child: Text(confirmText!),
                        ),
                    ],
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
