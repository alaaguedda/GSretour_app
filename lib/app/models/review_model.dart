
import 'package:raynaa_app/app/models/user_model.dart';

class ReviewModel {
  final int id;
  final int tripId;
  final double rating;
  final String note;
  final UserModel user;

  ReviewModel({
    required this.id,
    required this.tripId,
    required this.rating,
    required this.note,
    required this.user,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
  return ReviewModel(
    id: json['id'],
    tripId: json['trip_id'],
    rating: (json['rating'] as num).toDouble(), // ✅ Convert int to double safely
    note: json['note'],
    user: UserModel.fromJson(json['user']), // ✅ Fix user parsing
  );
}
}