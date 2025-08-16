@echo off
echo ========================================
echo   Flutter Setup Template Installer
echo ========================================
echo.

echo [1/5] Checking Flutter installation...
flutter --version
if %errorlevel% neq 0 (
    echo ERROR: Flutter is not installed or not in PATH
    echo Please install Flutter from: https://flutter.dev/docs/get-started/install
    pause
    exit /b 1
)

echo.
echo [2/5] Installing dependencies...
call flutter pub get
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo [3/5] Generating localization files...
call flutter gen-l10n
if %errorlevel% neq 0 (
    echo Warning: Failed to generate localizations (this is normal for first run)
)

echo.
echo [4/5] Running code analysis...
call flutter analyze
if %errorlevel% neq 0 (
    echo Warning: Code analysis found issues (check output above)
)

echo.
echo [5/5] Testing app build...
call flutter build apk --debug
if %errorlevel% neq 0 (
    echo Warning: Debug build failed (check for missing dependencies)
)

echo.
echo ========================================
echo           Setup Complete!
echo ========================================
echo.
echo Your Flutter template is ready to use!
echo.
echo Next steps:
echo 1. Customize your app name in pubspec.yaml
echo 2. Update package names for Android/iOS
echo 3. Configure API endpoints in lib/core/services/api_service.dart
echo 4. Customize themes in lib/core/theme/
echo 5. Add your features in lib/features/
echo.
echo To run your app:
echo   flutter run
echo.
echo To open in VS Code:
echo   code .
echo.
pause
