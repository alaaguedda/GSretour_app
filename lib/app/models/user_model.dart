import 'package:raynaa_app/app/models/truck_model.dart';

class UserModel {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String? image;
  final String? idCard;
  final String? idCardSelfie;
  final String role;
  final String status;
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
    required this.role,
    required this.status,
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
      role: json['role'],
      status: json['status'],
      deviceToken: json['device_token'],
      truck: json['truck'] != null ? TruckModel.fromJson(json['truck']) : null,
    );
  }
}

class AuthResponse {
  final int status;
  final String message;
  final String token;
  final UserModel user;

  AuthResponse({
    required this.status,
    required this.message,
    required this.token,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      status: json['status'],
      message: json['message'],
      token: json['data']['token'],
      user: UserModel.fromJson(json['data']['user']),
    );
  }
}
