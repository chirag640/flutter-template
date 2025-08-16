# Quick Start Guide

## 🚀 Get Running in 3 Steps

### Step 1: Install Dependencies
```cmd
flutter pub get
```

### Step 2: Run the App
```cmd
flutter run
```

### Step 3: Start Customizing!

## 🎯 Common Tasks

### Change App Name
1. Open `pubspec.yaml`
2. Change the `name` field
3. Update `description` field

### Customize Colors
1. Open `lib/core/theme/app_colors.dart`
2. Modify the color values
3. Hot reload to see changes

### Add New Screen
1. Create file in `lib/features/your_feature/presentation/pages/`
2. Add route in `lib/routes/app_routes.dart`
3. Navigate using: `Navigator.pushNamed(context, '/your-route')`

### Change API Endpoint
1. Open `lib/core/services/api_service.dart`
2. Update the `baseUrl` variable
3. Add authentication headers if needed

## 🛠️ Troubleshooting

### Dependencies Issues
```cmd
flutter clean
flutter pub get
```

### Build Issues
```cmd
flutter clean
flutter pub get
flutter run
```

### Hot Reload Not Working
- Save your files (Ctrl+S)
- Press 'r' in terminal for hot reload
- Press 'R' for hot restart

## 📱 Testing on Devices

### Android
```cmd
flutter devices                 # List available devices
flutter run -d android         # Run on Android device
```

### iOS (macOS only)
```cmd
flutter run -d ios            # Run on iOS simulator
```

## 🎨 Theme Testing

The app supports 3 theme modes:
- **Light Theme** - Default bright theme
- **Dark Theme** - Dark mode for low light
- **System Theme** - Follows device setting

Toggle themes using the buttons in the app or:
```dart
Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
```

## 📁 Where to Add Your Code

```
lib/features/your_feature/
├── data/           # API calls, models, repositories
├── domain/         # Business logic, entities, use cases  
└── presentation/   # UI screens, widgets, providers
    ├── pages/      # Full screen widgets
    ├── widgets/    # Reusable UI components
    └── providers/  # Feature-specific state management
```

## 🔧 VS Code Setup

### Recommended Extensions
- Dart
- Flutter
- Flutter Widget Snippets
- Bracket Pair Colorizer
- GitLens

### Useful Shortcuts
- `Ctrl+Shift+P` - Command palette
- `Ctrl+.` - Quick fix
- `F5` - Debug mode
- `Ctrl+F5` - Run without debugging

## 📝 Code Snippets

### Creating a New Provider
```dart
class MyFeatureProvider extends ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }
}
```

### Making API Calls
```dart
final apiService = ApiService();
final response = await apiService.get<MyModel>(
  '/endpoint',
  fromJson: (json) => MyModel.fromJson(json),
);
```

### Using Responsive Widgets
```dart
ResponsiveContainer(
  mobile: MobileWidget(),
  tablet: TabletWidget(),
  desktop: DesktopWidget(),
)
```

### Platform Adaptive Widgets
```dart
AdaptiveButton(
  onPressed: () {},
  child: Text('Click Me'),
)
```

## 📚 Learn More

- [Flutter Documentation](https://flutter.dev/docs)
- [Provider State Management](https://pub.dev/packages/provider)
- [Material Design](https://material.io/design)
- [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)

---

Happy coding! 🎉
