import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/models/user_model.dart';

class OrderModel {
  final int orderId;
  final String status;
  final String? type;
  final ShipmentModel? shipment;
  final TripModel? trip;
  final UserModel? user ;

  OrderModel({
    required this.orderId,
    required this.status,
    this.type,
    this.shipment,
    this.trip,
    this.user,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['id'] ?? -1,
      status: json['status'] ?? '',
      type: json['type'] ?? '',
      shipment: json['shipment'] != null ? ShipmentModel.fromJson(json['shipment']) : null,
      trip: json['trip'] != null ? TripModel.fromJson(json['trip']) : null,
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }
}
