import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:theme_extension/themes/app_theme_extension.dart';
import 'controllers/theme_controller.dart';
import 'themes/app_themes.dart';
import 'widgets/glass_card.dart';
import 'widgets/themed_button.dart';
import 'widgets/themed_text_field.dart';
import 'widgets/themed_card.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeController>(
      builder: (context, themeController, child) {
        return MaterialApp(
          title: 'Theme Extension Demo',
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeController.themeMode,
          home: const ThemeDemoPage(),
        );
      },
    );
  }
}

class ThemeDemoPage extends StatefulWidget {
  const ThemeDemoPage({super.key});

  @override
  State<ThemeDemoPage> createState() => _ThemeDemoPageState();
}

class _ThemeDemoPageState extends State<ThemeDemoPage> {
  final TextEditingController _textController = TextEditingController();
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeController = ThemeController.of(context);
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return Scaffold(
      backgroundColor: theme.surfaceColor,
      appBar: AppBar(
        title: const Text('Theme Extension Demo'),
        backgroundColor: theme.primaryColor,
        foregroundColor: theme.onPrimaryColor,
        elevation: theme.highElevation,
        actions: [
          IconButton(
            icon: Icon(
              themeController.themeMode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: themeController.toggleTheme,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(theme.largeSpacing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Glass Card Demo
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Glass Card Component',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: theme.onSurfaceColor,
                    ),
                  ),
                  SizedBox(height: theme.smallSpacing),
                  Text(
                    'This card uses the glass surface color and blur effect from the theme extension.',
                    style: TextStyle(
                      color: theme.onSurfaceColor.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: theme.mediumSpacing),

            // Themed Card Demo
            ThemedCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Themed Card',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: theme.onSurfaceColor,
                    ),
                  ),
                  SizedBox(height: theme.smallSpacing),
                  Text(
                    'Counter: $_counter',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: theme.primaryColor,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: theme.mediumSpacing),

            // Themed Text Field Demo
            ThemedTextField(
              labelText: 'Sample Input',
              hintText: 'Enter some text here',
              controller: _textController,
            ),

            SizedBox(height: theme.mediumSpacing),

            // Buttons Demo
            Row(
              children: [
                Expanded(
                  child: ThemedButton(
                    text: 'Increment',
                    onPressed: _incrementCounter,
                    isPrimary: true,
                  ),
                ),
                SizedBox(width: theme.smallSpacing),
                Expanded(
                  child: ThemedButton(
                    text: 'Secondary',
                    onPressed: () {},
                    isPrimary: false,
                  ),
                ),
              ],
            ),

            SizedBox(height: theme.mediumSpacing),

            // Color Palette Demo
            ThemedCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Theme Colors',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: theme.onSurfaceColor,
                    ),
                  ),
                  SizedBox(height: theme.mediumSpacing),
                  Wrap(
                    spacing: theme.smallSpacing,
                    runSpacing: theme.smallSpacing,
                    children: [
                      _ColorChip('Primary', theme.primaryColor),
                      _ColorChip('Secondary', theme.secondaryColor),
                      _ColorChip('Accent', theme.accentColor),
                      _ColorChip('Error', theme.errorColor),
                      _ColorChip('Success', theme.successColor),
                      _ColorChip('Warning', theme.warningColor),
                      _ColorChip('Surface', theme.surfaceColor),
                      _ColorChip('Glass', theme.glassSurfaceColor),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: theme.mediumSpacing),

            // Spacing Demo
            ThemedCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Spacing Demonstration',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: theme.onSurfaceColor,
                    ),
                  ),
                  SizedBox(height: theme.smallSpacing),
                  Container(
                    height: theme.smallSpacing,
                    color: theme.primaryColor,
                    child: Center(
                      child: Text(
                        'Small Spacing',
                        style: TextStyle(
                          color: theme.onPrimaryColor,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: theme.smallSpacing),
                  Container(
                    height: theme.mediumSpacing,
                    color: theme.secondaryColor,
                    child: Center(
                      child: Text(
                        'Medium Spacing',
                        style: TextStyle(
                          color: theme.onSecondaryColor,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: theme.smallSpacing),
                  Container(
                    height: theme.largeSpacing,
                    color: theme.accentColor,
                    child: Center(
                      child: Text(
                        'Large Spacing',
                        style: TextStyle(color: Colors.black, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorChip extends StatelessWidget {
  final String label;
  final Color color;

  const _ColorChip(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: theme.smallSpacing,
        vertical: theme.smallSpacing / 2,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(theme.smallBorderRadius),
        border: Border.all(color: theme.onSurfaceColor.withOpacity(0.2)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color.computeLuminance() > 0.5 ? Colors.black : Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
