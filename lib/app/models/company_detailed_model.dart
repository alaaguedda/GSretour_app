class CompanyDetailedList {
  final CompanyDetailedModel? companyDetailed;

  CompanyDetailedList({this.companyDetailed});

  factory CompanyDetailedList.fromJson(Map<String, dynamic> json) {
    return CompanyDetailedList(
      companyDetailed: CompanyDetailedModel.fromJson(json),
    );
  }
}

class CompanyDetailedModel {
  final int? companyId;
  final int? ownerId;
  final int? companyStatus;
  final String? name;
  final String? description;
  final String? address;
  final int? maxPerStar;
  final String? avgRating;
  final int? reviewCount;
  final int? categoryId;
  final String? logoPath;
  final List<String>? pictures;
  final List<ReviewModel>? userReviews;
  final StarCounts? starCounts;
  final String? facebookUsername;
  final String? instagramUsername;
  final String? mobile;
  final String? domain;
  final bool? isBookmarked;

  CompanyDetailedModel({
    this.companyId,
    this.ownerId,
    this.companyStatus,
    this.name,
    this.description,
    this.address,
    this.maxPerStar,
    this.avgRating,
    this.reviewCount,
    this.categoryId,
    this.logoPath,
    this.pictures,
    this.userReviews,
    this.starCounts,
    this.facebookUsername,
    this.instagramUsername,
    this.mobile,
    this.domain,
    this.isBookmarked,
  });

  factory CompanyDetailedModel.fromJson(Map<String, dynamic> json) {
    return CompanyDetailedModel(
      companyId: json['company']?['id'] ?? -1,
      ownerId: json['company']?['user_id'] ?? -1,
      companyStatus: json['company']?['company_status'] ?? 1,
      name: json['company']?['name'] ?? '',
      description: json['company']?['description'] ?? '',
      address: json['company']?['address'] ?? '',
      maxPerStar: json['MaxPerStar'] ?? 1,
      avgRating: json['average_rating']?.toString() ?? '0.0',
      reviewCount: json['total_reviews'] ?? 0,
      categoryId: json['company']?['category_id'] ?? 0,
      logoPath: json['company']?['image'] ?? '',
      pictures: (json['company']?['pictures'] as List<dynamic>?)
              ?.map((pictureJson) => pictureJson['image_path'] as String)
              .toList() ??
          [],
      userReviews: (json['user_reviews'] as List<dynamic>?)
              ?.map((reviewJson) => ReviewModel.fromJson(reviewJson))
              .toList() ??
          [],
      starCounts: json['star_counts'] != null
          ? StarCounts.fromJson(json['star_counts'])
          : null,
      facebookUsername: json['company']?['facebook_username'] ?? '',
      instagramUsername: json['company']?['instagram_username'] ?? '',
      mobile: json['company']?['mobile'] ?? '',
      domain: json['company']?['domain'] ?? '',
      isBookmarked: json['company']?['is_bookmarked'] ?? false,
    );
  }
}

class ReviewModelList {
  final List<ReviewModel> reviewsItems;

  ReviewModelList({required this.reviewsItems});

  factory ReviewModelList.fromJson(List<dynamic> jsonList) {
    return ReviewModelList(
      reviewsItems: jsonList.map((json) => ReviewModel.fromJson(json)).toList(),
    );
  }
}

class ReviewModel {
  final int? id;
  final int? userId;
  final int? companyId;
  final int? rating;
  final String? review;
  final String? reply;
  final String? createdAt;
  final UserModel? user;
  final List<String>? pictures;

  ReviewModel({
    this.id,
    this.userId,
    this.companyId,
    this.rating,
    this.review,
    this.reply,
    this.createdAt,
    this.user,
    this.pictures,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] ?? -1,
      userId: json['user_id'] ?? -1,
      companyId: json['company_id'] ?? -1,
      rating: json['rating'] ?? 0,
      review: json['review'] ?? '',
      reply: json['reply'] != null ? json['reply'] : null,
      createdAt: json['created_at'] ?? '',
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      pictures: (json['pictures'] as List<dynamic>?)
              ?.map((pictureJson) => pictureJson['image_path'] as String)
              .toList() ??
          [],
    );
  }
}

class ReplyModel {
  final int? id;
  final int? reviewId;
  final int? companyId;
  final String? reply;
  final String? date;
  final String? createdAt;
  final String? updatedAt;

  ReplyModel({
    this.id,
    this.reviewId,
    this.companyId,
    this.reply,
    this.date,
    this.createdAt,
    this.updatedAt,
  });

  factory ReplyModel.fromJson(Map<String, dynamic> json) {
    return ReplyModel(
      id: json['id'] ?? -1,
      reviewId: json['review_id'] ?? -1,
      companyId: json['company_id'] ?? -1,
      reply: json['reply'] ?? '',
      date: json['date'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}

class UserModel {
  final int id;
  final String username;
  final String image;

  UserModel({
    required this.id,
    required this.username,
    required this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? -1,
      username: json['username'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class StarCounts {
  final int oneStar;
  final int twoStar;
  final int threeStar;
  final int fourStar;
  final int fiveStar;

  StarCounts({
    required this.oneStar,
    required this.twoStar,
    required this.threeStar,
    required this.fourStar,
    required this.fiveStar,
  });

  factory StarCounts.fromJson(Map<String, dynamic> json) {
    return StarCounts(
      oneStar: json['1_star'] ?? 0,
      twoStar: json['2_star'] ?? 0,
      threeStar: json['3_star'] ?? 0,
      fourStar: json['4_star'] ?? 0,
      fiveStar: json['5_star'] ?? 0,
    );
  }
}
