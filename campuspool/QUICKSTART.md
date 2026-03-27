# CampusPool - Quick Start Guide

## 🚀 Get Started in 5 Minutes

### 1. Install Flutter
```bash
# Check installation
flutter --version

# If not installed: https://flutter.dev/docs/get-started/install
```

### 2. Clone & Setup
```bash
cd campuspool
flutter pub get
```

### 3. Configure Firebase
1. Create Firebase project at [firebase.google.com](https://firebase.google.com)
2. Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
3. Place in appropriate directories
4. Update `lib/firebase_options.dart` with your credentials

### 4. Add Google Maps API Key
- Get API key from [Google Cloud Console](https://console.cloud.google.com)
- Add to `android/app/src/main/AndroidManifest.xml`
- Add to `ios/Runner/Info.plist`

### 5. Run the App
```bash
# Android/iOS
flutter run

# Web
flutter run -d web

# Release build
flutter build apk --release    # Android
flutter build ios --release     # iOS
flutter build web --release     # Web
```

## 📱 Test Features

### Create Test Account
1. Launch app
2. Click "Sign up"
3. Use college email: `test@college.edu`
4. Password: `Test@12345`

### Test Workflows
1. **Create Ride**: Home → "Offer Ride" button
2. **Find Ride**: Navigate to Rides tab
3. **Request Ride**: Click on ride → "Request Ride"
4. **Rate**: After ride completion

## 🔧 Troubleshooting

### App Won't Run
```bash
# Clear cache
flutter clean

# Get fresh dependencies
flutter pub get

# Run with verbose output
flutter run -v
```

### Firebase Connection Issues
- Check `pubspec.yaml` dependencies
- Verify Firebase project setup
- Check internet connectivity

### Google Maps Not Showing
- Verify API keys are correct
- Check API is enabled in Google Cloud
- Restart app after key changes

## 📚 Learn More

- [Full README](README.md)
- [Setup Guide](SETUP_GUIDE.md)
- [Firebase Setup](FIREBASE_SETUP.md)
- [API Docs](API_DOCS.md)
- [Contributing](CONTRIBUTING.md)

## 🎯 Next Steps

1. ✅ Complete setup
2. ✅ Test core features
3. ✅ Customize college domains
4. ✅ Deploy to app stores
5. ✅ Gather user feedback

## 💬 Need Help?

- Check [Troubleshooting](#troubleshooting) section
- Read full documentation
- Open GitHub issue
- Email: support@campuspool.app

## 🚗 Happy Riding! ✨

---

For detailed information, see [README.md](README.md)
