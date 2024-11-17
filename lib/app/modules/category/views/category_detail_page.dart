import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/home_page/company_data.dart';
import 'package:raynaa_app/app/modules/home_page/company_model_fake.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/search_controller.dart';

class CategoryDetailPage extends StatelessWidget {
  final String categoryName;
  final int categoryId;
  final CompanyController companyController = Get.put(CompanyController());
  final CompanyDetailedController companyDetailedController =
      Get.put(CompanyDetailedController());

  CategoryDetailPage({
    Key? key,
    required this.categoryName,
    required this.categoryId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    companyController.categoryId.value = categoryId; // Set the categoryId
companyController.searchController.clear();
    // Use an initState equivalent in GetX to load data on page load
   
      WidgetsBinding.instance.addPostFrameCallback((_) {
    Future.microtask(() => companyController.fetchCompaniesByCategory());
  }); // Fetch companies based on category
    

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
              SizedBox(height: 70.h),
              Container(
                height: 70.h,
                color: Colors.transparent, // Background color
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(onPressed: (){Get.back();}, icon: Icon(Icons.arrow_back)),
                      Text(
                        categoryName,
                        style: TextStyle(
                          fontSize: 25.sp,
                          fontFamily: FontsFamilyAssetsConstants.extraBold,
                          color: Colors.black,
                        ),
                      ),
                      Container(
                        height: 50.h,
                        width: 50.w,
                      ),
                    ],
                  ),
                ),
              ),
              CustomTextField(
                controller: companyController.searchController,
                onChanged: (value) {
                  companyController.fetchCompaniesByCategory();
                },
                hintText: StringAssetsConstants.search,
                prefixIcon: SvgPicture.asset(
                  IconsConstatns.search,
                  color: MainColors.greyColor,
                ),
              ),
              Expanded(
                child: Obx(() {
                  // Check for loading state and display shimmer or empty state
                  if (companyController.onLoadingCompaniesByCategory.value) {
                    return ListView.builder(
                      itemCount: 4, // Display 4 shimmer components
                      itemBuilder: (context, index) {
                        return ShimmerCompanyComponent();
                      },
                    );
                  }

                  if (!companyController.onLoadingCompaniesByCategory.value &&
                      companyController.availableCompaniesBycategory.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: Colors.grey,
                              size: 50.sp,
                            ),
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
                              StringAssetsConstants.tryAnotherCategory,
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

                  final filteredCompanies = companyController.availableCompaniesBycategory;

                  return ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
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
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
