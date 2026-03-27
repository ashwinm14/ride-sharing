# Firebase Configuration Guide

## Overview
This guide covers Firebase setup for CampusPool authentication, database, and storage.

## Services Used

### 1. Firebase Authentication
- Email/Password authentication
- College email verification
- Session management
- Password reset functionality

### 2. Cloud Firestore
- User profiles
- Ride listings
- Ride requests
- User ratings

### 3. Firebase Storage
- Profile images
- Vehicle photos (future)
- Document storage

## Database Collections

### users/
```
users/{uid}
├── email: string
├── fullName: string
├── phoneNumber: string
├── college: string
├── profileImage: string (URL)
├── rating: double (average)
├── totalRides: integer
├── verifiedBadges: array
├── isDriver: boolean
├── totalRideOffered: integer
├── totalRideTaken: integer
└── createdAt: timestamp
```

### rides/
```
rides/{rideId}
├── driverId: string (user uid)
├── pickupLocation: string
├── pickupLat: double
├── pickupLng: double
├── dropLocation: string
├── dropLat: double
├── dropLng: double
├── departureTime: timestamp
├── totalSeats: integer
├── availableSeats: integer
├── costPerPerson: double
├── passengerIds: array
├── requestIds: array
├── status: string (active|started|completed|cancelled)
├── routeDescription: string (optional)
└── createdAt: timestamp
```

### ride_requests/
```
ride_requests/{requestId}
├── rideId: string
├── passengerId: string (user uid)
├── driverId: string (user uid)
├── seatsRequested: integer
├── status: string (pending|accepted|rejected|cancelled)
├── requestedAt: timestamp
└── respondedAt: timestamp (optional)
```

### ratings/
```
ratings/{ratingId}
├── rideId: string
├── ratedById: string (user uid)
├── ratedUserId: string (user uid)
├── rating: double (1-5)
├── comment: string
├── tags: array
└── createdAt: timestamp
```

## Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Allow read/write for authenticated users
    match /users/{userId} {
      // Users can only read/update their own profile
      allow read: if request.auth.uid == userId;
      allow create: if request.auth.uid == userId;
      allow update: if request.auth.uid == userId;
      allow delete: if request.auth.uid == userId;
    }
    
    match /rides/{rideId} {
      // Anyone can read rides
      allow read: if true;
      // Only authenticated users can create rides
      allow create: if request.auth != null;
      // Only driver can update their ride
      allow update: if request.auth.uid == resource.data.driverId;
      // Only driver can delete
      allow delete: if request.auth.uid == resource.data.driverId;
    }
    
    match /ride_requests/{requestId} {
      // Only passenger and driver can read
      allow read: if request.auth.uid == resource.data.passengerId ||
                     request.auth.uid == resource.data.driverId;
      // Passenger can create request
      allow create: if request.auth.uid == request.resource.data.passengerId;
      // Driver can update (accept/reject)
      allow update: if request.auth.uid == resource.data.driverId;
      // Only requester can delete
      allow delete: if request.auth.uid == resource.data.passengerId;
    }
    
    match /ratings/{ratingId} {
      // Anyone can read ratings
      allow read: if true;
      // Only creator can create
      allow create: if request.auth.uid == request.resource.data.ratedById;
    }
  }
}
```

## Firestore Indexes

Create these indexes for optimal performance:

### rides collection
```
Index 1: status (Ascending), availableSeats (Descending), departureTime (Ascending)
Index 2: driverId (Ascending), departureTime (Descending)
```

### ride_requests collection
```
Index 1: driverId (Ascending), status (Ascending), requestedAt (Descending)
Index 2: passengerId (Ascending), requestedAt (Descending)
```

### ratings collection
```
Index 1: ratedUserId (Ascending), createdAt (Descending)
```

## Storage Structure

```
storage/
├── users/
│   └── {uid}/
│       ├── profile.jpg
│       └── verification.pdf
├── rides/
│   └── {rideId}/
│       └── route.jpg
└── vehicles/
    └── {uid}/
        └── photo.jpg
```

## Storage Security Rules

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // User profile images
    match /users/{uid}/profile.jpg {
      allow read: if true;
      allow write: if request.auth.uid == uid;
    }
    
    // Ride images
    match /rides/{rideId}/{allPaths=**} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    // Verification documents
    match /users/{uid}/verification.pdf {
      allow read: if request.auth.uid == uid;
      allow write: if request.auth.uid == uid;
    }
  }
}
```

## Firebase Functions (for advanced features)

### Scheduled Functions
- Clean up cancelled rides
- Send reminder notifications
- Calculate statistics

### Triggered Functions
```javascript
// Update user rating when new rating is created
exports.updateUserRating = functions.firestore
  .document('ratings/{ratingId}')
  .onCreate((snap, context) => {
    // Calculate and update average rating
  });

// Clean up ride when completed
exports.completeRide = functions.firestore
  .document('rides/{rideId}')
  .onUpdate((change, context) => {
    // Update ride status
  });
```

## Migration from Test Mode to Production

### Step 1: Update Security Rules
Replace test mode rules with production rules

### Step 2: Enable Authentication Requirements
- Require email verification
- Set password requirements
- Configure password reset

### Step 3: Enable App Check
1. Go to Firebase Console → App Check
2. Follow platform-specific setup
3. Configure reCAPTCHA or Custom Provider

### Step 4: Backup Data
```bash
firebase firestore:export gs://your-bucket/exports/$(date +%s)
```

### Step 5: Monitor & Alert
- Set up Cloud Monitoring
- Create alerts for unusual activity
- Monitor database usage

## Maintenance & Monitoring

### Regular Tasks
- Review security rules
- Audit user permissions
- Check data consistency
- Monitor costs
- Backup important data

### Performance Monitoring
```javascript
// Add to main.dart
import 'package:firebase_performance/firebase_performance.dart';

FirebasePerformance.instance.setPerformanceCollectionEnabled(true);
```

## Cost Optimization

1. **Firestore**
   - Use bulk operations
   - Avoid large document reads
   - Index only necessary fields
   - Enable automatic deletion

2. **Storage**
   - Compress images
   - Delete old files
   - Use lifecycle policies
   - Archive cold data

3. **Functions**
   - Optimize execution time
   - Use Cloud Scheduler for batches
   - Minimize external API calls

## Troubleshooting

### Firebase Connection Issues
```dart
// Check Firebase initialization
try {
  await Firebase.initializeApp();
} catch (e) {
  print('Firebase init failed: $e');
}
```

### Firestore Query Issues
```dart
// Add logging
FirebaseFirestore.instance.enableLogging(true);
```

### Authentication Issues
```dart
// Check current user
User? currentUser = FirebaseAuth.instance.currentUser;
print('Current user: ${currentUser?.email}');
```

## References

- [Firebase Documentation](https://firebase.google.com/docs)
- [Firestore Best Practices](https://firebase.google.com/docs/firestore/best-practices)
- [Firebase Security](https://firebase.google.com/docs/rules)
- [Firebase Pricing](https://firebase.google.com/pricing)
