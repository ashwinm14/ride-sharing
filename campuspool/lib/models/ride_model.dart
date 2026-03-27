import 'package:cloud_firestore/cloud_firestore.dart';

enum RideStatus { active, started, completed, cancelled }

class RideModel {
  final String id;
  final String driverId;
  final String pickupLocation;
  final String dropLocation;
  final double pickupLat;
  final double pickupLng;
  final double dropLat;
  final double dropLng;
  final DateTime departureTime;
  final int totalSeats;
  final int availableSeats;
  final double costPerPerson;
  final List<String> passengerIds;
  final RideStatus status;
  final DateTime createdAt;
  final String? routeDescription;
  final List<String>? requestIds;

  RideModel({
    required this.id,
    required this.driverId,
    required this.pickupLocation,
    required this.dropLocation,
    required this.pickupLat,
    required this.pickupLng,
    required this.dropLat,
    required this.dropLng,
    required this.departureTime,
    required this.totalSeats,
    required this.availableSeats,
    required this.costPerPerson,
    required this.passengerIds,
    required this.status,
    required this.createdAt,
    this.routeDescription,
    this.requestIds,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driverId': driverId,
      'pickupLocation': pickupLocation,
      'dropLocation': dropLocation,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'departureTime': departureTime.toIso8601String(),
      'totalSeats': totalSeats,
      'availableSeats': availableSeats,
      'costPerPerson': costPerPerson,
      'passengerIds': passengerIds,
      'status': status.toString().split('.').last,
      'createdAt': createdAt.toIso8601String(),
      'routeDescription': routeDescription,
      'requestIds': requestIds,
    };
  }

  factory RideModel.fromJson(Map<String, dynamic> json) {
    return RideModel(
      id: json['id'] ?? '',
      driverId: json['driverId'] ?? '',
      pickupLocation: json['pickupLocation'] ?? '',
      dropLocation: json['dropLocation'] ?? '',
      pickupLat: (json['pickupLat'] ?? 0.0).toDouble(),
      pickupLng: (json['pickupLng'] ?? 0.0).toDouble(),
      dropLat: (json['dropLat'] ?? 0.0).toDouble(),
      dropLng: (json['dropLng'] ?? 0.0).toDouble(),
      departureTime: json['departureTime'] != null
          ? DateTime.parse(json['departureTime'])
          : DateTime.now(),
      totalSeats: json['totalSeats'] ?? 4,
      availableSeats: json['availableSeats'] ?? 4,
      costPerPerson: (json['costPerPerson'] ?? 0.0).toDouble(),
      passengerIds: List<String>.from(json['passengerIds'] ?? []),
      status: _parseStatus(json['status']),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      routeDescription: json['routeDescription'],
      requestIds: json['requestIds'] != null
          ? List<String>.from(json['requestIds'])
          : null,
    );
  }

  factory RideModel.fromFirestore(DocumentSnapshot doc) {
    return RideModel.fromJson({...doc.data() as Map, 'id': doc.id});
  }

  static RideStatus _parseStatus(String? status) {
    switch (status) {
      case 'started':
        return RideStatus.started;
      case 'completed':
        return RideStatus.completed;
      case 'cancelled':
        return RideStatus.cancelled;
      default:
        return RideStatus.active;
    }
  }

  RideModel copyWith({
    String? id,
    String? driverId,
    String? pickupLocation,
    String? dropLocation,
    double? pickupLat,
    double? pickupLng,
    double? dropLat,
    double? dropLng,
    DateTime? departureTime,
    int? totalSeats,
    int? availableSeats,
    double? costPerPerson,
    List<String>? passengerIds,
    RideStatus? status,
    DateTime? createdAt,
    String? routeDescription,
    List<String>? requestIds,
  }) {
    return RideModel(
      id: id ?? this.id,
      driverId: driverId ?? this.driverId,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      dropLocation: dropLocation ?? this.dropLocation,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      dropLat: dropLat ?? this.dropLat,
      dropLng: dropLng ?? this.dropLng,
      departureTime: departureTime ?? this.departureTime,
      totalSeats: totalSeats ?? this.totalSeats,
      availableSeats: availableSeats ?? this.availableSeats,
      costPerPerson: costPerPerson ?? this.costPerPerson,
      passengerIds: passengerIds ?? this.passengerIds,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      routeDescription: routeDescription ?? this.routeDescription,
      requestIds: requestIds ?? this.requestIds,
    );
  }
}
