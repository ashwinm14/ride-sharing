import 'package:location/location.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  final Location _location = Location();

  // Request location permission
  Future<bool> requestLocationPermission() async {
    try {
      final status = await _location.requestPermission();
      return status == PermissionStatus.granted;
    } catch (e) {
      return false;
    }
  }

  // Get current location
  Future<LocationData?> getCurrentLocation() async {
    try {
      return await _location.getLocation();
    } catch (e) {
      return null;
    }
  }

  // Get current position with Geolocator
  Future<Position?> getCurrentPosition() async {
    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      return null;
    }
  }

  // Calculate distance between two coordinates
  double calculateDistance(
    double startLat,
    double startLng,
    double endLat,
    double endLng,
  ) {
    return Geolocator.distanceBetween(
      startLat,
      startLng,
      endLat,
      endLng,
    );
  }

  // Stream location updates
  Stream<LocationData> onLocationChanged() {
    return _location.onLocationChanged;
  }
}

class PlaceSearchService {
  // Get place predictions (Mock implementation for now)
  Future<List<PlacePrediction>> getPlacePredictions(String input) async {
    try {
      // This would use Google Places API
      // For now, returning empty list
      // In production, integrate with google_places_flutter package
      return [];
    } catch (e) {
      return [];
    }
  }

  // Get place details (Mock implementation)
  Future<PlaceDetails?> getPlaceDetails(String placeId) async {
    try {
      // This would use Google Places API
      return null;
    } catch (e) {
      return null;
    }
  }
}

class PlacePrediction {
  final String placeId;
  final String description;
  final String mainText;
  final String secondaryText;

  PlacePrediction({
    required this.placeId,
    required this.description,
    required this.mainText,
    required this.secondaryText,
  });
}

class PlaceDetails {
  final String placeId;
  final String name;
  final String address;
  final double latitude;
  final double longitude;

  PlaceDetails({
    required this.placeId,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
  });
}
