class BookmarkedCompanyList {
  List<BookmarkedCompanyModel>? companyItems;

  BookmarkedCompanyList({this.companyItems});

  factory BookmarkedCompanyList.fromJson(Map<String, dynamic> json) {
    final companiesJson = json['0'] as List<dynamic>?;

    return BookmarkedCompanyList(
      companyItems: companiesJson?.map((companyJson) {
        // Extract the 'company' object from each item
        return BookmarkedCompanyModel.fromJson(companyJson['company']);
      }).toList(),
    );
  }
}

class BookmarkedCompanyModel {
  final int companyId;
  final String name;
  final String? description; // Make description nullable
  final String address;
  final int maxPerStar; // Use this if you want to specify max per star
  final String? avgRating;
  final int categoryId;
  final int status;
  final String logoPath; // Make logoPath nullable
  final List<String> avatars; // Use avatars from the pictures array

  BookmarkedCompanyModel({
    required this.companyId,
    required this.name,
    this.description, // Nullable
    required this.address,
    required this.maxPerStar,
    required this.avgRating,
    required this.categoryId,
    required this.status,
    required this.logoPath, // Nullable
    required this.avatars, // Nullable
  });

  factory BookmarkedCompanyModel.fromJson(Map<String, dynamic> json) {
    return BookmarkedCompanyModel(
      companyId: json['id'] ?? -1,
      name: json['name'] ?? '',
      description: json['description'],
      address: json['address'] ?? '',
      maxPerStar: 5, // Adjust as needed; consider updating this from the API if available
      avgRating: json['avg_rating']?.toString() ?? '0.0',
      categoryId: json['category_id'] ?? 0,
      status: json['status'] ?? 0,
      logoPath: json['image'] ?? '',
      avatars: List<String>.from(json['pictures'] ?? []), // Use pictures as avatars
    );
  }
}
