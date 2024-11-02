class CompanyList {
  List<CompanyModel>? companyItems;

  CompanyList({this.companyItems});

  factory CompanyList.fromJson(Map<String, dynamic> json) {
    final companiesJson = json['data']['data'] as List<dynamic>?;

    return CompanyList(
      companyItems: companiesJson?.map((companyJson) {
        return CompanyModel.fromJson(companyJson);
      }).toList(),
    );
  }
}

class CompanyModel {
  final int companyId;
  final String name;
  final String? description; // Make description nullable
  final String address;
  final int maxPerStar;
  final String? avgRating;
  final int categoryId;
  final int companyStatus;
  final int status;
  final bool isBookmarked;
  final bool isSpiecial;
  final String logoPath; // Make logoPath nullable
  final List<String> avatars; // Make logoPath nullable

  CompanyModel({
    required this.companyId,
    required this.name,
    this.description, // Nullable
    required this.address,
    required this.maxPerStar,
    required this.avgRating,
    required this.categoryId,
    required this.companyStatus,
    required this.status,
    required this.isBookmarked,
    required this.isSpiecial,
    required this.logoPath, // Nullable
    required this.avatars, // Nullable
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      companyId: json['id'] ?? -1,
      name: json['name'] ?? '',
      description: json['description'],
      address: json['address'] ?? '',
      maxPerStar: (json['MaxPercStar'] == null || json['MaxPercStar'] == 0)
          ? 5
          : json['MaxPercStar'],
      avgRating: json['avg_rating'].toString() ?? '0.0',
      categoryId: json['category_id'] ?? 0,
      companyStatus: json['company_status'] ?? 2,
      status: json['status'] ?? 0,
      isBookmarked: json['is_bookmarked'] ?? false,
      isSpiecial: json['is_special_calc'] ?? false,
      logoPath: json['image'] ?? '',
      avatars: List<String>.from(json['avatars'] ?? []),
    );
  }
}
