#!/bin/bash
# CampusPool Project Setup Script

echo "🚗 CampusPool - Student Ride Sharing App"
echo "=========================================="
echo ""

# Check Flutter installation
echo "✓ Checking Flutter installation..."
if ! command -v flutter &> /dev/null; then
    echo "✗ Flutter not found. Please install from https://flutter.dev/docs/get-started/install"
    exit 1
fi

flutter --version
echo ""

# Check Dart installation
echo "✓ Checking Dart installation..."
dart --version
echo ""

# Get dependencies
echo "✓ Getting Flutter dependencies..."
flutter pub get
echo ""

# Run build runner for code generation
echo "✓ Running build runner..."
flutter pub run build_runner build --delete-conflicting-outputs
echo ""

# Analyze code
echo "✓ Analyzing code..."
flutter analyze
echo ""

# Run tests
echo "✓ Running tests..."
flutter test 2>/dev/null || echo "⚠ Tests require setup. See SETUP_GUIDE.md"
echo ""

echo "=========================================="
echo "✨ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Configure Firebase credentials"
echo "2. Add Google Maps API Keys"
echo "3. Run: flutter run"
echo ""
echo "Documentation:"
echo "- Setup Guide: SETUP_GUIDE.md"
echo "- README: README.md"
echo "- Quick Start: QUICKSTART.md"
echo ""
