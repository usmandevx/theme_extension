# Flutter Theme Extension with Advanced Glassmorphism

A comprehensive, production-ready Flutter theming system featuring advanced glassmorphism effects with realistic water-like blur distortion. This project demonstrates scalable theming architecture using Flutter's ThemeExtension for enterprise-grade applications.

## 🌟 Key Features

### 🎨 Advanced Theming System
- **Custom ThemeExtension**: Centralized design token management for colors, spacing, blur effects, elevations, and typography
- **Runtime Theme Switching**: Smooth animated transitions between light, dark, and system themes
- **Type-Safe Theming**: Compile-time safety with full IDE support and autocompletion

### 💎 Realistic Glassmorphism Effects
- **Water-Like Blur Distortion**: Asymmetric blur values (σX ≠ σY) create realistic water surface ripples
- **Native Performance**: Uses Flutter's BackdropFilter instead of heavy third-party packages
- **Gradient Backgrounds**: Decorative elements enhance blur visibility and depth

### 🏗️ Architecture Excellence
- **Provider State Management**: Reactive theme switching across the entire widget tree
- **Modular Components**: 9+ themed widgets that automatically adapt to theme changes
- **Material Design 3**: Full compatibility with modern Material Design principles

## 📁 Project Structure

```
lib/
├── controllers/
│   └── theme_controller.dart     # Theme state management
├── themes/
│   ├── app_theme_extension.dart  # Custom theme properties
│   └── app_themes.dart          # Light/dark theme definitions
├── widgets/
│   ├── glass_card.dart          # Basic glass card
│   ├── glassmorphism_*.dart     # Advanced glassmorphism widgets
│   └── themed_*.dart           # Standard themed components
└── main.dart                    # App entry with demo page
```

## 🚀 Quick Start

### 1. Setup Theme Extension
```dart
// In your MaterialApp
MaterialApp(
  theme: AppThemes.lightTheme,
  darkTheme: AppThemes.darkTheme,
  themeMode: themeController.themeMode,
  // ...
);
```

### 2. Access Theme Properties
```dart
final theme = Theme.of(context).extension<AppThemeExtension>()!;

// Use theme properties
Container(
  margin: EdgeInsets.all(theme.mediumSpacing),
  decoration: BoxDecoration(
    color: theme.primaryColor,
    borderRadius: BorderRadius.circular(theme.mediumBorderRadius),
    boxShadow: [
      BoxShadow(
        color: theme.surfaceColor.withOpacity(0.1),
        blurRadius: theme.mediumElevation,
      ),
    ],
  ),
);
```

### 3. Water-Like Glassmorphism
```dart
// Realistic water surface distortion
ClipRRect(
  borderRadius: BorderRadius.circular(theme.mediumBorderRadius),
  child: BackdropFilter(
    filter: ImageFilter.blur(
      sigmaX: theme.blurSigmaX,  // Horizontal distortion
      sigmaY: theme.blurSigmaY,  // Vertical distortion
    ),
    child: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.glassSurfaceColor.withOpacity(theme.glassOpacity),
            theme.glassSurfaceColor.withOpacity(theme.glassOpacity * 0.7),
          ],
        ),
      ),
    ),
  ),
);
```

## 🎯 Component Library

### Glassmorphism Widgets
- **`GlassmorphismCard`**: Interactive card with water-like blur effects
- **`GlassmorphismButton`**: Button with frosted glass appearance
- **`GlassmorphismDialog`**: Modal dialog with glassmorphism styling
- **`GlassmorphismContainerWidget`**: Flexible container for custom layouts
- **`GlassmorphismListTile`**: List item with glass effects

### Standard Themed Widgets
- **`ThemedButton`**: Consistent button styling with theme colors
- **`ThemedCard`**: Card component with theme-based elevation and colors
- **`ThemedTextField`**: Text input field with theme integration
- **`GlassCard`**: Basic glass card using theme extension properties

## 🔧 Advanced Usage

### Custom Theme Creation
```dart
final customTheme = AppThemeExtension(
  primaryColor: Colors.indigo,
  blurSigmaX: 25.0,  // Enhanced blur
  blurSigmaY: 15.0,  // Water distortion
  glassOpacity: 0.8, // More transparent
  // ... other properties
);
```

### Theme Controller Integration
```dart
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = ThemeController.of(context);

    return Column(
      children: [
        Text('Current theme: ${controller.themeMode}'),
        ElevatedButton(
          onPressed: controller.toggleTheme,
          child: Text('Toggle Theme'),
        ),
      ],
    );
  }
}
```

### Dynamic Theme Switching
```dart
// In a settings page
ListTile(
  title: Text('Dark Mode'),
  trailing: Switch(
    value: controller.themeMode == ThemeMode.dark,
    onChanged: (value) {
      controller.setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
    },
  ),
);
```

## 🎨 Design System

### Color Palette
- **Primary**: Brand color for main actions and CTAs
- **Secondary**: Complementary color for accents
- **Accent**: Highlight color for special elements
- **Semantic**: Error, success, warning colors for feedback

### Glassmorphism Effects
- **Blur Intensity**: Asymmetric values for realistic water distortion
- **Opacity Levels**: Configurable transparency (0.3-0.8 range)
- **Surface Colors**: Semi-transparent overlays with gradient effects

### Spacing Scale
- **Small**: 8.0px (tight spacing)
- **Medium**: 16.0px (standard spacing)
- **Large**: 24.0px (generous spacing)

## 🏃‍♂️ Running the Demo

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the Application**
   ```bash
   flutter run
   ```

3. **Explore Features**
   - Use the theme toggle in the app bar
   - Scroll through all component demonstrations
   - Observe water-like blur effects on gradient backgrounds

## 🏆 Benefits & Use Cases

### Why Use This Architecture?
- **🔄 Consistency**: Single source of truth for all design tokens
- **⚡ Performance**: Native blur effects with optimal rendering
- **🛠️ Maintainability**: Easy theme updates without code changes
- **🎯 Scalability**: Add new properties without breaking existing code
- **💎 Premium UX**: Modern glassmorphism effects for high-end apps

### Perfect For:
- **Enterprise Apps**: Large teams requiring strict design consistency
- **Premium Applications**: Apps needing modern, polished aesthetics
- **Themed Experiences**: Apps with multiple visual themes
- **Design Systems**: Teams building comprehensive component libraries

## 📚 API Reference

### AppThemeExtension Properties
| Property | Type | Description |
|----------|------|-------------|
| `primaryColor` | Color | Main brand color |
| `blurSigmaX` | double | Horizontal blur intensity |
| `blurSigmaY` | double | Vertical blur intensity |
| `glassOpacity` | double | Glass surface transparency |
| `mediumSpacing` | double | Standard spacing value |
| `mediumBorderRadius` | double | Standard corner radius |

### ThemeController Methods
| Method | Description |
|--------|-------------|
| `toggleTheme()` | Switch between light/dark themes |
| `setThemeMode(mode)` | Set specific theme mode |
| `ThemeController.of(context)` | Access controller from context |

## 🤝 Contributing

This project demonstrates advanced Flutter theming patterns. For production use:

1. Extend `AppThemeExtension` with your brand colors
2. Customize blur values for your visual style
3. Add new themed components following the established patterns
4. Test theme switching across all components

## 📄 License

This project is open source and available under the MIT License.

---

**Built with ❤️ using Flutter's ThemeExtension for modern, scalable theming.**
