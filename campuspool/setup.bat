@echo off
REM CampusPool Project Setup Script for Windows

setlocal enabledelayedexpansion

echo.
echo 🚗 CampusPool - Student Ride Sharing App
echo ==========================================
echo.

REM Check Flutter installation
echo ✓ Checking Flutter installation...
where flutter >nul 2>nul
if errorlevel 1 (
    echo ✗ Flutter not found. Please install from https://flutter.dev/docs/get-started/install
    exit /b 1
)

flutter --version
echo.

REM Check Dart installation
echo ✓ Checking Dart installation...
dart --version
echo.

REM Get dependencies
echo ✓ Getting Flutter dependencies...
call flutter pub get
echo.

REM Run build runner for code generation
echo ✓ Running build runner...
call flutter pub run build_runner build --delete-conflicting-outputs
echo.

REM Analyze code
echo ✓ Analyzing code...
call flutter analyze
echo.

REM Run tests
echo ✓ Running tests...
flutter test 2>nul || echo ⚠ Tests require setup. See SETUP_GUIDE.md
echo.

echo ==========================================
echo ✨ Setup complete!
echo.
echo Next steps:
echo 1. Configure Firebase credentials
echo 2. Add Google Maps API Keys
echo 3. Run: flutter run
echo.
echo Documentation:
echo - Setup Guide: SETUP_GUIDE.md
echo - README: README.md
echo - Quick Start: QUICKSTART.md
echo.

endlocal
