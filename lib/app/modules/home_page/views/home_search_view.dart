import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/core/components/others/category_component.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/category/controllers/category_controller.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/home_search_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';

class HomeSearchView extends StatelessWidget {
  final CompanyController companyController = Get.put(CompanyController());
  final CategoryController categoryController = Get.put(CategoryController());
  final CompanyDetailedController companyDetailedController =
      Get.put(CompanyDetailedController());

  @override
  Widget build(BuildContext context) {
    companyController.categoryId.value = 0;
    companyController.availableCompaniesBySearch.clear();
    companyController.searchController.clear(); // Set the categoryId
    companyController.fetchCompaniesBySearch();
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              ImagesConstants.background,
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              SizedBox(height: 60.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    iconSize: 30.w,
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                  placeHolderText(
                    text: StringAssetsConstants.searchPage,
                    fontSize: 30.sp,
                    fontFamily: FontsFamilyAssetsConstants.extraBold,
                  ),
                  SizedBox(width: 50.w),
                ],
              ),
              SizedBox(height: 20.h),
              // Search TextField
              CustomTextField(
                controller: companyController.searchController,
                onChanged: (value) {
                  companyController.fetchCompaniesByCategory();
                }, // Call the setSearchQuery method
                hintText: StringAssetsConstants.search,
                prefixIcon: SvgPicture.asset(
                  IconsConstatns.search,
                  color: MainColors.greyColor,
                ),
              ),
              SizedBox(height: 0.h),
              // Scrollable Content for search results
              Expanded(
  child: Obx(() {
    final searchQuery = companyController.searchController.text.trim();

    // Limit categories to 8 for both filtered and unfiltered cases
    var filteredCategories = searchQuery.isNotEmpty
        ? categoryController.availableCategories
            .where((category) => category.name
                .toLowerCase()
                .contains(searchQuery.toLowerCase()))
            .toList()
        : categoryController.availableCategories.toList();
    
    // Ensure we only take the first 8 categories
    filteredCategories = filteredCategories.take(8).toList();

    final filteredCompanies = companyController
        .availableCompaniesBySearch
        .where((company) => company.name
            .toLowerCase()
            .contains(searchQuery.toLowerCase()))
        .toList();

    // Show shimmer loading state if either categories or companies are loading
    if (companyController.onLoadingCompaniesByCategory.value ||
        companyController.onLoadingCompaniesBySearch.value) {
      return ListView.builder(
        itemCount: 4,
        itemBuilder: (context, index) => ShimmerCompanyComponent(),
      );
    }

    // Show empty state if no categories and companies are found
    if (filteredCategories.isEmpty && filteredCompanies.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info_outline, color: Colors.grey, size: 50.sp),
              SizedBox(height: 10.h),
              Text(
                StringAssetsConstants.noCompaniesInCategory,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontFamily: FontsFamilyAssetsConstants.bold,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                'Please try another category or check back later.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categories grid
          if (filteredCategories.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 0.h),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 0.w,
                  mainAxisSpacing: 40.h,
                  childAspectRatio: 0.9,
                ),
                itemCount: filteredCategories.length, // This will never exceed 8
                itemBuilder: (context, index) {
                  final category = filteredCategories[index];
                  return CategoryComponent(
                    svgAssetPath: category.image,
                    name: category.name,
                    categoryId: category.id,
                  );
                },
              ),
            ),

          // Display companies if there are any
          if (filteredCompanies.isNotEmpty)
            ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: filteredCompanies.length,
              itemBuilder: (context, index) {
                final company = filteredCompanies[index];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: CompanyComponent(
                    isSpeicial: company.isSpiecial,
                    companyStatus: company.companyStatus,
                    maxPerStar: company.maxPerStar,
                    CompanyId: company.companyId,
                    name: company.name,
                    location: company.address,
                    avatars: company.avatars,
                    rating: double.tryParse(company.avgRating!) != null
                        ? double.parse((double.tryParse(company.avgRating!)!).toStringAsFixed(1))
                        : 0.0,
                    imageUrl: company.logoPath,
                    width: MediaQuery.of(context).size.width,
                    height: 270.h,
                  ),
                );
              },
            ),

          // Display message if no companies match the search
          if (filteredCompanies.isEmpty && searchQuery.isNotEmpty)
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                StringAssetsConstants.noCompaniesMatchSearch,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp, color: Colors.grey),
              ),
            ),
        ],
      ),
    );
  }),
)

            ],
          ),
        ],
      ),
    );
  }
}
