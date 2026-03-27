# CampusPool - Student Ride Sharing App

A modern, production-ready Flutter mobile application designed for college students to safely share rides and split costs. Built with clean architecture, beautiful UI with glassmorphism design, and seamless Firebase integration.

## 🎯 Features

### Authentication & Security
- ✅ College-only email authentication (@college.edu, @mit.edu, etc.)
- ✅ Firebase Authentication with secure password handling
- ✅ Profile verification system
- ✅ Admin approval workflow (optional)

### Ride Management
- 📍 Create and list rides with pickup/drop locations
- 🗺️ Google Maps integration for route display
- ⏰ Schedule rides with date and time selection
- 💰 Dynamic pricing per seat
- 👥 Seat availability management
- 🚗 Vehicle type selection

### Passenger Features
- 🔍 Advanced ride search with filters
- 📋 Ride request system
- ✅ Accept/Reject requests
- 📱 Real-time notifications
- ⭐ Rating and review system

### Safety & Trust
- 🆔 Verified college ID requirement
- ⭐ User rating system (1-5 stars)
- 📞 Direct contact with drivers/passengers
- 🆘 Emergency SOS button
- 📍 Live location tracking (basic)

### User Profile
- 👤 Complete profile management
- ⭐ Rating history and statistics
- 🎖️ Verified badges
- 📊 Ride history tracking
- 📸 Profile picture upload

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point
├── firebase_options.dart     # Firebase configuration
├── models/                   # Data models
│   ├── user_model.dart
│   ├── ride_model.dart
│   ├── ride_request_model.dart
│   ├── rating_model.dart
│   └── index.dart
├── screens/                  # UI Screens
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── rides/
│   │   ├── create_ride_screen.dart
│   │   ├── ride_details_screen.dart
│   │   ├── request_ride_screen.dart
│   │   └── rating_screen.dart
│   └── index.dart
├── services/                 # Business logic
│   ├── firebase_service.dart
│   ├── location_service.dart
│   └── index.dart
├── providers/                # State management (Provider)
│   ├── app_providers.dart
│   └── index.dart
├── widgets/                  # Reusable UI components
│   ├── custom_widgets.dart
│   └── index.dart
├── theme/                    # App theming
│   ├── app_theme.dart
│   └── index.dart
└── utils/                    # Utilities and constants
    ├── constants.dart
    └── index.dart
```

## 🎨 Design Features

- **Dark Theme**: Modern dark UI with slate and navy colors
- **Glassmorphism**: Frosted glass effect cards with blur and transparency
- **Smooth Animations**: Fluid transitions and micro-interactions
- **Custom Widgets**: Reusable components for consistency
- **Responsive Layout**: Optimized for all screen sizes
- **Accessibility**: WCAG compliant with proper contrast ratios

## 🛠️ Tech Stack

### Frontend
- **Flutter**: Latest stable version (3.x+)
- **Provider**: State management
- **Material 3**: Material Design components

### Backend & Database
- **Firebase Authentication**: User authentication
- **Firestore**: Real-time database
- **Firebase Storage**: File storage (profile images, etc.)

### Maps & Location
- **Google Maps Flutter**: Map display and routing
- **Location**: GPS and location services
- **Geolocator**: Advanced location tracking

### Additional Libraries
- **Intl**: Internationalization and date formatting
- **UUID**: Unique ID generation
- **Image Picker**: Photo selection and upload

## 📋 Dependencies

```yaml
# Core
flutter
provider: ^6.0.0

# Firebase
firebase_core: ^2.24.0
firebase_auth: ^4.14.0
firebase_firestore: ^4.14.0
firebase_storage: ^11.5.0

# Maps & Location
google_maps_flutter: ^2.5.0
google_places_flutter: ^2.0.8
location: ^5.0.0
geolocator: ^9.0.2

# UI & Animation
smooth_page_indicator: ^1.1.0
flutter_animate: ^4.2.0
lottie: ^2.7.0
flutter_svg: ^2.0.7

# Other
intl: ^0.19.0
uuid: ^4.0.0
image_picker: ^1.0.5
cached_network_image: ^3.3.0
hive: ^2.2.3
google_sign_in: ^6.1.0
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0+)
- Dart SDK (included with Flutter)
- Google Maps API key
- Firebase project setup
- Valid college email for testing

### Installation Steps

#### 1. Clone & Initialize
```bash
cd campuspool
flutter pub get
flutter pub upgrade
```

#### 2. Firebase Setup
1. Create a Firebase project at [firebase.google.com](https://firebase.google.com)
2. Enable Authentication (Email/Password)
3. Create Firestore Database (test mode for development)
4. Update `lib/firebase_options.dart` with your credentials

#### 3. Google Maps Setup

**Android:**
1. Get your Google Maps API key
2. Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_ANDROID_GOOGLE_MAPS_API_KEY" />
```

**iOS:**
1. Get your iOS Maps API key
2. Update `ios/Runner/Info.plist`:
```xml
<key>GMSApiKey</key>
<string>YOUR_IOS_GOOGLE_MAPS_API_KEY</string>
```

#### 4. Run the App
```bash
# Development
flutter run -v

# Release (Android)
flutter build apk --release

# Release (iOS)
flutter build ios --release

# Web
flutter run -d web
```

## 📱 App Screens

### Authentication
- **Login Screen**: Email/password login with college email validation
- **Signup Screen**: Registration with name, phone, and college info

### Main App
- **Home Screen**: Dashboard with quick action buttons and recent rides
- **Rides Tab**: Search and filter available rides
- **Profile Tab**: User profile, stats, and settings

### Ride Management
- **Create Ride**: Form to post new rides with route and pricing
- **Ride Details**: Complete ride information with driver profile
- **Request Ride**: Request seats with passenger count selection
- **Rating Screen**: Post-ride rating and review system

## 🔐 Security Considerations

1. **Email Verification**: Only college-issued emails allowed
2. **Secure Authentication**: Firebase handles password security
3. **Data Encryption**: Firestore rules restrict data access
4. **Location Privacy**: Optional location sharing
5. **User Verification**: Profile verification workflow
6. **Payment Security**: Integration-ready for secure payment (future)

## 📊 Database Schema

### Users Collection
```json
{
  "id": "uid",
  "email": "user@college.edu",
  "fullName": "John Doe",
  "phoneNumber": "+1234567890",
  "college": "MIT",
  "profileImage": "url",
  "rating": 4.8,
  "totalRides": 15,
  "isDriver": true,
  "verifiedBadges": ["college_verified"],
  "createdAt": "2024-01-01T00:00:00Z"
}
```

### Rides Collection
```json
{
  "id": "ride_id",
  "driverId": "driver_uid",
  "pickupLocation": "MIT Campus",
  "pickupLat": 42.3601,
  "pickupLng": -71.0589,
  "dropLocation": "Harvard Square",
  "dropLat": 42.3736,
  "dropLng": -71.1190,
  "departureTime": "2024-01-01T14:00:00Z",
  "totalSeats": 4,
  "availableSeats": 2,
  "costPerPerson": 5.00,
  "passengerIds": ["uid1", "uid2"],
  "status": "active",
  "createdAt": "2024-01-01T10:00:00Z"
}
```

### Ride Requests Collection
```json
{
  "id": "request_id",
  "rideId": "ride_id",
  "passengerId": "passenger_uid",
  "driverId": "driver_uid",
  "seatsRequested": 1,
  "status": "pending",
  "requestedAt": "2024-01-01T10:05:00Z",
  "respondedAt": null
}
```

### Ratings Collection
```json
{
  "id": "rating_id",
  "rideId": "ride_id",
  "ratedById": "user_uid",
  "ratedUserId": "target_uid",
  "rating": 5.0,
  "comment": "Great driver!",
  "tags": ["safe", "polite"],
  "createdAt": "2024-01-01T15:00:00Z"
}
```

## 🧪 Testing

### Test Users
Create test accounts with college emails:
```
test1@college.edu / Password123!
test2@mit.edu / Password123!
test3@stanford.edu / Password123!
```

### Test Scenarios
1. **User Registration**: Sign up with valid college email
2. **Create Ride**: Post a new ride with current location
3. **Search Rides**: Find available rides in test database
4. **Request Ride**: Send request to test driver
5. **Rate Ride**: Submit rating after test ride

## 🚦 Firebase Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users
    match /users/{userId} {
      allow read: if request.auth.uid == userId;
      allow create: if request.auth.uid == userId;
      allow update: if request.auth.uid == userId;
    }
    
    // Rides
    match /rides/{rideId} {
      allow read: if true; // Public read
      allow create: if request.auth != null;
      allow update: if request.auth.uid == resource.data.driverId;
    }
    
    // Ride Requests
    match /ride_requests/{requestId} {
      allow read: if request.auth.uid == resource.data.passengerId || 
                     request.auth.uid == resource.data.driverId;
      allow create: if request.auth.uid == request.resource.data.passengerId;
      allow update: if request.auth.uid == resource.data.driverId;
    }
    
    // Ratings
    match /ratings/{ratingId} {
      allow read: if true;
      allow create: if request.auth.uid == request.resource.data.ratedById;
    }
  }
}
```

## 📱 Responsive Breakpoints

- **Mobile**: 320px - 599px (Primary focus)
- **Tablet**: 600px - 999px
- **Desktop**: 1000px+

## 🎯 Performance Tips

1. **Image Optimization**: Use compressed images
2. **Lazy Loading**: Load rides on demand
3. **Caching**: Cache frequently accessed data
4. **State Management**: Use Provider efficiently
5. **Database Queries**: Use Firestore indexing

## 🐛 Known Issues & TODO

- [ ] Integrate actual Google Places API for address autocomplete
- [ ] Implement real-time location tracking
- [ ] Add payment gateway integration
- [ ] Push notifications implementation
- [ ] Offline functionality with local caching
- [ ] Multi-language support
- [ ] Accessibility improvements

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

For support, email support@campuspool.app or open an issue on GitHub.

## 🎉 Acknowledgments

- Flutter team for the amazing framework
- Firebase for robust backend services
- Google Maps for location services
- Community contributors and testers

---

**Built with ❤️ for college students everywhere**

Happy sharing! 🚗✨
