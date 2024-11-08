import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/components/buttons/text_fileld_navigator.dart';
import 'package:raynaa_app/app/core/components/cards/my_company_component.dart';
import 'package:raynaa_app/app/core/components/others/category_component.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/shimmers/category_compoeent_shimmer.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';

import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/modules/api%20company/views/most_reviewed_view.dart';
import 'package:raynaa_app/app/modules/category/controllers/category_controller.dart';
import 'package:raynaa_app/app/modules/category/views/category_detail_page.dart';
import 'package:raynaa_app/app/modules/category/views/category_view.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/home_page_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/modules/home_page/views/home_search_view.dart';
import 'package:raynaa_app/app/modules/notification/views/notification_view.dart';
import 'package:raynaa_app/app/modules/profile/views/account_info_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_view.dart';

class HomeView extends GetView<HomeController> {
  HomeView({Key? key}) : super(key: key);

  final CompanyController companyController = Get.put(CompanyController());
  final CategoryController categoryController = Get.put(CategoryController());
  final CompanyDetailedController companyDetailedController =
      Get.put(CompanyDetailedController());

  @override
  Widget build(BuildContext context) {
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
              SizedBox(
                height: 60.h,
              ),
              // Page name text (fixed, not scrollable)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8).r,
                child: GestureDetector(
                  child: Container(
                    height: 105.h,
                    width: 400.w,
                    alignment: Alignment.center,
                    child: Text(
                      StringAssetsConstants.seeReviews,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 25.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 0.h,
              ),
              TextFieldNavigator(
                prefixIconSvg: IconsConstatns.search,
                hintText: StringAssetsConstants.search,
                suffixIconSvg: IconsConstatns.filter,
                onPressedSuffix: () {
                  categoryController.fetchCategories();

                  Get.to(CategoryView());
                },
                onPressedField: () {
                  companyController.searchController.clear();
                  companyController.categoryId.value = 0;

                  Get.to(HomeSearchView());
                },
              ),
              SizedBox(height: 16.h),

              // Scrollable content (text field, image, and company models)
              Expanded(
                child: RefreshIndicator(
                  color: MainColors.primaryColor,
                  backgroundColor: MainColors.whiteColor,
                  onRefresh: () async {
                    companyController.fetchCompanies();
                  },
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Placeholder for an image
                        Container(
                          height: 200.h, // Adjust the height as needed
                          width: 400.w,
                          // Placeholder color
                          child: Image.asset(
                            ImagesConstants.imageLike,
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(20.r).r,
                              child: placeHolderText(
                                  text: StringAssetsConstants.mostRated,
                                  fontSize: 20.sp,
                                  fontFamily:
                                      FontsFamilyAssetsConstants.extraBold),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => MostReviewedView());
                              },
                              child: Container(
                                width: 90.w,
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(4.0).w,
                                      child: placeHolderText(
                                          text: StringAssetsConstants.more,
                                          fontSize: 20.sp,
                                          fontFamily:
                                              FontsFamilyAssetsConstants.light),
                                    ),
                                    Obx(
                                      () => placeHolderText(
                                          text:
                                              "(${companyController.availableSpiecialCompany.value.length})",
                                          fontSize: 18.sp,
                                          fontFamily:
                                              FontsFamilyAssetsConstants.light),
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        // Horizontal scroll view with company models
                        Obx(
                          () => SizedBox(
                            height: 270.h,
                            width:
                                double.infinity, // Adjust the height as needed
                            child: companyController.onLoadingCompanies.value
                                ? ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount:
                                        8, // Display 8 shimmer placeholders
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: EdgeInsets.symmetric(
                                                horizontal: 8.0.w, vertical: 8)
                                            .r,
                                        child: ShimmerCompanyComponent(
                                          height: 270.h,
                                          width: 370.w,
                                        ),
                                      );
                                    },
                                  )
                                : companyController.availableCompanies.isEmpty
                                    ? Center(
                                        child: Text(StringAssetsConstants
                                            .noCompaniesAvailable))
                                    : ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: companyController
                                            .availableSpiecialCompany.length,
                                        itemBuilder: (context, index) {
                                          final company = companyController
                                              .availableSpiecialCompany[index];

                                          return Padding(
                                            padding: EdgeInsets.symmetric(
                                                    horizontal: 8.0.w,
                                                    vertical: 8.h)
                                                .r,
                                            child: AnimationAllDirection(
                                              delay: index * 10 + 200,
                                              howFar: 500,
                                              direction: Direction.left,
                                              child: CompanyComponent(
                                                isSpeicial: company.isSpiecial,
                                                companyStatus:
                                                    company.companyStatus,
                                                maxPerStar: company.maxPerStar,
                                                CompanyId: company.companyId,
                                                height: 270.h,
                                                width: 370.w,
                                                imageUrl: company.logoPath,
                                                name: company
                                                    .name, // Pass the company name
                                                location: company
                                                    .address, // Pass the company location
                                                avatars: company.avatars,
                                                rating: double.tryParse(company!
                                                            .avgRating!) !=
                                                        null
                                                    ? double.parse((double
                                                            .tryParse(company!
                                                                .avgRating!)!)
                                                        .toStringAsFixed(1))
                                                    : 0.0, // Pass the company rating
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                          ),
                        ),

                        SizedBox(height: 40.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(20.r).r,
                              child: placeHolderText(
                                  text: StringAssetsConstants.exploreCategories,
                                  fontSize: 20.sp,
                                  fontFamily:
                                      FontsFamilyAssetsConstants.extraBold),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => CategoryView());
                              },
                              child: Container(
                                width: 90.w,
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(4.0).w,
                                      child: placeHolderText(
                                          text: StringAssetsConstants.more,
                                          fontSize: 20.sp,
                                          fontFamily:
                                              FontsFamilyAssetsConstants.light),
                                    ),
                                    Obx(
                                      () => placeHolderText(
                                          text:
                                              "(${categoryController.availableCategories.value.length})",
                                          fontSize: 18.sp,
                                          fontFamily:
                                              FontsFamilyAssetsConstants.light),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        // Placeholder for four white squares aligned horizontally
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: Obx(() {
                                if (categoryController
                                    .isLoadingCategories.value) {
                                  return SizedBox(
                                    height: 120
                                        .h, // Adjust to reduce shimmer height
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: List.generate(
                                          4,
                                          (index) =>
                                              CategoryComponentShimmer()),
                                    ),
                                  );
                                }

                                if (categoryController
                                    .availableCategories.isEmpty) {
                                  return Center(
                                      child: Text(StringAssetsConstants
                                          .noCategoriesAvailable));
                                }

                                final categoriesToShow = categoryController
                                    .availableCategories
                                    .take(4)
                                    .toList();

                                return SizedBox(
                                  height: 120
                                      .h, // Adjust to reduce overall row height
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: List.generate(
                                        categoriesToShow.length, (index) {
                                      final category = categoriesToShow[index];

                                      return Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 8.0.w),
                                        child: SizedBox(
                                          height: 120
                                              .h, // Adjust the individual category height
                                          child: CategoryComponent(
                                            svgAssetPath: category.image,
                                            name: category.name,
                                            categoryId: category.id,
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),

                        SizedBox(height: 0.h),
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(20.r),
                              child: placeHolderText(
                                  text: StringAssetsConstants
                                      .youMightBeInterested,
                                  fontSize: 20.sp,
                                  fontFamily:
                                      FontsFamilyAssetsConstants.extraBold),
                            ),
                          ],
                        ),
                        // Original scroll view content
                        Column(
                          children: [
                            Obx(() {
                              // Show shimmer list while loading
                              if (companyController.onLoadingCompanies.value) {
                                return Column(
                                  children: List.generate(
                                    8, // Display 8 shimmer placeholders
                                    (index) => Padding(
                                      padding: EdgeInsets.only(bottom: 8.h),
                                      child: ShimmerCompanyComponent(
                                        height: 290.h,
                                        width: 468.w,
                                      ),
                                    ),
                                  ),
                                );
                              }
//

                              // If no companies are available, display a message
                              if (companyController
                                  .availableCompanies.isEmpty) {
                                return Center(
                                    child: Text(StringAssetsConstants
                                        .noCompaniesAvailable));
                              }

                              // Display the list of companies once loaded
                              return Column(
                                children: List.generate(
                                  companyController.availableCompanies.length,
                                  (index) {
                                    final company = companyController
                                        .availableCompanies[index];

                                    return Padding(
                                      padding: EdgeInsets.only(bottom: 8.h),
                                      child: CompanyComponent(
                                        isSpeicial: company.isSpiecial,
                                        companyStatus: company.companyStatus,
                                        maxPerStar: company.maxPerStar,
                                        CompanyId: company.companyId,
                                        imageUrl: company.logoPath,
                                        name: company.name,
                                        location: company.address,
                                        avatars: company.avatars,
                                        rating: double.tryParse(
                                                    company!.avgRating!) !=
                                                null
                                            ? double.parse(double.tryParse(
                                                    company!.avgRating!)!
                                                .toStringAsFixed(1))
                                            : 0.0, // Safely parse avgRating
                                        height: 290.h,
                                        width: 468.w,
                                      ),
                                    );
                                  },
                                ),
                              );
                            }),
                          ],
                        ),

                        SizedBox(
                          height: 100.h,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
