@echo off
cd /d "d:\flutterProjects\setup_template"
echo Building Flutter app...
flutter build web --no-sound-null-safety
echo Build completed!
pause
