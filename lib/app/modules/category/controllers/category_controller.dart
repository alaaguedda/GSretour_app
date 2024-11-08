import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/models/category_model.dart';
import 'package:raynaa_app/app/providers/categories_provider.dart';

class CategoryState {
  static bool hasFetchedCategories = false; // Static state
}

class CategoryController extends GetxController {
  RxBool isLoadingCategories = false.obs;
  RxList<CategoryModel> availableCategories = <CategoryModel>[].obs;

  @override
  void onInit() {
    if (!CategoryState.hasFetchedCategories) {
      fetchCategories(); // Fetch categories on initialization
    }
    super.onInit();
  }

  RxList<CategoryModel> localCategoryForSearch = <CategoryModel>[].obs;

// Update this function to filter local categories
  void filterLocalCategories(String searchInput) {
    localCategoryForSearch.value = availableCategories
        .where((category) =>
            category.name.toLowerCase().contains(searchInput.toLowerCase()))
        .toList();
  }

  void fetchCategories() async {
    isLoadingCategories(true);
    try {
      CategoryList? fetchedCategoryList =
          await CategoryProvider().fetchCategoryList(
        onLoading: () => isLoadingCategories(true),
        onFinal: () => isLoadingCategories(false),
      );
      if (fetchedCategoryList != null &&
          fetchedCategoryList.categoryItems != null) {
        availableCategories.assignAll(fetchedCategoryList.categoryItems!);
        CategoryState.hasFetchedCategories =
            true; // Set flag to true after fetching
      } else {
        print(StringAssetsConstants.noCompaniesAvailable);
      }
    } catch (error) {
      print('Error fetching categories: $error');
    } finally {
      isLoadingCategories(false);
    }
  }
}
