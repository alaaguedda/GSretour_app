import 'package:raynaa_app/app/models/truck_model.dart';

class UserModel {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String? image;
  final String? idCard;
  final String? idCardSelfie;
  final String? role; // Change to nullable
  final String? status; // Change to nullable
  final String? deviceToken;
  final TruckModel? truck;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.image,
    this.idCard,
    this.idCardSelfie,
    this.role,  // No `required` anymore
    this.status, // No `required` anymore
    this.deviceToken,
    this.truck,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      image: json['image'],
      idCard: json['id_card'],
      idCardSelfie: json['id_card_selfie'],
      role: json['role'], // No forceful conversion
      status: json['status'],
      deviceToken: json['device_token'],
      truck: json['truck'] != null ? TruckModel.fromJson(json['truck']) : null,
    );
  }
}
