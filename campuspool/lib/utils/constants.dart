// App constants
class AppConstants {
  // College email domains
  static const List<String> supportedCollegeDomains = [
    '@college.edu',
    '@student.edu',
    '@mit.edu',
    '@stanford.edu',
    '@berkeley.edu',
    '@harvard.edu',
    '@yale.edu',
    '@princeton.edu',
    '@upenn.edu',
    '@columbia.edu',
  ];

  // Ride costs
  static const double minCostPerSeat = 2.00;
  static const double maxCostPerSeat = 50.00;

  // Seats
  static const int minSeats = 1;
  static const int maxSeats = 8;

  // Rating
  static const double minRating = 1.0;
  static const double maxRating = 5.0;

  // Ride statuses
  static const String rideStatusActive = 'active';
  static const String rideStatusStarted = 'started';
  static const String rideStatusCompleted = 'completed';
  static const String rideStatusCancelled = 'cancelled';

  // Request statuses
  static const String requestStatusPending = 'pending';
  static const String requestStatusAccepted = 'accepted';
  static const String requestStatusRejected = 'rejected';
  static const String requestStatusCancelled = 'cancelled';

  // Error messages
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorNetwork = 'Network error. Please check your connection.';
  static const String errorAuth = 'Authentication failed. Please try again.';
  static const String errorInvalidEmail =
      'Please use a valid college email address.';
  static const String errorWeakPassword =
      'Password must be at least 8 characters.';
  static const String errorUserNotFound = 'User not found.';
  static const String errorUserExists = 'User already exists.';

  // Success messages
  static const String successRideCreated = 'Ride created successfully!';
  static const String successRequestSent = 'Request sent to driver!';
  static const String successRatingSubmitted = 'Rating submitted!';
  static const String successProfileUpdated = 'Profile updated successfully!';
}

// Validation helper
class ValidationHelper {
  static bool isValidEmail(String email) {
    final pattern =
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    final regExp = RegExp(pattern);
    return regExp.hasMatch(email);
  }

  static bool isValidPassword(String password) {
    return password.length >= 8;
  }

  static bool isValidPhoneNumber(String phone) {
    final pattern = r'^\+?1?[-.\s]?\(?([0-9]{3})\)?[-.\s]?([0-9]{3})[-.\s]?([0-9]{4})$';
    final regExp = RegExp(pattern);
    return regExp.hasMatch(phone);
  }

  static bool isCollegeEmail(String email) {
    return AppConstants.supportedCollegeDomains
        .any((domain) => email.toLowerCase().endsWith(domain));
  }
}
