import 'package:intl/intl.dart';
import 'package:raynaa_app/app/models/trip_model.dart';

class ShipmentModel {
  final int shipmentId;
  final int renterId;
  final String truckType;
  final String shipmentType;
  final String startingWilaya;
  final String arrivalWilaya;
  final int startingWilayaId;
  final int arrivalWilayaId;
  final double startingPointLongitude;
  final double startingPointLatitude;
  final double arrivalPointLongitude;
  final double arrivalPointLatitude;
  final double price;
  final double distance;
  final double weight;
  final int waitingHours;
  final String waitingDuration; // New field
  final DateTime shippingDate;
  final String shippingDateOnly;
  final String shippingTimeOnly;
  final bool? bookmarked;
  final bool? isOrdered;
  final int truckTypeId;
  final int shipmentTypeId;
  final String status;
  final TripModel? trip;
  final RenterModel? renter;
  final DateTime createdAt; // New field

  ShipmentModel({
    required this.shipmentId,
    required this.renterId,
    required this.truckType,
    required this.shipmentType,
    required this.startingWilaya,
    required this.arrivalWilaya,
    required this.startingWilayaId,
    required this.arrivalWilayaId,
    required this.startingPointLongitude,
    required this.startingPointLatitude,
    required this.arrivalPointLongitude,
    required this.arrivalPointLatitude,
    this.bookmarked,
    this.isOrdered,
    required this.price,
    required this.distance,
    required this.weight,
    required this.waitingHours,
    required this.waitingDuration, // New field
    required this.shippingDate,
    required this.truckTypeId,
    required this.shipmentTypeId,
    required this.status,
    required this.trip,
    this.renter,
    required this.createdAt, // New field
  })  : shippingDateOnly = DateFormat('yyyy-MM-dd').format(shippingDate),
        shippingTimeOnly = DateFormat('HH:mm:ss').format(shippingDate);

  factory ShipmentModel.fromJson(Map<String, dynamic> json) {
    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is num) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    DateTime parseDate(dynamic value) {
      if (value == null || value.toString().isEmpty) {
        return DateTime(1970, 1, 1);
      }
      return DateTime.tryParse(value.toString()) ?? DateTime(1970, 1, 1);
    }

    return ShipmentModel(
      shipmentId: json['id'] ?? -1,
      renterId: json['renter_id'] ?? -1,
      truckType: json['truck_type'] ?? '',
      shipmentType: json['shipment_type'] ?? '',
      startingWilaya: json['starting_wilaya'] ?? '',
      arrivalWilaya: json['arrival_wilaya'] ?? '',
      startingWilayaId: json['starting_wilaya_id'] ?? 0,
      arrivalWilayaId: json['arrival_wilaya_id'] ?? 0,
      bookmarked: json['is_favored'] ?? false,
      isOrdered: json['is_ordered'] ?? false,
      startingPointLongitude: parseDouble(json['starting_point_longitude']),
      startingPointLatitude: parseDouble(json['starting_point_latitude']),
      arrivalPointLongitude: parseDouble(json['arrival_point_longitude']),
      arrivalPointLatitude: parseDouble(json['arrival_point_latitude']),
      price: parseDouble(json['price']),
      distance: parseDouble(json['distance']),
      weight: parseDouble(json['weight']),
      waitingHours: parseInt(json['waiting_hours']),
      waitingDuration: json['waiting_duration'] ?? '', // New field
      shippingDate: parseDate(json['shipping_date']),
      truckTypeId: json['truck_type_id'] ?? 0,
      shipmentTypeId: json['shipment_type_id'] ?? 0,
      status: json['status'] ?? '',
      trip: json['trip'] != null ? TripModel.fromJson(json['trip']) : null,
      renter: json['renter'] != null ? RenterModel.fromJson(json['renter']) : null,

      createdAt: parseDate(json['created_at']), // New field
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': shipmentId,
      'renter_id': renterId,
      'truck_type': truckType,
      'shipment_type': shipmentType,
      'starting_wilaya': startingWilaya,
      'arrival_wilaya': arrivalWilaya,
      'starting_wilaya_id': startingWilayaId,
      'arrival_wilaya_id': arrivalWilayaId,
      'starting_point_longitude': startingPointLongitude,
      'starting_point_latitude': startingPointLatitude,
      'arrival_point_longitude': arrivalPointLongitude,
      'arrival_point_latitude': arrivalPointLatitude,
      'price': price.toStringAsFixed(2),
      'distance': distance.toStringAsFixed(2),
      'weight': weight.toStringAsFixed(2),
      'waiting_hours': waitingHours,
      'waiting_duration': waitingDuration, // New field
      'shipping_date': shippingDate.toIso8601String(),
      'truck_type_id': truckTypeId,
      'shipment_type_id': shipmentTypeId,
      'status': status,
      'created_at': createdAt.toIso8601String(), // New field
    };
  }

  // Helper methods to format date and time
  String get formattedDate => DateFormat('yyyy-MM-dd').format(shippingDate);
  String get formattedTime => DateFormat('HH:mm:ss').format(shippingDate);
}



class RenterModel {
  final int id;
  final String? name;
  final String? phone;
  final String? image;

  RenterModel({
    required this.id,
    this.name,
    this.phone,
    this.image,
  });

  // Factory constructor to create a Renter from JSON
  factory RenterModel.fromJson(Map<String, dynamic> json) {
    return RenterModel(
      id: json['id'] ?? -1, // Default to 0 if 'id' is null
      name: json['name'] ?? null, // 'name' can be null
      phone: json['phone'] ?? null, // 'phone' can be null
      image: json['image'] ?? null, // 'image' can be null
    );
  }

  // Method to convert Renter to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'image': image,
    };
  }
}


class ShipmentTypeModel {
  final int id;
  final String name;

  ShipmentTypeModel({
    required this.id,
    required this.name,
  });

  factory ShipmentTypeModel.fromJson(Map<String, dynamic> json) {
    return ShipmentTypeModel(
      id: json['id'],
      name: json['name'],
    );
  }
}
