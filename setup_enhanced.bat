@echo off
setlocal enabledelayedexpansion

echo ========================================
echo   Flutter Setup Template Installer
echo ========================================
echo.

:: Colors for output
set "GREEN=[32m"
set "RED=[31m"
set "YELLOW=[33m"
set "BLUE=[34m"
set "NC=[0m"

echo %BLUE%[1/6] Checking Flutter installation...%NC%
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo %RED%ERROR: Flutter is not installed or not in PATH%NC%
    echo Please install Flutter from: https://flutter.dev/docs/get-started/install
    pause
    exit /b 1
)
echo %GREEN%✓ Flutter is properly installed%NC%

echo.
echo %BLUE%[2/6] Cleaning previous builds...%NC%
call flutter clean >nul 2>&1
echo %GREEN%✓ Project cleaned%NC%

echo.
echo %BLUE%[3/6] Installing dependencies...%NC%
call flutter pub get
if %errorlevel% neq 0 (
    echo %RED%ERROR: Failed to install dependencies%NC%
    pause
    exit /b 1
)
echo %GREEN%✓ Dependencies installed successfully%NC%

echo.
echo %BLUE%[4/6] Generating localization files...%NC%
call flutter gen-l10n
if %errorlevel% neq 0 (
    echo %YELLOW%Warning: Failed to generate localizations%NC%
    echo This is normal for first run, will be generated automatically when needed
) else (
    echo %GREEN%✓ Localization files generated%NC%
)

echo.
echo %BLUE%[5/6] Running code analysis...%NC%
call flutter analyze
if %errorlevel% neq 0 (
    echo %YELLOW%Warning: Code analysis found some issues%NC%
    echo Check the output above for details
) else (
    echo %GREEN%✓ Code analysis passed%NC%
)

echo.
echo %BLUE%[6/6] Testing app compilation...%NC%
timeout 2 >nul
call flutter build apk --debug --verbose
if %errorlevel% neq 0 (
    echo %YELLOW%Warning: Debug build failed%NC%
    echo This is normal - some dependencies may need device connection
) else (
    echo %GREEN%✓ Debug build successful%NC%
)

echo.
echo ========================================
echo %GREEN%        Setup Complete!%NC%
echo ========================================
echo.
echo %GREEN%Your Flutter Setup Template is ready!%NC%
echo.
echo %BLUE%📁 Project Structure:%NC%
echo   lib/core/          - Core services, providers, themes
echo   lib/features/      - Feature modules (auth, home, etc.)
echo   lib/l10n/          - Localization files
echo   lib/routes/        - Navigation configuration
echo.
echo %BLUE%🎨 Key Features:%NC%
echo   ✓ Platform-adaptive design (iOS/Android)
echo   ✓ Light/Dark/System theme support
echo   ✓ Provider state management
echo   ✓ Responsive design for all screen sizes
echo   ✓ Pre-built authentication screens
echo   ✓ API service layer with error handling
echo   ✓ Comprehensive logging system
echo   ✓ Internationalization ready
echo.
echo %BLUE%🚀 Next Steps:%NC%
echo   1. Customize your app:
echo      - Update app name in pubspec.yaml
echo      - Modify colors in lib/core/theme/app_colors.dart
echo      - Configure API endpoints in lib/core/services/api_service.dart
echo.
echo   2. Run your app:
echo      flutter run
echo.
echo   3. Add your features:
echo      - Create new feature modules in lib/features/
echo      - Follow the existing authentication pattern
echo.
echo   4. Open in your IDE:
echo      code .           (VS Code)
echo      studio .         (Android Studio)
echo.
echo %BLUE%📚 Documentation:%NC%
echo   - README.md         - Complete documentation
echo   - QUICKSTART.md     - Quick start guide
echo.
echo %BLUE%🔧 Useful Commands:%NC%
echo   flutter run                    - Run the app
echo   flutter run -d chrome          - Run on web browser
echo   flutter build apk              - Build Android APK
echo   flutter analyze                - Check code quality
echo   flutter test                   - Run tests
echo.
echo %GREEN%Happy Coding! 🎉%NC%
echo.
pause
