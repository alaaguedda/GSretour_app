import 'package:intl/intl.dart';
import 'package:raynaa_app/app/models/truck_model.dart';

class ShipmentModel {
  final String shipmentId;
  final String startingWilaya;
  final String arrivalWilaya;
  final int startingWilayaId;
  final int arrivalWilayaId;
  final double startingPointLongitude;
  final double startingPointLatitude;
  final double arrivalPointLongitude;
  final double arrivalPointLatitude;
  final TruckModel truck;
  final double distance;
  final String startsAt;
  final String startAtDate;
  final String startAtTime;
  final int truckTypeId; // New field
  final int shipmentTypeId; // New field

  ShipmentModel({
    required this.shipmentId,
    required this.startingWilaya,
    required this.arrivalWilaya,
    required this.startingWilayaId,
    required this.arrivalWilayaId,
    required this.startingPointLongitude,
    required this.startingPointLatitude,
    required this.arrivalPointLongitude,
    required this.arrivalPointLatitude,
    required this.truck,
    required this.distance,
    required this.startsAt,
    required this.truckTypeId, // New field
    required this.shipmentTypeId, // New field
  })  : startAtDate = DateFormat('yyyy-MM-dd').format(DateTime.parse(startsAt)),
        startAtTime = DateFormat('HH:mm:ss').format(DateTime.parse(startsAt));

  factory ShipmentModel.fromJson(Map<String, dynamic> json) {
    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return ShipmentModel(
      shipmentId: json['id'] ?? '',
      startingWilaya: json['starting_wilaya'] ?? '',
      arrivalWilaya: json['arrival_wilaya'] ?? '',
      startingWilayaId: json['starting_wilaya_id'] ?? 0,
      arrivalWilayaId: json['arrival_wilaya_id'] ?? 0,
      startingPointLongitude: parseDouble(json['starting_point_longitude']),
      startingPointLatitude: parseDouble(json['starting_point_latitude']),
      arrivalPointLongitude: parseDouble(json['arrival_point_longitude']),
      arrivalPointLatitude: parseDouble(json['arrival_point_latitude']),
      truck: TruckModel.fromJson(json['truck']),
      distance: parseDouble(json['distance']),
      startsAt: json['starts_at'] ?? '',
      truckTypeId: json['truck_type_id'] ?? 0, // New field
      shipmentTypeId: json['shipment_type_id'] ?? 0, // New field
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': shipmentId,
      'starting_wilaya': startingWilaya,
      'arrival_wilaya': arrivalWilaya,
      'starting_wilaya_id': startingWilayaId,
      'arrival_wilaya_id': arrivalWilayaId,
      'starting_point_longitude': startingPointLongitude,
      'starting_point_latitude': startingPointLatitude,
      'arrival_point_longitude': arrivalPointLongitude,
      'arrival_point_latitude': arrivalPointLatitude,
      'truck': truck.toJson(),
      'distance': distance,
      'starts_at': startsAt,
      'truck_type_id': truckTypeId, // New field
      'shipment_type_id': shipmentTypeId, // New field
    };
  }
}