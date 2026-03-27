# Setup Guide for CampusPool - Student Ride Sharing App

## Prerequisites

Before starting, ensure you have:
- Flutter SDK (3.0 or higher)
- Dart SDK (8.0 or higher)
- Android Studio or Xcode
- A Firebase account
- A Google Cloud Project with Maps API enabled
- Git (optional, for version control)

## Step 1: Flutter & Dart Installation

### Windows
```bash
# Check if Flutter is installed
flutter --version

# If not installed, download from flutter.dev and add to PATH
set PATH=%PATH%;C:\path\to\flutter\bin

# Verify installation
flutter doctor
```

### macOS / Linux
```bash
# Install Flutter
git clone https://github.com/flutter/flutter.git
export PATH="$PATH:`pwd`/flutter/bin"

# Verify installation
flutter doctor
```

## Step 2: Project Setup

```bash
# Clone/navigate to project directory
cd campuspool

# Get dependencies
flutter pub get

# Upgrade dependencies to latest
flutter pub upgrade

# Generate code for models (if using build_runner)
flutter pub run build_runner build
```

## Step 3: Firebase Configuration

### Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Create a new project"
3. Name it "CampusPool"
4. Enable Google Analytics (optional)

### Enable Authentication
1. Go to Authentication → Sign-in method
2. Enable Email/Password sign-in
3. Set up email templates (optional)
4. Configure custom claims for admin users

### Create Firestore Database
1. Go to Firestore Database
2. Click "Create database"
3. Choose "Start in test mode" (for development)
4. Select your preferred region (closest to your location)

### Upload Security Rules
Replace default rules with security rules (see README.md)

### Setup Firebase in Flutter

#### Android Setup
```bash
# Run Firebase setup script
flutterfire configure --project=campuspool-demo --out=lib/firebase_options.dart --ios-out=ios/Runner/GoogleService-Info.plist --android-out=android/app
```

#### iOS Setup
1. Download `GoogleService-Info.plist` from Firebase Console
2. Place in `ios/Runner/` directory
3. Add to Xcode project (open `ios/Runner.xcworkspace`)

## Step 4: Google Maps Configuration

### Get API Keys

#### Android Google Maps API Key
1. Go to [Google Cloud Console](https://console.cloud.google.com)
2. Create a new project or select existing
3. Enable "Maps SDK for Android"
4. Go to Credentials → Create Credentials → API Key
5. Restrict to Android (package name: `com.campuspool.app`)

#### iOS Google Maps API Key
1. In Google Cloud Console
2. Enable "Maps SDK for iOS"
3. Create new API key
4. Restrict to iOS (bundle ID: `com.campuspool.app`)

### Add Keys to Project

**Android** (`android/app/src/main/AndroidManifest.xml`):
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_ANDROID_GOOGLE_MAPS_API_KEY" />
```

**iOS** (`ios/Runner/Info.plist`):
```xml
<key>GMSApiKey</key>
<string>YOUR_IOS_GOOGLE_MAPS_API_KEY</string>
```

## Step 5: College Email Configuration

Edit `lib/services/firebase_service.dart` and update supported domains:
```dart
static final collegeDomains = [
  '@college.edu',
  '@mit.edu',
  '@stanford.edu',
  // Add your college domain
];
```

## Step 6: Build & Run

### Android
```bash
# Check connected devices
flutter devices

# Run on emulator/device
flutter run

# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS
```bash
# Install pods
cd ios
pod install
cd ..

# Run on simulator/device
flutter run

# Build for iOS
flutter build ios --release
```

### Web
```bash
# Run web version
flutter run -d web

# Build web version
flutter build web --release
```

## Step 7: Testing

### Create Test Users
Use these credentials to test the app:

**Test Driver**
- Email: driver@college.edu
- Password: TestPassword123!

**Test Passenger**
- Email: passenger@college.edu
- Password: TestPassword123!

### Test Workflows
1. **Signup Flow**: Create new account with college email
2. **Create Ride**: Post a test ride
3. **Search Rides**: Find test rides
4. **Request Ride**: Request seats
5. **Rating**: Rate after ride

## Step 8: Firebase Security Rules

Deploy your security rules:

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Deploy rules
firebase deploy --only firestore:rules
```

## Environment Configuration

Create `.env` file (not tracked in git):
```
FIREBASE_PROJECT_ID=campuspool-demo
GOOGLE_MAPS_API_KEY=YOUR_KEY
COLLEGE_DOMAIN=@college.edu
```

## Database Initialization

### Initialize Firestore Collections
Run these commands in Firebase Console → Firestore → Shell:

```javascript
// Create users collection (empty, will be populated during signup)
db.collection("users").doc("sample").set({
  email: "sample@college.edu",
  createdAt: admin.firestore.Timestamp.now()
}).then(() => {
  db.collection("users").doc("sample").delete();
});

// Create rides collection
db.collection("rides").doc("sample").set({
  driverId: "sample",
  status: "active",
  createdAt: admin.firestore.Timestamp.now()
}).then(() => {
  db.collection("rides").doc("sample").delete();
});

// Create ride_requests collection
db.collection("ride_requests").doc("sample").set({
  status: "pending",
  requestedAt: admin.firestore.Timestamp.now()
}).then(() => {
  db.collection("ride_requests").doc("sample").delete();
});

// Create ratings collection
db.collection("ratings").doc("sample").set({
  rating: 5,
  createdAt: admin.firestore.Timestamp.now()
}).then(() => {
  db.collection("ratings").doc("sample").delete();
});
```

## App Signing (for Production)

### Android
1. Generate keystore:
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10950 -alias upload
```

2. Configure signing in `android/app/build.gradle`

### iOS
1. Create signing certificate in Apple Developer
2. Configure in Xcode project settings

## Troubleshooting

### Flutter Issues
```bash
# Clear cache
flutter clean

# Get fresh dependencies
flutter pub get

# Rebuild
flutter pub run build_runner build --delete-conflicting-outputs
```

### Firebase Issues
- Check Firebase project ID in `firebase_options.dart`
- Verify Firestore rules are not blocking access
- Check Firebase authentication enabled

### Google Maps Issues
- Verify API keys are correct
- Check API is enabled in Google Cloud Console
- Restart app after key changes

### iOS Specific
```bash
# Installation issues
cd ios
rm -rf Pods
rm Podfile.lock
pod install
cd ..
```

## Performance Optimization

1. **Image Optimization**: Compress images before upload
2. **Database Indexing**: Create Firestore indexes for frequent queries
3. **Lazy Loading**: Load data on demand
4. **Caching**: Use local caching for frequently accessed data
5. **Code Optimization**: Remove unused imports, minimize dependencies

## Deployment Checklist

- [ ] All tests passing
- [ ] Firebase rules configured correctly
- [ ] Google Maps APIs enabled
- [ ] College email domains configured
- [ ] Error handling implemented
- [ ] Performance optimized
- [ ] Security audit completed
- [ ] Privacy policy added
- [ ] Terms of service added
- [ ] App icons added
- [ ] Splash screens added
- [ ] Analytics configured (optional)

## Next Steps

1. **Testing**: Run comprehensive testing
2. **UI Polish**: Refine animations and transitions
3. **User Feedback**: Gather feedback from beta testers
4. **Analytics**: Implement Firebase Analytics
5. **Push Notifications**: Add FCM notifications
6. **Payment Integration**: Add payment gateway
7. **Deployment**: Submit to App Store and Play Store

## Support & Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Google Maps API Docs](https://developers.google.com/maps)
- [Provider Package](https://pub.dev/packages/provider)

---

For detailed information, refer to README.md
