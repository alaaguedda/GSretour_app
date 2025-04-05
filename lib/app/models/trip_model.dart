import 'package:intl/intl.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/truck_model.dart';

class TripModel {
  final int tripId;
  final int? driverId;
  final String TruckTypeName;
  final String SubcategoryName;
  final String startingWilaya;
  final String arrivalWilaya;
  final int startingWilayaId;
  final int arrivalWilayaId;
  final double startingPointLongitude;
  final double startingPointLatitude;
  final double arrivalPointLongitude;
  final double arrivalPointLatitude;
  final bool isBookmarked;
  final bool? isOrdered;
  final TruckModel? truck;
  final double distance;
  final String status;
  final String startsAt;
  final String createdAt;
  final DriverModel? driver;
  final List<TripHistoryModel> history;
  final List<ShipmentModel> shipments;
  final int? ordersCount;

  final String startAtDate;
  final String startAtTime;

  TripModel({
    required this.tripId,
    required this.TruckTypeName,
    required this.SubcategoryName,
    required this.startingWilaya,
    required this.arrivalWilaya,
    required this.startingWilayaId,
    required this.arrivalWilayaId,
    required this.startingPointLongitude,
    required this.startingPointLatitude,
    required this.arrivalPointLongitude,
    required this.arrivalPointLatitude,
    required this.isBookmarked,
    this.isOrdered,
    this.driverId,
    this.truck,
    this.ordersCount,
    required this.status,
    required this.distance,
    required this.startsAt,
    required this.createdAt,
    this.driver,
    required this.history,
    required this.shipments,
  })  : startAtDate = _formatDate(startsAt, 'yyyy-MM-dd'),
        startAtTime = _formatDate(startsAt, 'HH:mm:ss');

  factory TripModel.fromJson(Map<String, dynamic> json) {
    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return TripModel(
      tripId: json['id'] ?? -1,
      TruckTypeName: json["truck_type"] ?? '',
      SubcategoryName: json["subcategory"] ?? '',
      startingWilaya: json['starting_wilaya'] ?? '',
      arrivalWilaya: json['arrival_wilaya'] ?? '',
      startingWilayaId: json['starting_wilaya_id'] ?? 0,
      arrivalWilayaId: json['arrival_wilaya_id'] ?? 0,
      isBookmarked: json['is_favored'] ?? false,
      isOrdered: json['is_ordered'] ?? false,
      startingPointLongitude: parseDouble(json['starting_point_longitude']),
      startingPointLatitude: parseDouble(json['starting_point_latitude']),
      arrivalPointLongitude: parseDouble(json['arrival_point_longitude']),
      arrivalPointLatitude: parseDouble(json['arrival_point_latitude']),
      truck: json['truck'] != null ? TruckModel.fromJson(json['truck']) : null,
      status: json['status'] ?? '',
      ordersCount: json['orders_count'] ?? 0,
      distance: parseDouble(json['distance']),
      startsAt: json['starts_at'] ?? '',
      createdAt: json['created_at'] ?? '',
      driverId: json['driver_id'] ?? -1,
      driver:
          json['driver'] != null ? DriverModel.fromJson(json['driver']) : null,
      history: (json['history'] as List?)
              ?.map((item) => TripHistoryModel.fromJson(item))
              .toList() ??
          [],
      shipments: (json['shipments'] as List?)
              ?.map((item) => ShipmentModel.fromJson(item))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'starting_wilaya_id': startingWilayaId,
      'arrival_wilaya_id': arrivalWilayaId,
      'starting_point_longitude': startingPointLongitude,
      'starting_point_latitude': startingPointLatitude,
      'arrival_point_longitude': arrivalPointLongitude,
      'arrival_point_latitude': arrivalPointLatitude,
      'distance': distance,
      'starts_at': startsAt,
      'created_at': createdAt,
      'driver': driver?.toJson(),
      'history': history.map((e) => e.toJson()).toList(),
      'shipments': shipments.map((e) => e.toJson()).toList(),
    };
  }

  /// ✅ Helper function to parse and format dates
  static String _formatDate(String dateString, String format) {
    if (dateString.isEmpty) return ''; // Prevents crashing on empty dates
    try {
      DateTime parsedDate;
      if (dateString.contains('T')) {
        // ISO 8601 format
        parsedDate = DateTime.parse(dateString);
      } else {
        // Custom format: "yyyy-MM-dd HH:mm:ss"
        parsedDate = DateFormat("yyyy-MM-dd HH:mm:ss").parse(dateString);
      }
      return DateFormat(format).format(parsedDate);
    } catch (_) {
      return ''; // If parsing fails, return an empty string
    }
  }
}

class DriverModel {
  final int id;
  final double? rating;
  final String name;
  final String phone;
  final String? image;
  final String? distance;

  DriverModel({
    required this.id,
    required this.name,
    required this.phone,
    this.rating,
    this.image,
    this.distance,
  });

  factory DriverModel.fromJson(Map<String, dynamic> json) {
    return DriverModel(
      id: json['id'] ?? -1,
      rating: (json['rating'] as num?)?.toDouble(),
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      image: json['image'],
      distance: json['distance'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'image': image,
    };
  }
}

class TripHistoryModel {
  final String name;
  final String createdAt;

  TripHistoryModel({
    required this.name,
    required this.createdAt,
  });

  factory TripHistoryModel.fromJson(Map<String, dynamic> json) {
    return TripHistoryModel(
      name: json['name'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'created_at': createdAt,
    };
  }
}
