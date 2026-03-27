import 'package:cloud_firestore/cloud_firestore.dart';

class RatingModel {
  final String id;
  final String rideId;
  final String ratedById;
  final String ratedUserId;
  final double rating;
  final String comment;
  final List<String> tags;
  final DateTime createdAt;

  RatingModel({
    required this.id,
    required this.rideId,
    required this.ratedById,
    required this.ratedUserId,
    required this.rating,
    required this.comment,
    required this.tags,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'rideId': rideId,
      'ratedById': ratedById,
      'ratedUserId': ratedUserId,
      'rating': rating,
      'comment': comment,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      id: json['id'] ?? '',
      rideId: json['rideId'] ?? '',
      ratedById: json['ratedById'] ?? '',
      ratedUserId: json['ratedUserId'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      comment: json['comment'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  factory RatingModel.fromFirestore(DocumentSnapshot doc) {
    return RatingModel.fromJson({...doc.data() as Map, 'id': doc.id});
  }

  RatingModel copyWith({
    String? id,
    String? rideId,
    String? ratedById,
    String? ratedUserId,
    double? rating,
    String? comment,
    List<String>? tags,
    DateTime? createdAt,
  }) {
    return RatingModel(
      id: id ?? this.id,
      rideId: rideId ?? this.rideId,
      ratedById: ratedById ?? this.ratedById,
      ratedUserId: ratedUserId ?? this.ratedUserId,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
