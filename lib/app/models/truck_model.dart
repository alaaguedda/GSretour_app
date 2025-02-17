class TruckModel {
  final int id;
  final int truckTypeId;
  final int subcategoryId;
  final int categoryId;
  final String serialNumber;
  final String? grayCard;
  final String? drivingLicense;
  final String? insuranceCertificate;
  final String insuranceExpiryDate;
  final String? inspectionCertificate;
  final String nextInspectionDate;
  final int affiliatedWithAgency;
  final String? agencyDocument;
  final List<String> images;

  TruckModel({
    required this.id,
    required this.truckTypeId,
    required this.subcategoryId,
    required this.categoryId,
    required this.serialNumber,
    this.grayCard,
    this.drivingLicense,
    this.insuranceCertificate,
    required this.insuranceExpiryDate,
    this.inspectionCertificate,
    required this.nextInspectionDate,
    required this.affiliatedWithAgency,
    this.agencyDocument,
    required this.images,
  });

  factory TruckModel.fromJson(Map<String, dynamic> json) {
    return TruckModel(
      id: json['id'],
      truckTypeId: json['truck_type_id'],
      subcategoryId: json['subcategory_id'],
      categoryId: json['category_id'],
      serialNumber: json['serial_number'],
      grayCard: json['gray_card'],
      drivingLicense: json['driving_license'],
      insuranceCertificate: json['insurance_certificate'],
      insuranceExpiryDate: json['insurance_expiry_date'],
      inspectionCertificate: json['inspection_certificate'],
      nextInspectionDate: json['next_inspection_date'],
      affiliatedWithAgency: json['affiliated_with_agency'],
      agencyDocument: json['agency_document'],
      images: List<String>.from(json['images']),
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['truck_type_id'] = truckTypeId;
    data['subcategory_id'] = subcategoryId;
    data['category_id'] = categoryId;
    data['serial_number'] = serialNumber;
    data['gray_card'] = grayCard;
    data['driving_license'] = drivingLicense;
    data['insurance_certificate'] = insuranceCertificate;
    data['insurance_expiry_date'] = insuranceExpiryDate;
    data['inspection_certificate'] = inspectionCertificate;
    data['next_inspection_date'] = nextInspectionDate;
    data['affiliated_with_agency'] = affiliatedWithAgency;
    data['agency_document'] = agencyDocument;
    data['images'] = images;
    return data;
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

  SubcategoryModel({required this.id, required this.categoryId, required this.name, this.image});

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

  TruckTypeModel({
    required this.id,
    required this.categoryId,
    required this.subcategoryId,
    required this.name,
    this.weight,
    this.capacity,
  });

  factory TruckTypeModel.fromJson(Map<String, dynamic> json) {
    return TruckTypeModel(
      id: json['id'],
      categoryId: json['category_id'],
      subcategoryId: json['subcategory_id'],
      name: json['name'],
      weight: json['weight'],
      capacity: json['capacity'],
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
