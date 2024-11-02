import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/home_search_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';

class HomeSearchView extends StatelessWidget {
  final CompanyController companyController = Get.put(CompanyController());
  final CompanyDetailedController companyDetailedController =
      Get.put(CompanyDetailedController());

  @override
  Widget build(BuildContext context) {
    companyController.searchController.clear(); // Set the categoryId
    companyController.fetchCompaniesByCategory();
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
                    text: 'Search Page',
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
              SizedBox(height: 20.h),
              // Scrollable Content for search results
              Expanded(
                child: Obx(() {
                  if (companyController.onLoadingCompaniesByCategory.value &&
                      companyController.availableCompaniesBycategory.isEmpty) {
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
                              size: 50.sp, // Adjust size as needed
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              StringAssetsConstants.noCompaniesInCategory,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18.sp, // Adjust font size as needed
                                fontFamily: FontsFamilyAssetsConstants.bold,
                                color: Colors.grey[700],
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              'Please try another category or check back later.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14.sp, // Adjust font size as needed
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final filteredCompanies =
                      companyController.availableCompaniesBycategory;

                  return ListView.builder(
                    padding:
                        EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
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
                              ? double.parse(
                                  (double.tryParse(company.avgRating!)!)
                                      .toStringAsFixed(1))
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
