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
  final String? description;
  final String address;
  final int maxPerStar;
  final String? avgRating;
  final int categoryId;
  final int companyStatus;
  final int status;
  final bool isBookmarked;
  final bool isSpiecial;
  final String logoPath;
  final List<String> avatars;

  CompanyModel({
    required this.companyId,
    required this.name,
    this.description,
    required this.address,
    required this.maxPerStar,
    this.avgRating,
    required this.categoryId,
    required this.companyStatus,
    required this.status,
    required this.isBookmarked,
    required this.isSpiecial,
    required this.logoPath,
    required this.avatars,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      companyId: json['id'] ?? -1,
      name: json['name'] ?? '',
      description: json['description'],
      address: json['address'] ?? '',
      maxPerStar: (json['MaxPercStar'] == null || json['MaxPercStar'] == 0)
          ? 2
          : json['MaxPercStar'],
      avgRating: json['avg_rating']?.toString() ?? '0.0',
      categoryId: json['category_id'] ?? 0,
      companyStatus: json['company_status'] ?? 2,
      status: json['status'] ?? 0,
      isBookmarked: json['is_bookmarked'] ?? false,
      isSpiecial: json['is_special_calc'] ?? false,
      logoPath: json['image'] ?? '',
      avatars: List<String>.from(json['avatars'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = companyId;
    data['name'] = name;
    data['description'] = description;
    data['address'] = address;
    data['MaxPercStar'] = maxPerStar;
    data['avg_rating'] = avgRating;
    data['category_id'] = categoryId;
    data['company_status'] = companyStatus;
    data['status'] = status;
    data['is_bookmarked'] = isBookmarked;
    data['is_special_calc'] = isSpiecial;
    data['image'] = logoPath;
    data['avatars'] = avatars;
    return data;
  }
}
