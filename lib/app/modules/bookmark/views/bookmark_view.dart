import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/company_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';

import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/home_page_controller.dart';

class BookmarkView extends GetView<HomeController> {
  final CompanyController companyController = Get.put(CompanyController());
  BookmarkView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          companyController.fetchedCompanyListBookmarks(
              PaginationModel<CompanyModel>(data: []));
          companyController.currentPageBookmarks =
              1; // Reset to the first page if needed

          // Call the fetch function to load new data
          companyController.fetchCompaniesBookmarks();
        },
        child: Stack(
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
                  color: Colors.transparent,
                  child: Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: Row(
                      textDirection: TextDirection.ltr,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 60.w,
                        ),
                        Container(
                          child: Text(
                            StringAssetsConstants.bookmark,
                            style: TextStyle(
                              fontSize: 25.sp,
                              fontFamily: FontsFamilyAssetsConstants.extraBold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0).r,
                          child: Container(
                            height: 50.h,
                            width: 40.w,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0).r,
                      child: placeHolderText(
                        text: StringAssetsConstants.tryItAndReview,
                        fontSize: 20.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold,
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: companyController.companiesBookmarksScrollController,
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Column(
                            children: [
                              Obx(() {
                                // Show shimmer list while loading (only on initial load)
                                if (companyController.onLoadingCompaniesBookmarks.value &&
                                    companyController.currentPageBookmarks == 1) {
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

                                // If no companies are available, display a message
                                if (companyController
                                    .fetchedCompanyListBookmarks()!
                                    .data!
                                    .isEmpty) {
                                  return Center(
                                    child: Text(StringAssetsConstants.noCompaniesAvailable),
                                  );
                                }

                                // Display the list of companies once loaded
                                return Column(
                                  children: [
                                    ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: companyController
                                          .fetchedCompanyListBookmarks()!
                                          .data!
                                          .length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: EdgeInsets.only(bottom: 8.h),
                                          child: CompanyComponent(
                                            isSpeicial: companyController
                                                .fetchedCompanyListBookmarks()!
                                                .data![index]
                                                .isSpiecial,
                                            companyStatus: companyController
                                                .fetchedCompanyListBookmarks()!
                                                .data![index]
                                                .companyStatus,
                                            maxPerStar: companyController
                                                .fetchedCompanyListBookmarks()!
                                                .data![index]
                                                .maxPerStar,
                                            CompanyId: companyController
                                                .fetchedCompanyListBookmarks()!
                                                .data![index]
                                                .companyId,
                                            imageUrl: companyController
                                                .fetchedCompanyListBookmarks()!
                                                .data![index]
                                                .logoPath,
                                            name: companyController
                                                .fetchedCompanyListBookmarks()!
                                                .data![index]
                                                .name,
                                            location: companyController
                                                .fetchedCompanyListBookmarks()!
                                                .data![index]
                                                .address,
                                            avatars: companyController
                                                .fetchedCompanyListBookmarks()!
                                                .data![index]
                                                .avatars,
                                            rating: double.tryParse(
                                                        companyController
                                                            .fetchedCompanyListBookmarks()!
                                                            .data![index]
                                                            .avgRating!) !=
                                                    null
                                                ? double.parse(double.tryParse(
                                                        companyController
                                                            .fetchedCompanyListBookmarks()!
                                                            .data![index]
                                                            .avgRating!)!
                                                    .toStringAsFixed(1))
                                                : 0.0, // Safely parse avgRating
                                            height: 290.h,
                                            width: 468.w,
                                          ),
                                        );
                                      },
                                    ),
                                    // Show loading spinner at the bottom when fetching more data
                                    if (companyController
                                            .onLoadingCompaniesBookmarks.value &&
                                        companyController.currentPageBookmarks > 1)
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
      ),
    );
  }
}
