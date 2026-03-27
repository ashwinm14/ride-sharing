import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:campuspool/models/index.dart';
import 'package:uuid/uuid.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Check if email is college email
  bool isCollegeEmail(String email) {
    // Allowed college domains
    final collegeDomains = [
      '@college.edu',
      '@student.edu',
      '@mit.edu',
      '@stanford.edu',
      '@berkeley.edu',
      '@harvard.edu',
    ];
    return collegeDomains.any((domain) => email.toLowerCase().endsWith(domain));
  }

  // Sign up with email and password
  Future<UserModel?> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
    required String college,
  }) async {
    try {
      if (!isCollegeEmail(email)) {
        throw FirebaseAuthException(
          code: 'invalid-email-domain',
          message: 'Please use a valid college email address',
        );
      }

      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;
      if (user == null) throw Exception('Sign up failed');

      UserModel newUser = UserModel(
        id: user.uid,
        email: email,
        fullName: fullName,
        profileImage: '',
        phoneNumber: phoneNumber,
        college: college,
        rating: 5.0,
        totalRides: 0,
        verifiedBadges: [],
        createdAt: DateTime.now(),
        isDriver: false,
        totalRideOffered: 0,
        totalRideTaken: 0,
      );

      // Store user data in Firestore
      await _firestore
          .collection('users')
          .doc(user.uid)
          .set(newUser.toJson());

      return newUser;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Sign up failed');
    }
  }

  // Login with email and password
  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;
      if (user == null) throw Exception('Login failed');

      DocumentSnapshot doc =
          await _firestore.collection('users').doc(user.uid).get();

      if (!doc.exists) throw Exception('User profile not found');

      return UserModel.fromFirestore(doc);
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Login failed');
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }

  // Get current user
  Future<UserModel?> getCurrentUser() async {
    try {
      User? user = _auth.currentUser;
      if (user == null) return null;

      DocumentSnapshot doc =
          await _firestore.collection('users').doc(user.uid).get();

      if (!doc.exists) return null;

      return UserModel.fromFirestore(doc);
    } catch (e) {
      return null;
    }
  }

  // Update user profile
  Future<void> updateUserProfile({
    required String userId,
    required String fullName,
    required String phoneNumber,
    String? profileImage,
  }) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'fullName': fullName,
        'phoneNumber': phoneNumber,
        if (profileImage != null) 'profileImage': profileImage,
      });
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  // Update driver status
  Future<void> becomeDriver(String userId) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'isDriver': true,
      });
    } catch (e) {
      throw Exception('Failed to become driver: $e');
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw Exception('Failed to send reset email: $e');
    }
  }
}

class FirestoreRideService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Create a new ride
  Future<RideModel> createRide({
    required String driverId,
    required String pickupLocation,
    required String dropLocation,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    required DateTime departureTime,
    required int totalSeats,
    required double costPerPerson,
    String? routeDescription,
  }) async {
    try {
      const uuid = Uuid();
      String rideId = uuid.v4();

      RideModel ride = RideModel(
        id: rideId,
        driverId: driverId,
        pickupLocation: pickupLocation,
        dropLocation: dropLocation,
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        dropLat: dropLat,
        dropLng: dropLng,
        departureTime: departureTime,
        totalSeats: totalSeats,
        availableSeats: totalSeats,
        costPerPerson: costPerPerson,
        passengerIds: [],
        status: RideStatus.active,
        createdAt: DateTime.now(),
        routeDescription: routeDescription,
        requestIds: [],
      );

      await _firestore.collection('rides').doc(rideId).set(ride.toJson());
      return ride;
    } catch (e) {
      throw Exception('Failed to create ride: $e');
    }
  }

  // Get all available rides
  Future<List<RideModel>> getAvailableRides({
    String? pickupLocation,
    String? dropLocation,
  }) async {
    try {
      Query query = _firestore
          .collection('rides')
          .where('status', isEqualTo: 'active')
          .where('availableSeats', isGreaterThan: 0)
          .orderBy('availableSeats', descending: true)
          .orderBy('departureTime');

      QuerySnapshot snapshot = await query.get();

      List<RideModel> rides =
          snapshot.docs.map((doc) => RideModel.fromFirestore(doc)).toList();

      return rides;
    } catch (e) {
      throw Exception('Failed to fetch rides: $e');
    }
  }

  // Get rides by driver
  Future<List<RideModel>> getRidesByDriver(String driverId) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('rides')
          .where('driverId', isEqualTo: driverId)
          .orderBy('departureTime', descending: true)
          .get();

      return snapshot.docs.map((doc) => RideModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch driver rides: $e');
    }
  }

  // Get ride by ID
  Future<RideModel> getRideById(String rideId) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection('rides').doc(rideId).get();

      if (!doc.exists) throw Exception('Ride not found');

      return RideModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to fetch ride: $e');
    }
  }

  // Update ride status
  Future<void> updateRideStatus(String rideId, RideStatus status) async {
    try {
      await _firestore
          .collection('rides')
          .doc(rideId)
          .update({'status': status.toString().split('.').last});
    } catch (e) {
      throw Exception('Failed to update ride: $e');
    }
  }

  // Add passenger to ride
  Future<void> addPassenger(String rideId, String passengerId) async {
    try {
      await _firestore.collection('rides').doc(rideId).update({
        'passengerIds': FieldValue.arrayUnion([passengerId]),
        'availableSeats': FieldValue.increment(-1),
      });
    } catch (e) {
      throw Exception('Failed to add passenger: $e');
    }
  }

  // Remove passenger from ride
  Future<void> removePassenger(String rideId, String passengerId) async {
    try {
      await _firestore.collection('rides').doc(rideId).update({
        'passengerIds': FieldValue.arrayRemove([passengerId]),
        'availableSeats': FieldValue.increment(1),
      });
    } catch (e) {
      throw Exception('Failed to remove passenger: $e');
    }
  }

  // Cancel ride
  Future<void> cancelRide(String rideId) async {
    try {
      await _firestore.collection('rides').doc(rideId).update({
        'status': 'cancelled',
      });
    } catch (e) {
      throw Exception('Failed to cancel ride: $e');
    }
  }
}

class FirestoreRequestService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Create ride request
  Future<RideRequestModel> createRequest({
    required String rideId,
    required String passengerId,
    required String driverId,
    required int seatsRequested,
  }) async {
    try {
      const uuid = Uuid();
      String requestId = uuid.v4();

      RideRequestModel request = RideRequestModel(
        id: requestId,
        rideId: rideId,
        passengerId: passengerId,
        driverId: driverId,
        seatsRequested: seatsRequested,
        status: RequestStatus.pending,
        requestedAt: DateTime.now(),
      );

      await _firestore
          .collection('ride_requests')
          .doc(requestId)
          .set(request.toJson());

      // Add request ID to ride
      await _firestore.collection('rides').doc(rideId).update({
        'requestIds': FieldValue.arrayUnion([requestId]),
      });

      return request;
    } catch (e) {
      throw Exception('Failed to create request: $e');
    }
  }

  // Get requests for driver
  Future<List<RideRequestModel>> getDriverRequests(String driverId) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('ride_requests')
          .where('driverId', isEqualTo: driverId)
          .where('status', isEqualTo: 'pending')
          .orderBy('requestedAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => RideRequestModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch requests: $e');
    }
  }

  // Get requests for passenger
  Future<List<RideRequestModel>> getPassengerRequests(
      String passengerId) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('ride_requests')
          .where('passengerId', isEqualTo: passengerId)
          .orderBy('requestedAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => RideRequestModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch requests: $e');
    }
  }

  // Accept request
  Future<void> acceptRequest(String requestId) async {
    try {
      await _firestore.collection('ride_requests').doc(requestId).update({
        'status': 'accepted',
        'respondedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw Exception('Failed to accept request: $e');
    }
  }

  // Reject request
  Future<void> rejectRequest(String requestId) async {
    try {
      await _firestore.collection('ride_requests').doc(requestId).update({
        'status': 'rejected',
        'respondedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw Exception('Failed to reject request: $e');
    }
  }

  // Get request by ID
  Future<RideRequestModel> getRequestById(String requestId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('ride_requests')
          .doc(requestId)
          .get();

      if (!doc.exists) throw Exception('Request not found');

      return RideRequestModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to fetch request: $e');
    }
  }
}

class FirestoreRatingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Create rating
  Future<RatingModel> createRating({
    required String rideId,
    required String ratedById,
    required String ratedUserId,
    required double rating,
    required String comment,
    required List<String> tags,
  }) async {
    try {
      const uuid = Uuid();
      String ratingId = uuid.v4();

      RatingModel ratingModel = RatingModel(
        id: ratingId,
        rideId: rideId,
        ratedById: ratedById,
        ratedUserId: ratedUserId,
        rating: rating,
        comment: comment,
        tags: tags,
        createdAt: DateTime.now(),
      );

      await _firestore
          .collection('ratings')
          .doc(ratingId)
          .set(ratingModel.toJson());

      // Update user's average rating
      await _updateUserRating(ratedUserId);

      return ratingModel;
    } catch (e) {
      throw Exception('Failed to create rating: $e');
    }
  }

  Future<void> _updateUserRating(String userId) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('ratings')
          .where('ratedUserId', isEqualTo: userId)
          .get();

      if (snapshot.docs.isEmpty) return;

      double sum = 0;
      for (var doc in snapshot.docs) {
        sum += doc['rating'] as double;
      }

      double average = sum / snapshot.docs.length;

      await _firestore.collection('users').doc(userId).update({
        'rating': average,
      });
    } catch (e) {
      // Silently fail rating update
    }
  }

  // Get ratings for user
  Future<List<RatingModel>> getUserRatings(String userId) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('ratings')
          .where('ratedUserId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => RatingModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch ratings: $e');
    }
  }

  // Get average rating for user
  Future<double> getAverageRating(String userId) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('ratings')
          .where('ratedUserId', isEqualTo: userId)
          .get();

      if (snapshot.docs.isEmpty) return 5.0;

      double sum = 0;
      for (var doc in snapshot.docs) {
        sum += doc['rating'] as double;
      }

      return sum / snapshot.docs.length;
    } catch (e) {
      return 5.0;
    }
  }
}
