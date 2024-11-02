class CategoryList {
  List<CategoryModel>? categoryItems;

  CategoryList({this.categoryItems});

  CategoryList.fromJson(List<dynamic> jsonList) {
    categoryItems = jsonList.map((json) => CategoryModel.fromJson(json)).toList();
  }
}

class CategoryModel {
  final int id;
  final String name;
  final String image;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
  });

  // Factory method to map the JSON response to CategoryModel
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
    );
  }
}
