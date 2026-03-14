# Theme Extension Demo

A scalable Flutter theming architecture using ThemeExtension to centralize all custom theme properties.

## Features

- **Custom ThemeExtension**: Defines additional theme properties including colors, surfaces, blur intensity, elevations, border radius, and spacing.
- **Light and Dark Theme Support**: Separate theme configurations for light and dark modes with glass/blur-style surfaces.
- **Runtime Theme Switching**: Theme controller allows switching between light and dark modes at runtime.
- **Glassmorphism Effects**: Multiple glassmorphism implementations using both custom BackdropFilter and the glassmorphism package.
- **Modular Components**: UI components automatically adapt to theme changes by consuming ThemeExtension properties.
- **Comprehensive Widget Library**: 9 different themed components demonstrating various glassmorphism techniques.

## Architecture

### Theme Extension (`lib/themes/app_theme_extension.dart`)
Defines all custom theme properties:
- Colors (primary, secondary, accent, error, success, warning)
- Surfaces (surface, glass surface, card, dialog)
- Text colors (on primary, on secondary, on surface, on background)
- Blur and glass effects (blur sigma, glass opacity)
- Elevations (low, medium, high, max)
- Border radius (small, medium, large)
- Spacing (small, medium, large)

### Theme Data (`lib/themes/app_themes.dart`)
Provides light and dark theme configurations with the extension integrated.

### Theme Controller (`lib/controllers/theme_controller.dart`)
Manages theme mode state using Provider pattern, allowing runtime switching.

### Themed Components
- **GlassCard**: Card with backdrop blur effect using theme extension properties
- **GlassmorphismCard**: Card with glassmorphism package effects
- **ThemedButton**: Button styled with theme colors and spacing
- **GlassmorphismButton**: Button with glassmorphism effects
- **ThemedTextField**: Text field with theme-based styling
- **ThemedCard**: Card with theme elevation and colors
- **GlassmorphismDialog**: Dialog with glassmorphism effects
- **GlassmorphismContainer**: Flexible container with glassmorphism
- **GlassmorphismListTile**: List tile with glassmorphism styling

## Usage

### Accessing Theme Extension
```dart
final theme = Theme.of(context).extension<AppThemeExtension>()!;
```

### Using Themed Components
```dart
GlassCard(
  child: Text('Content'),
),

GlassmorphismCard(
  child: Text('Glassmorphism Content'),
),

ThemedButton(
  text: 'Click me',
  onPressed: () {},
),

GlassmorphismButton(
  text: 'Glass Button',
  icon: Icons.star,
  onPressed: () {},
),

ThemedTextField(
  labelText: 'Input',
),

GlassmorphismDialog(
  title: 'Dialog Title',
  content: 'Dialog content',
),

GlassmorphismContainer(
  child: Text('Container content'),
),

GlassmorphismListTile(
  title: 'List Item',
  subtitle: 'Description',
  leading: Icon(Icons.settings),
  onTap: () {},
),
```

### Theme Switching
```dart
final controller = ThemeController.of(context);
controller.toggleTheme();
```

## Running the App

1. Install dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

3. Use the theme toggle button in the app bar to switch between light and dark modes.

## Key Benefits

- **Centralized Theming**: All theme properties are defined in one place
- **Type Safety**: ThemeExtension provides compile-time safety
- **Runtime Flexibility**: Easy theme switching without app restart
- **Component Reusability**: Widgets automatically adapt to theme changes
- **Glass Effects**: Built-in support for modern glass/blur UI patterns
- **Scalable**: Easy to add new theme properties and components
