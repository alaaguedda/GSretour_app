import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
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
import 'package:raynaa_app/app/modules/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/routes/app_pages.dart';

class RaynaalikView extends GetView<HomeController> {
  final CompanyController companyController = Get.put(CompanyController());
  RaynaalikView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    companyController
        .fetchedCompanyListRaynaaLik(PaginationModel<CompanyModel>(data: []));
    return Scaffold(
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          companyController.fetchedCompanyListRaynaaLik(
                        PaginationModel<CompanyModel>(data: []));
                    companyController.currentPageRaynaaLik =
                        1; // Reset to the first page if needed

                    // Call the fetch function to load new data
                    companyController.fetchCompaniesRaynaaLik();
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
                  color: Colors
                      .transparent, // You can add a background color if needed
                  child: Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: Row(
                      textDirection: TextDirection.ltr,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // SizedBox(width: 68.w,),
                        SizedBox(
                          width: 60.w,
                        ),
                        Container(
                          child: Text(
                            StringAssetsConstants.raynaalik,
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
                          fontFamily: FontsFamilyAssetsConstants.bold),
                    ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: companyController.companiesRaynaaLikScrollController,
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Column(
                          children: [
                            Obx(() {
                              // Show shimmer list while loading (only on initial load)
                              if (companyController.onLoadingCompaniesRaynaaLik.value &&
                                  companyController.currentPageRaynaaLik == 1) {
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
                                  .fetchedCompanyListRaynaaLik()!
                                  .data!
                                  .isEmpty) {
                                return Column(
                                children: [
                                  SizedBox(height: 50.h,),
                                  Container(
                                    height: 450.h,
                                    width: 320.w,
                                    child: Center(
                                      child: RobotLottieCompoenet(
                                        text: StringAssetsConstants
                                            .noCompaniesAvailable,
                                        fontsize: 21.sp,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 0.h,
                                  )
                                ],
                              );
                              }

                              // Display the list of companies once loaded
                              return Column(
                                children: [
                                  ListView.builder(
                                    padding: EdgeInsets
                                        .zero, // Optionally add padding to the list
                                    shrinkWrap:
                                        true, // Prevents ListView from taking up infinite space
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: companyController
                                        .fetchedCompanyListRaynaaLik()!
                                        .data!
                                        .length,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: EdgeInsets.only(bottom: 8.h),
                                        child: CompanyComponent(
                                          isSpeicial: companyController
                                              .fetchedCompanyListRaynaaLik()!
                                              .data![index]
                                              .isSpiecial,
                                          companyStatus: companyController
                                              .fetchedCompanyListRaynaaLik()!
                                              .data![index]
                                              .companyStatus,
                                          maxPerStar: companyController
                                              .fetchedCompanyListRaynaaLik()!
                                              .data![index]
                                              .maxPerStar,
                                          CompanyId: companyController
                                              .fetchedCompanyListRaynaaLik()!
                                              .data![index]
                                              .companyId,
                                          imageUrl: companyController
                                              .fetchedCompanyListRaynaaLik()!
                                              .data![index]
                                              .logoPath,
                                          name: companyController
                                              .fetchedCompanyListRaynaaLik()!
                                              .data![index]
                                              .name,
                                          location: companyController
                                              .fetchedCompanyListRaynaaLik()!
                                              .data![index]
                                              .address,
                                          avatars: companyController
                                              .fetchedCompanyListRaynaaLik()!
                                              .data![index]
                                              .avatars,
                                          rating: double.tryParse(
                                                      companyController
                                                          .fetchedCompanyListRaynaaLik()!
                                                          .data![index]
                                                          .avgRating!) !=
                                                  null
                                              ? double.parse(double.tryParse(
                                                      companyController
                                                          .fetchedCompanyListRaynaaLik()!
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
                                          .onLoadingCompaniesRaynaaLik.value &&
                                      companyController.currentPageRaynaaLik > 1)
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
