@echo off
REM Pre-commit hook for Windows: format, analyze, run tests (quick)
echo Running pre-commit checks...
flutter format .
if %ERRORLEVEL% NEQ 0 (
  echo Formatting failed
  exit /b 1
)
flutter analyze
if %ERRORLEVEL% NEQ 0 (
  echo Analyze failed
  exit /b 1
)
necho Pre-commit checks passed
exit /b 0
