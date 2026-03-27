import 'package:cloud_firestore/cloud_firestore.dart';

enum RequestStatus { pending, accepted, rejected, cancelled }

class RideRequestModel {
  final String id;
  final String rideId;
  final String passengerId;
  final String driverId;
  final int seatsRequested;
  final RequestStatus status;
  final DateTime requestedAt;
  final DateTime? respondedAt;

  RideRequestModel({
    required this.id,
    required this.rideId,
    required this.passengerId,
    required this.driverId,
    required this.seatsRequested,
    required this.status,
    required this.requestedAt,
    this.respondedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'rideId': rideId,
      'passengerId': passengerId,
      'driverId': driverId,
      'seatsRequested': seatsRequested,
      'status': status.toString().split('.').last,
      'requestedAt': requestedAt.toIso8601String(),
      'respondedAt': respondedAt?.toIso8601String(),
    };
  }

  factory RideRequestModel.fromJson(Map<String, dynamic> json) {
    return RideRequestModel(
      id: json['id'] ?? '',
      rideId: json['rideId'] ?? '',
      passengerId: json['passengerId'] ?? '',
      driverId: json['driverId'] ?? '',
      seatsRequested: json['seatsRequested'] ?? 1,
      status: _parseStatus(json['status']),
      requestedAt: json['requestedAt'] != null
          ? DateTime.parse(json['requestedAt'])
          : DateTime.now(),
      respondedAt: json['respondedAt'] != null
          ? DateTime.parse(json['respondedAt'])
          : null,
    );
  }

  factory RideRequestModel.fromFirestore(DocumentSnapshot doc) {
    return RideRequestModel.fromJson({...doc.data() as Map, 'id': doc.id});
  }

  static RequestStatus _parseStatus(String? status) {
    switch (status) {
      case 'accepted':
        return RequestStatus.accepted;
      case 'rejected':
        return RequestStatus.rejected;
      case 'cancelled':
        return RequestStatus.cancelled;
      default:
        return RequestStatus.pending;
    }
  }

  RideRequestModel copyWith({
    String? id,
    String? rideId,
    String? passengerId,
    String? driverId,
    int? seatsRequested,
    RequestStatus? status,
    DateTime? requestedAt,
    DateTime? respondedAt,
  }) {
    return RideRequestModel(
      id: id ?? this.id,
      rideId: rideId ?? this.rideId,
      passengerId: passengerId ?? this.passengerId,
      driverId: driverId ?? this.driverId,
      seatsRequested: seatsRequested ?? this.seatsRequested,
      status: status ?? this.status,
      requestedAt: requestedAt ?? this.requestedAt,
      respondedAt: respondedAt ?? this.respondedAt,
    );
  }
}
