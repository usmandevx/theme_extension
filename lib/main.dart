import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:theme_extension/themes/app_theme_extension.dart';
import 'controllers/theme_controller.dart';
import 'themes/app_themes.dart';
import 'widgets/glass_card.dart';
import 'widgets/themed_button.dart';
import 'widgets/themed_text_field.dart';
import 'widgets/themed_card.dart';
import 'widgets/glassmorphism_dialog.dart';
import 'widgets/glassmorphism_button.dart';
import 'widgets/glassmorphism_container.dart';
import 'widgets/glassmorphism_list_tile.dart';
import 'widgets/glassmorphism_card.dart';

/// Entry point for the Theme Extension Demo application.
///
/// This application demonstrates advanced Flutter theming techniques including:
/// - Custom ThemeExtension for centralized design tokens
/// - Runtime theme switching with smooth animations
/// - Glassmorphism effects with water-like blur distortion
/// - Provider-based state management for theme control
/// - Comprehensive widget library with consistent theming
///
/// The app showcases both light and dark themes with enhanced glassmorphism
/// effects that create realistic water surface distortions.
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeController(),
      child: const MyApp(),
    ),
  );
}

/// Root widget of the application that manages theme state.
///
/// This widget uses Provider to manage theme state globally and provides
/// smooth theme transitions between light and dark modes. It combines
/// Material Design themes with custom theme extensions for comprehensive
/// design system support.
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

/// Main demo page showcasing all themed components and glassmorphism effects.
///
/// This page demonstrates:
/// - Runtime theme switching with animated transitions
/// - Various glassmorphism widgets with water-like blur effects
/// - Consistent spacing, colors, and typography from theme extension
/// - Interactive components that respond to theme changes
/// - Gradient backgrounds with decorative elements for blur demonstration
///
/// The page includes a comprehensive showcase of all available themed widgets
/// arranged in a scrollable layout with proper visual hierarchy.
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

  void _showGlassmorphismDialog() {
    showDialog(
      context: context,
      builder: (context) => GlassmorphismDialog(
        title: 'Glassmorphism Dialog',
        content:
            'This is a dialog with glassmorphism effect using the glassmorphism package.',
        confirmText: 'OK',
        cancelText: 'Cancel',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeController = ThemeController.of(context);
    final theme = Theme.of(context).extension<AppThemeExtension>()!;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: themeController.themeMode == ThemeMode.dark
                ? [
                    const Color(0xFF1a1a2e),
                    const Color(0xFF16213e),
                    const Color(0xFF0f3460),
                  ]
                : [
                    const Color(0xFF667eea),
                    const Color(0xFF764ba2),
                    const Color(0xFFf093fb),
                  ],
          ),
        ),
        child: Stack(
          children: [
            // Background decorative elements
            Positioned.fill(
              child: Stack(
                children: [
                  // Floating circles
                  Positioned(
                    top: 100,
                    left: 50,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.primaryColor.withOpacity(0.1),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 200,
                    right: 80,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.secondaryColor.withOpacity(0.15),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 300,
                    left: 120,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.accentColor.withOpacity(0.1),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 150,
                    right: 40,
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.successColor.withOpacity(0.12),
                      ),
                    ),
                  ),
                  // Floating geometric shapes
                  Positioned(
                    top: 350,
                    left: 200,
                    child: Transform.rotate(
                      angle: 0.5,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: theme.warningColor.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 500,
                    right: 150,
                    child: Transform.rotate(
                      angle: -0.3,
                      child: Container(
                        width: 50,
                        height: 30,
                        decoration: BoxDecoration(
                          color: theme.errorColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  // Animated particles
                  Positioned(
                    top: 150,
                    left: 300,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.primaryColor.withOpacity(0.3),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 400,
                    right: 250,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.secondaryColor.withOpacity(0.25),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 200,
                    left: 250,
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.accentColor.withOpacity(0.4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Custom App Bar
                  GlassmorphismContainerWidget(
                    height: 60,
                    margin: EdgeInsets.only(bottom: theme.smallSpacing),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: theme.mediumSpacing,
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Theme Extension Demo',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: theme.onSurfaceColor,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: Icon(
                              themeController.themeMode == ThemeMode.dark
                                  ? Icons.light_mode
                                  : Icons.dark_mode,
                              color: theme.onSurfaceColor,
                            ),
                            onPressed: themeController.toggleTheme,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Main Content
                  Expanded(
                    child: SingleChildScrollView(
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
                                    color: theme.onSurfaceColor.withOpacity(
                                      0.8,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: theme.mediumSpacing),

                          // Glassmorphism Card Demo
                          GlassmorphismCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Glassmorphism Card',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: theme.onSurfaceColor,
                                  ),
                                ),
                                SizedBox(height: theme.smallSpacing),
                                Text(
                                  'This card uses the glassmorphism package for enhanced glass effects.',
                                  style: TextStyle(
                                    color: theme.onSurfaceColor.withOpacity(
                                      0.8,
                                    ),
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

                          // Glassmorphism Buttons Demo
                          Row(
                            children: [
                              Expanded(
                                child: GlassmorphismButton(
                                  text: 'Glass Button',
                                  icon: Icons.star,
                                  onPressed: () {},
                                ),
                              ),
                              SizedBox(width: theme.smallSpacing),
                              Expanded(
                                child: GlassmorphismButton(
                                  text: 'Dialog',
                                  icon: Icons.message,
                                  onPressed: _showGlassmorphismDialog,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: theme.mediumSpacing),

                          // Glassmorphism Container Demo
                          GlassmorphismContainerWidget(
                            width: double.infinity,
                            child: Column(
                              children: [
                                Icon(
                                  Icons.widgets,
                                  color: theme.onSurfaceColor,
                                  size: 48,
                                ),
                                SizedBox(height: theme.smallSpacing),
                                Text(
                                  'Glassmorphism Container',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: theme.onSurfaceColor,
                                  ),
                                ),
                                Text(
                                  'A flexible container with glassmorphism effects',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: theme.onSurfaceColor.withOpacity(
                                      0.7,
                                    ),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: theme.mediumSpacing),

                          // Glassmorphism List Tiles Demo
                          Column(
                            children: [
                              GlassmorphismListTile(
                                title: 'Settings',
                                subtitle: 'App configuration',
                                leading: Icon(
                                  Icons.settings,
                                  color: theme.onSurfaceColor,
                                ),
                                trailing: Icon(
                                  Icons.arrow_forward_ios,
                                  color: theme.onSurfaceColor.withOpacity(0.6),
                                  size: 16,
                                ),
                                onTap: () {},
                              ),
                              SizedBox(height: theme.smallSpacing),
                              GlassmorphismListTile(
                                title: 'Profile',
                                subtitle: 'User information',
                                leading: Icon(
                                  Icons.person,
                                  color: theme.onSurfaceColor,
                                ),
                                trailing: Icon(
                                  Icons.arrow_forward_ios,
                                  color: theme.onSurfaceColor.withOpacity(0.6),
                                  size: 16,
                                ),
                                onTap: () {},
                              ),
                              SizedBox(height: theme.smallSpacing),
                              GlassmorphismListTile(
                                title: 'Notifications',
                                subtitle: 'Alert preferences',
                                leading: Icon(
                                  Icons.notifications,
                                  color: theme.onSurfaceColor,
                                ),
                                trailing: Switch(
                                  value: true,
                                  onChanged: (value) {},
                                  activeColor: theme.primaryColor,
                                ),
                                onTap: () {},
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
                                    _ColorChip(
                                      'Secondary',
                                      theme.secondaryColor,
                                    ),
                                    _ColorChip('Accent', theme.accentColor),
                                    _ColorChip('Error', theme.errorColor),
                                    _ColorChip('Success', theme.successColor),
                                    _ColorChip('Warning', theme.warningColor),
                                    _ColorChip('Surface', theme.surfaceColor),
                                    _ColorChip(
                                      'Glass',
                                      theme.glassSurfaceColor,
                                    ),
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
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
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
  const _ColorChip(this.label, this.color);

  final String label;
  final Color color;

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
