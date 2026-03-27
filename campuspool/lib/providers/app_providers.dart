import 'package:flutter/foundation.dart';
import 'package:campuspool/models/index.dart';
import 'package:campuspool/services/index.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuthService _authService = FirebaseAuthService();

  UserModel? _currentUser;
  bool _isLoading = false;
  String? _error;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _currentUser != null;

  // Sign up
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
    required String college,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      UserModel? user = await _authService.signUp(
        email: email,
        password: password,
        fullName: fullName,
        phoneNumber: phoneNumber,
        college: college,
      );

      if (user != null) {
        _currentUser = user;
        _isLoading = false;
        notifyListeners();
        return true;
      }
      throw Exception('Sign up failed');
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Login
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      UserModel? user = await _authService.login(
        email: email,
        password: password,
      );

      if (user != null) {
        _currentUser = user;
        _isLoading = false;
        notifyListeners();
        return true;
      }
      throw Exception('Login failed');
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _authService.logout();
      _currentUser = null;
      _error = null;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get current user
  Future<void> getCurrentUser() async {
    try {
      _currentUser = await _authService.getCurrentUser();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Update profile
  Future<bool> updateProfile({
    required String fullName,
    required String phoneNumber,
    String? profileImage,
  }) async {
    try {
      await _authService.updateUserProfile(
        userId: _currentUser!.id,
        fullName: fullName,
        phoneNumber: phoneNumber,
        profileImage: profileImage,
      );

      _currentUser = _currentUser!.copyWith(
        fullName: fullName,
        phoneNumber: phoneNumber,
        profileImage: profileImage ?? _currentUser!.profileImage,
      );

      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Become driver
  Future<bool> becomeDriver() async {
    try {
      await _authService.becomeDriver(_currentUser!.id);

      _currentUser = _currentUser!.copyWith(isDriver: true);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Reset error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}

class RideProvider extends ChangeNotifier {
  final FirestoreRideService _rideService = FirestoreRideService();

  List<RideModel> _availableRides = [];
  List<RideModel> _myRides = [];
  RideModel? _selectedRide;
  bool _isLoading = false;
  String? _error;

  List<RideModel> get availableRides => _availableRides;
  List<RideModel> get myRides => _myRides;
  RideModel? get selectedRide => _selectedRide;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Create ride
  Future<bool> createRide({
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
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _rideService.createRide(
        driverId: driverId,
        pickupLocation: pickupLocation,
        dropLocation: dropLocation,
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        dropLat: dropLat,
        dropLng: dropLng,
        departureTime: departureTime,
        totalSeats: totalSeats,
        costPerPerson: costPerPerson,
        routeDescription: routeDescription,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Get available rides
  Future<void> getAvailableRides() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _availableRides = await _rideService.getAvailableRides();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get my rides
  Future<void> getMyRides(String driverId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _myRides = await _rideService.getRidesByDriver(driverId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get ride by ID
  Future<void> getRideById(String rideId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _selectedRide = await _rideService.getRideById(rideId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear selected ride
  void clearSelectedRide() {
    _selectedRide = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

class RequestProvider extends ChangeNotifier {
  final FirestoreRequestService _requestService = FirestoreRequestService();

  List<RideRequestModel> _driverRequests = [];
  List<RideRequestModel> _passengerRequests = [];
  bool _isLoading = false;
  String? _error;

  List<RideRequestModel> get driverRequests => _driverRequests;
  List<RideRequestModel> get passengerRequests => _passengerRequests;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Create request
  Future<bool> createRequest({
    required String rideId,
    required String passengerId,
    required String driverId,
    required int seatsRequested,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _requestService.createRequest(
        rideId: rideId,
        passengerId: passengerId,
        driverId: driverId,
        seatsRequested: seatsRequested,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Get driver requests
  Future<void> getDriverRequests(String driverId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _driverRequests = await _requestService.getDriverRequests(driverId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get passenger requests
  Future<void> getPassengerRequests(String passengerId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _passengerRequests =
          await _requestService.getPassengerRequests(passengerId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Accept request
  Future<bool> acceptRequest(String requestId) async {
    try {
      await _requestService.acceptRequest(requestId);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Reject request
  Future<bool> rejectRequest(String requestId) async {
    try {
      await _requestService.rejectRequest(requestId);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

class RatingProvider extends ChangeNotifier {
  final FirestoreRatingService _ratingService = FirestoreRatingService();

  List<RatingModel> _userRatings = [];
  double _averageRating = 5.0;
  bool _isLoading = false;
  String? _error;

  List<RatingModel> get userRatings => _userRatings;
  double get averageRating => _averageRating;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Create rating
  Future<bool> createRating({
    required String rideId,
    required String ratedById,
    required String ratedUserId,
    required double rating,
    required String comment,
    required List<String> tags,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _ratingService.createRating(
        rideId: rideId,
        ratedById: ratedById,
        ratedUserId: ratedUserId,
        rating: rating,
        comment: comment,
        tags: tags,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Get user ratings
  Future<void> getUserRatings(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _userRatings = await _ratingService.getUserRatings(userId);
      _averageRating = await _ratingService.getAverageRating(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
