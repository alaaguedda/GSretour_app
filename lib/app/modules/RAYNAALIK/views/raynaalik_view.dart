import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/routes/app_pages.dart';

class RaynaalikView extends GetView<HomeController> {
  final CompanyController companyController = Get.put(CompanyController());
  RaynaalikView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          await companyController.fetchCompanies();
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
                          fontSize: 18.sp,
                          fontFamily: FontsFamilyAssetsConstants.light),
                    ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Column(
                            children: [
                              Obx(() {
                                // Show shimmer list while loading
                                if (companyController
                                        .onLoadingCompanies.value &&
                                    companyController
                                        .availableRaynaaLikCompany.isEmpty) {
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
                                if (!companyController
                                        .onLoadingCompanies.value &&
                                    companyController
                                        .availableRaynaaLikCompany.isEmpty) {
                                  return Center(
                                      child: Text(StringAssetsConstants
                                          .noCompaniesAvailable));
                                }

                                // Display the list of companies once loaded
                                return Column(
                                  children: List.generate(
                                    companyController
                                        .availableRaynaaLikCompany.length,
                                    (index) {
                                      final company = companyController
                                          .availableRaynaaLikCompany[index];

                                      return Padding(
                                        padding: EdgeInsets.only(bottom: 8.h),
                                        child: AnimationAllDirection(
                                          howFar: 500.h,
                                          delay: index * 10 + 270,
                                          direction: Direction.down,
                                          child: CompanyComponent(
                                            isSpeicial: company.isSpiecial,
                                            companyStatus:
                                                company.companyStatus,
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
      ),
    );
  }
}
