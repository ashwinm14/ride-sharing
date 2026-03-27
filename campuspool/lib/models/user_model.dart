import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String fullName;
  final String profileImage;
  final String phoneNumber;
  final String college;
  final double rating;
  final int totalRides;
  final List<String> verifiedBadges;
  final DateTime createdAt;
  final bool isDriver;
  final int totalRideOffered;
  final int totalRideTaken;

  UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    required this.profileImage,
    required this.phoneNumber,
    required this.college,
    required this.rating,
    required this.totalRides,
    required this.verifiedBadges,
    required this.createdAt,
    required this.isDriver,
    required this.totalRideOffered,
    required this.totalRideTaken,
  });

  // Convert UserModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'fullName': fullName,
      'profileImage': profileImage,
      'phoneNumber': phoneNumber,
      'college': college,
      'rating': rating,
      'totalRides': totalRides,
      'verifiedBadges': verifiedBadges,
      'createdAt': createdAt.toIso8601String(),
      'isDriver': isDriver,
      'totalRideOffered': totalRideOffered,
      'totalRideTaken': totalRideTaken,
    };
  }

  // Create UserModel from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      fullName: json['fullName'] ?? '',
      profileImage: json['profileImage'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      college: json['college'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      totalRides: json['totalRides'] ?? 0,
      verifiedBadges: List<String>.from(json['verifiedBadges'] ?? []),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      isDriver: json['isDriver'] ?? false,
      totalRideOffered: json['totalRideOffered'] ?? 0,
      totalRideTaken: json['totalRideTaken'] ?? 0,
    );
  }

  // Create from Firestore document
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    return UserModel.fromJson({...doc.data() as Map, 'id': doc.id});
  }

  // Copy with method
  UserModel copyWith({
    String? id,
    String? email,
    String? fullName,
    String? profileImage,
    String? phoneNumber,
    String? college,
    double? rating,
    int? totalRides,
    List<String>? verifiedBadges,
    DateTime? createdAt,
    bool? isDriver,
    int? totalRideOffered,
    int? totalRideTaken,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      profileImage: profileImage ?? this.profileImage,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      college: college ?? this.college,
      rating: rating ?? this.rating,
      totalRides: totalRides ?? this.totalRides,
      verifiedBadges: verifiedBadges ?? this.verifiedBadges,
      createdAt: createdAt ?? this.createdAt,
      isDriver: isDriver ?? this.isDriver,
      totalRideOffered: totalRideOffered ?? this.totalRideOffered,
      totalRideTaken: totalRideTaken ?? this.totalRideTaken,
    );
  }
}
