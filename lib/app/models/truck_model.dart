import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';

class TruckModel {
  final int id;
  final String? truckType;
  final int truckTypeId;
  final int subcategoryId;
  final int categoryId;
  final String? serialNumber; // Changed to nullable
  final String? grayCard;
  final String? drivingLicense;
  final String? insuranceCertificate;
  final String? insuranceExpiryDate;
  final String? inspectionCertificate;
  final String? nextInspectionDate;
  final int? affiliatedWithAgency; // Changed to nullable
  final String? agencyDocument;
  final List<String> images;

  TruckModel({
    required this.id,
    this.truckType,
    required this.truckTypeId,
    required this.subcategoryId,
    required this.categoryId,
    this.serialNumber, // Nullable now
    this.grayCard,
    this.drivingLicense,
    this.insuranceCertificate,
    this.insuranceExpiryDate,
    this.inspectionCertificate,
    this.nextInspectionDate,
    this.affiliatedWithAgency, // Nullable now
    this.agencyDocument,
    required this.images,
  });

  factory TruckModel.fromJson(Map<String, dynamic> json) {
    return TruckModel(
      id: json['id'] ?? 0,
      truckType: json['truck_type'] ?? StringAssetsConstants.unknown,
      truckTypeId: json['truck_type_id'] ?? 0,
      subcategoryId: json['subcategory_id'] ?? 0,
      categoryId: json['category_id'] ?? 0,
      serialNumber: json['serial_number'] ?? StringAssetsConstants.unknown,
      grayCard: json['gray_card'],
      drivingLicense: json['driving_license'],
      insuranceCertificate: json['insurance_certificate'],
      insuranceExpiryDate: json['insurance_expiry_date'],
      inspectionCertificate: json['inspection_certificate'],
      nextInspectionDate: json['next_inspection_date'],
      affiliatedWithAgency: json['affiliated_with_agency'] != null
          ? json['affiliated_with_agency'] as int
          : null,
      agencyDocument: json['agency_document'],
      images: json['images'] != null && json['images'] is List
          ? List<String>.from(json['images'])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'truck_type_id': truckTypeId,
      'subcategory_id': subcategoryId,
      'category_id': categoryId,
      'serial_number': serialNumber,
      'gray_card': grayCard,
      'driving_license': drivingLicense,
      'insurance_certificate': insuranceCertificate,
      'insurance_expiry_date': insuranceExpiryDate,
      'inspection_certificate': inspectionCertificate,
      'next_inspection_date': nextInspectionDate,
      'affiliated_with_agency': affiliatedWithAgency,
      'agency_document': agencyDocument,
      'images': images,
    };
  }
}

class CategoryModel {
  final int id;
  final String name;
  final String? image;

  CategoryModel({required this.id, required this.name, this.image});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
    };
  }
}

class SubcategoryModel {
  final int id;
  final int categoryId;
  final String name;
  final String? image;

  SubcategoryModel({
    required this.id,
    required this.categoryId,
    required this.name,
    this.image,
  });

  factory SubcategoryModel.fromJson(Map<String, dynamic> json) {
    return SubcategoryModel(
      id: json['id'],
      categoryId: json['category_id'],
      name: json['name'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category_id': categoryId,
      'name': name,
      'image': image,
    };
  }
}

class TruckTypeModel {
  final int id;
  final int categoryId;
  final int subcategoryId;
  final String name;
  final String? weight;
  final String? capacity;
  final String? image;

  TruckTypeModel({
    required this.id,
    required this.categoryId,
    required this.subcategoryId,
    required this.name,
    this.weight,
    this.capacity,
    this.image,
  });

  factory TruckTypeModel.fromJson(Map<String, dynamic> json) {
    return TruckTypeModel(
      id: json['id'],
      categoryId: json['category_id'],
      subcategoryId: json['subcategory_id'],
      name: json['name'],
      weight: json['weight'],
      capacity: json['capacity'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category_id': categoryId,
      'subcategory_id': subcategoryId,
      'name': name,
      'weight': weight,
      'capacity': capacity,
    };
  }
}
