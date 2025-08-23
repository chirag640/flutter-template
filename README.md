# Flutter Setup Template

A comprehensive Flutter project template with platform-adaptive design, theming, state management, and best practices built-in.

## 🚀 Features

### ✨ Core Features
- **Platform Adaptive Design** - Automatically adapts to iOS and Android design guidelines
- **Responsive Layout** - Works perfectly on mobile, tablet, and desktop
- **Theme Management** - Light, dark, and system theme support with persistence
- **State Management** - Provider pattern implementation
- **Internationalization** - Multi-language support ready
- **API Service Layer** - Pre-configured HTTP client with error handling
- **Logging Service** - Comprehensive logging for debugging
- **Navigation** - Route management with platform-adaptive transitions

### 🎨 UI Components
- Adaptive widgets (buttons, text fields, dialogs, etc.)
- Responsive containers and grids
- Platform-specific styling
- Theme-aware color system
- Consistent spacing and typography

### 🏗️ Architecture
- Feature-based folder structure
- Clean separation of concerns
- Provider state management
- Service layer abstraction
- Platform utilities

## 📁 Project Structure

```
lib/
├── core/                           # Core application components
│   ├── providers/                  # State management providers
│   │   └── theme_provider.dart     # Theme management
│   ├── services/                   # Application services
│   │   ├── api_service.dart        # HTTP client service
│   │   └── logger_service.dart     # Logging service
│   ├── theme/                      # Theming system
│   │   ├── app_colors.dart         # Color definitions
│   │   ├── app_fonts.dart          # Typography system
│   │   ├── app_theme.dart          # Theme configuration
│   │   └── theme_helper.dart       # Theme utilities
│   ├── utils/                      # Utility classes
│   │   └── platform_utils.dart     # Platform detection & utilities
│   └── widgets/                    # Reusable widgets
│       ├── adaptive_widgets.dart   # Platform adaptive widgets
│       └── responsive_widgets.dart # Responsive layout widgets
├── features/                       # Feature modules
│   ├── auth/                       # Authentication feature
│   │   └── presentation/
│   │       └── pages/
│   │           ├── login_screen.dart
│   │           ├── signup_screen.dart
│   │           └── forgot_password_screen.dart
│   └── home/                       # Home feature
│       └── presentation/
│           └── pages/
│               ├── main_screen.dart
│               └── settings_screen.dart
├── l10n/                          # Localization files
│   ├── app_localizations.dart
│   └── app_localizations_en.dart
├── routes/                        # Navigation
│   └── app_routes.dart
└── main.dart                      # Application entry point
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.8.1)
- Dart SDK (>=3.8.1)
- Your preferred IDE (VS Code, Android Studio, IntelliJ)

### Installation

1. **Install dependencies**
   ```cmd
   flutter pub get
   ```

2. **Run the app**
   ```cmd
   flutter run
   ```

### Configuration

1. **Update app name and package**
   - Update `name` in `pubspec.yaml`
   - Update package names in Android and iOS configurations
   - Update app display name in platform-specific files

2. **Configure API endpoints**
   - Update `baseUrl` in `lib/core/services/api_service.dart`
   - Add your API authentication logic

3. **Customize theming**
   - Modify colors in `lib/core/theme/app_colors.dart`
   - Update fonts in `lib/core/theme/app_fonts.dart`
   - Adjust theme settings in `lib/core/theme/app_theme.dart`

4. **Add your features**
   - Create new feature modules in `lib/features/`
   - Follow the existing structure for consistency

## 📱 Platform Support

This template supports:
- **iOS** (iPhone/iPad)
- **Android** (Phone/Tablet)
- **Responsive design** for different screen sizes

## 🎨 Theming

### Theme Modes
- **Light Theme** - Clean, bright interface
- **Dark Theme** - Easy on the eyes for low-light usage
- **System Theme** - Follows device system preference

### Customization
```dart
// Colors
AppColors.primary        // Primary brand color
AppColors.secondary      // Secondary accent color
AppColors.background     // Background colors
AppColors.surface        // Card/surface colors

// Responsive spacing
ResponsiveSpacing.small   // Small spacing
ResponsiveSpacing.medium  // Medium spacing
ResponsiveSpacing.large   // Large spacing
```

## 🔧 Services

### API Service
```dart
// GET request
final response = await ApiService().get<UserModel>(
  '/users/me',
  fromJson: (json) => UserModel.fromJson(json),
);

// POST request
final response = await ApiService().post<UserModel>(
  '/users',
  data: {'name': 'John Doe'},
  fromJson: (json) => UserModel.fromJson(json),
);
```

### Logging
```dart
import 'package:setup_template/core/services/logger_service.dart';

log.d('Debug message');      // Debug
log.i('Info message');       // Info
log.w('Warning message');    // Warning
log.e('Error message');      // Error
```

### Theme Management
```dart
// Get theme provider
final themeProvider = Provider.of<ThemeProvider>(context);

// Change theme
themeProvider.setThemeMode(ThemeMode.dark);
themeProvider.toggleTheme();
themeProvider.cycleThemeMode();
```

## 🌍 Internationalization

This template ships with strings hard-coded in English by default. If you want to add localization later, re-introduce `flutter_localizations` / `intl` and add `lib/l10n` ARB files.

## 📝 Adding New Features

1. **Create feature folder**
   ```
   lib/features/your_feature/
   ├── data/
   ├── domain/
   └── presentation/
       ├── pages/
       ├── widgets/
       └── providers/
   ```

2. **Add routes**
   ```dart
   // In app_routes.dart
   static const String yourFeature = '/your-feature';
   
   case yourFeature:
     return _createRoute(const YourFeatureScreen());
   ```

3. **Create provider (if needed)**
   ```dart
   class YourFeatureProvider extends ChangeNotifier {
     // Your state management logic
   }
   ```

## 🧪 Testing

Run tests:
```cmd
flutter test
```

## 📦 Dependencies

-### Core Dependencies
- `flutter` - Flutter framework
- `provider` - State management
- `sizer` - Responsive design
- `shared_preferences` - Local storage
- `dio` - HTTP client
- `logger` - Logging
 - `flutter_localizations` - (optional) Internationalization
 - `intl` - (optional) Internationalization support

### Development Dependencies
- `flutter_test` - Testing framework
- `flutter_lints` - Linting rules

## 🔒 Best Practices

### Code Organization
- Use feature-based folder structure
- Separate business logic from UI
- Keep widgets small and focused
- Use const constructors where possible

### State Management
- Use Provider for app-wide state
- Keep providers focused on single responsibility
- Use Consumer widgets for targeted rebuilds

### Git hooks (optional)

This template includes a pre-commit script to run `flutter format` and `flutter analyze` before commits. To enable it locally:

On Unix/macOS:

1. chmod +x .githooks/pre-commit
2. git config core.hooksPath .githooks

On Windows (cmd):

1. git config core.hooksPath .githooks

The hook will call `scripts/pre-commit` (Unix) or `scripts/pre-commit.bat` (Windows).

### Theming
- Use theme-aware colors and text styles
- Test both light and dark themes
- Ensure good contrast ratios

### Responsive Design
- Use responsive widgets for different screen sizes
- Test on various device sizes
- Consider tablet and desktop layouts

### Platform Adaptation
- Use platform-appropriate navigation patterns
- Follow platform design guidelines
- Test on both iOS and Android

## 🚀 Next Steps

1. **Install dependencies**:
   ```cmd
   flutter pub get
   ```

2. **Run the app**:
   ```cmd
   flutter run
   ```

3. **Customize for your project**:
   - Update app name and branding
   - Configure API endpoints
   - Add your features
   - Customize themes and colors

## 📄 License

This project is licensed under the MIT License.

---

**Happy Coding! 🚀**

Built with ❤️ using Flutter
