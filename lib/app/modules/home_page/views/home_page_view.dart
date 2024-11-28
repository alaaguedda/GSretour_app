import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/components/buttons/text_fileld_navigator.dart';
import 'package:raynaa_app/app/core/components/cards/company_component_half.dart';
import 'package:raynaa_app/app/core/components/cards/my_company_component.dart';
import 'package:raynaa_app/app/core/components/others/category_component.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/components/shimmers/category_compoeent_shimmer.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';

import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/models/company_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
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
import 'package:raynaa_app/app/modules/profile/controllers/user_controller.dart';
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
            // child: Container(
            //   color: Color.fromARGB(255, 252, 252, 252),
            // ),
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
                  companyController.availableCompaniesBycategory.clear();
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
                    // Clear the list in the UI (just make it empty before fetching again)
                    companyController.fetchedCompanyList(
                        PaginationModel<CompanyModel>(data: []));
                    companyController.currentPage =
                        1; // Reset to the first page if needed
                    companyController.fetchedCompanyListMostReviewed(
                        PaginationModel<CompanyModel>(data: []));
                    // Call the fetch function to load new data
                    companyController.fetchCompanies();
                    companyController.fetchCompaniesMostReviewd();
                  },
                  child: SingleChildScrollView(
                    controller: companyController.companiesScrollController,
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
                                    FontsFamilyAssetsConstants.extraBold,
                              ),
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
                                            FontsFamilyAssetsConstants.light,
                                      ),
                                    ),
                                    Obx(
                                      () {
                                        final length = companyController
                                                .fetchedCompanyListMostReviewed()
                                                ?.data
                                                ?.length ??
                                            0; // Use null-aware operator to safely access the length.
                                        return placeHolderText(
                                          text:
                                              "($length)", // Show the length or fallback to 0.
                                          fontSize: 18.sp,
                                          fontFamily:
                                              FontsFamilyAssetsConstants.light,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),

                        // Horizontal scroll view with company models
                        Obx(
                          () {
                            // Show shimmer placeholders if loading and no data
                            if (companyController.onLoadingCompanies.value &&
                                (companyController
                                        .fetchedCompanyListMostReviewed()
                                        ?.data
                                        ?.isEmpty ??
                                    true)) {
                              return SizedBox(
                                height: 270.h,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount:
                                      8, // Display 8 shimmer placeholders
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                              horizontal: 8.0.w, vertical: 8.h)
                                          .r,
                                      child: ShimmerCompanyComponent(
                                        height: 270.h,
                                        width: 370.w,
                                      ),
                                    );
                                  },
                                ),
                              );
                            }

                            // Show "No Companies Available" message if the list is empty
                            if (companyController
                                    .fetchedCompanyListMostReviewed()
                                    ?.data
                                    ?.isEmpty ??
                                true) {
                              return Container(
                                height: 260.h,
                                width: 210.w,
                                child: RobotLottieCompoenet(
                                  text: StringAssetsConstants
                                      .noCompaniesAvailable,
                                  fontsize: 16.sp,
                                ),
                              );
                            }

                            // Display the horizontal list of most-reviewed companies
                            return SizedBox(
                              height: 270.h,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: companyController
                                        .fetchedCompanyListMostReviewed()
                                        ?.data
                                        ?.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                            horizontal: 8.0.w, vertical: 8.h)
                                        .r,
                                    child: AnimationAllDirection(
                                      delay: index * 10 + 200,
                                      howFar: 500,
                                      direction: Direction.left,
                                      child: CompanyComponent(
                                        isSpeicial: companyController
                                                .fetchedCompanyListMostReviewed()
                                                ?.data?[index]
                                                ?.isSpiecial ??
                                            false,
                                        companyStatus: companyController
                                                .fetchedCompanyListMostReviewed()
                                                ?.data?[index]
                                                ?.companyStatus ??
                                            0,
                                        maxPerStar: companyController
                                                .fetchedCompanyListMostReviewed()
                                                ?.data?[index]
                                                ?.maxPerStar ??
                                            0,
                                        CompanyId: companyController
                                                .fetchedCompanyListMostReviewed()
                                                ?.data?[index]
                                                ?.companyId ??
                                            0,
                                        imageUrl: companyController
                                                .fetchedCompanyListMostReviewed()
                                                ?.data?[index]
                                                ?.logoPath ??
                                            '',
                                        name: companyController
                                                .fetchedCompanyListMostReviewed()
                                                ?.data?[index]
                                                ?.name ??
                                            '',
                                        location: companyController
                                                .fetchedCompanyListMostReviewed()
                                                ?.data?[index]
                                                ?.address ??
                                            '',
                                        avatars: companyController
                                                .fetchedCompanyListMostReviewed()
                                                ?.data?[index]
                                                ?.avatars ??
                                            [],
                                        rating: double.tryParse(companyController
                                                        .fetchedCompanyListMostReviewed()
                                                        ?.data?[index]
                                                        ?.avgRating ??
                                                    '') !=
                                                null
                                            ? double.parse(double.tryParse(
                                                    companyController
                                                            .fetchedCompanyListMostReviewed()
                                                            ?.data?[index]
                                                            ?.avgRating ??
                                                        '')!
                                                .toStringAsFixed(1))
                                            : 0.0, // Safely parse avgRating
                                        height: 270.h,
                                        width: 370.w,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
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
                                    height: 240
                                        .h, // Adjust for two lines of shimmer
                                    child: Wrap(
                                      spacing: 8.w,
                                      runSpacing: 12.h, // Space between rows
                                      children: List.generate(
                                          8,
                                          (index) =>
                                              CategoryComponentShimmer()),
                                    ),
                                  );
                                }

                                if (categoryController
                                    .availableCategories.isEmpty) {
                                  return Center(
                                    child: Text(StringAssetsConstants
                                        .noCategoriesAvailable),
                                  );
                                }

                                final categoriesToShow = categoryController
                                    .availableCategories
                                    .take(8)
                                    .toList();

                                return SizedBox(
                                  height: 240
                                      .h, // Height for two rows of categories
                                  child: Wrap(
                                    spacing:
                                        8.w, // Space between items in a row
                                    runSpacing: 12.h, // Space between rows
                                    alignment: WrapAlignment.spaceEvenly,
                                    children: List.generate(
                                        categoriesToShow.length, (index) {
                                      final category = categoriesToShow[index];
                                      return SizedBox(
                                        width: 90
                                            .w, // Width for each category component
                                        height: 120
                                            .h, // Height for each category component
                                        child: CategoryComponent(
                                          svgAssetPath: category.image,
                                          name: category.name,
                                          categoryId: category.id,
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
                              // Show shimmer list while loading (only on initial load)
                              if (companyController.onLoadingCompanies.value &&
                                  companyController.currentPage == 1) {
                                return Column(
                                  children: List.generate(
                                    4, // Display 8 shimmer placeholders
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

                              // If no companies are available, display a message
                              if (companyController
                                  .fetchedCompanyList()!
                                  .data!
                                  .isEmpty) {
                                return Center(
                                    child: Text(
                                        style: TextStyle(
                                            fontFamily:
                                                FontsFamilyAssetsConstants
                                                    .bold),
                                        StringAssetsConstants
                                            .noCompaniesAvailable));
                              }

                              // Display the list of companies once loaded
                              return Column(
                                children: [
                                  GridView.builder(
                                    padding: EdgeInsets
                                        .zero, // Optionally add padding to the grid
                                    shrinkWrap:
                                        true, // Prevents GridView from taking up infinite space
                                    physics: NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2, // Two items per row
                                      crossAxisSpacing:
                                          2.w, // Space between columns
                                      mainAxisSpacing:
                                          10.h, // Space between rows
                                      childAspectRatio: 220.w /
                                          280.h, // Width to height ratio
                                    ),
                                    itemCount: companyController
                                        .fetchedCompanyList()!
                                        .data!
                                        .length,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: EdgeInsets.all(
                                            0.0), // Optional padding around each item
                                        child: CompanyComponentHalf(
                                          isSpeicial: companyController
                                              .fetchedCompanyList()!
                                              .data![index]
                                              .isSpiecial,
                                          companyStatus: companyController
                                              .fetchedCompanyList()!
                                              .data![index]
                                              .companyStatus,
                                          maxPerStar: companyController
                                              .fetchedCompanyList()!
                                              .data![index]
                                              .maxPerStar,
                                          CompanyId: companyController
                                              .fetchedCompanyList()!
                                              .data![index]
                                              .companyId,
                                          imageUrl: companyController
                                              .fetchedCompanyList()!
                                              .data![index]
                                              .logoPath,
                                          name: companyController
                                              .fetchedCompanyList()!
                                              .data![index]
                                              .name,
                                          location: companyController
                                              .fetchedCompanyList()!
                                              .data![index]
                                              .address,
                                          avatars: companyController
                                              .fetchedCompanyList()!
                                              .data![index]
                                              .avatars,
                                          rating: double.tryParse(
                                                      companyController
                                                          .fetchedCompanyList()!
                                                          .data![index]
                                                          .avgRating!) !=
                                                  null
                                              ? double.parse(double.tryParse(
                                                      companyController
                                                          .fetchedCompanyList()!
                                                          .data![index]
                                                          .avgRating!)!
                                                  .toStringAsFixed(1))
                                              : 0.0,
                                          height: 290.h,
                                          width: 220.w,
                                        ),
                                      );
                                    },
                                  ),

                                  // Show loading spinner at the bottom when fetching more data
                                  if (companyController
                                          .onLoadingCompanies.value &&
                                      companyController.currentPage > 1)
                                    Padding(
                                      padding: EdgeInsets.only(top: 16.h),
                                      child: Center(
                                        child: WaitAnimation(),
                                      ),
                                    ),
                                ],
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
