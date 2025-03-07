import 'package:intl/intl.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/models/truck_model.dart';

class OrderModel {
  final int orderId;
  final String status;
  final ShipmentModel? shipment;
  final TripModel? trip;

  OrderModel({
    required this.orderId,
    required this.status,
    this.shipment,
    this.trip,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['id'] ?? -1,
      status: json['status'] ?? '',
      shipment: ShipmentModel.fromJson(json['shipment']),
      trip: TripModel.fromJson(json['trip']),
    );
  }
}
