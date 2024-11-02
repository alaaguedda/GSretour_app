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

class MostReviewedView extends GetView<HomeController> {
  final CompanyController companyController = Get.put(CompanyController());
  MostReviewedView({Key? key}) : super(key: key);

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
                          StringAssetsConstants.mostRated,
                          style: TextStyle(
                            fontSize: 25.sp,
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0).r,
                          child: Container(
                            child: Icon(Icons.arrow_back),
                            height: 60.h,
                            width: 60.w,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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
                              if (companyController.onLoadingCompanies.value &&
                                  companyController
                                      .availableSpiecialCompany.isEmpty) {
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
                              if (!companyController.onLoadingCompanies.value &&
                                  companyController
                                      .availableSpiecialCompany.isEmpty) {
                                return Center(
                                    child: Text(StringAssetsConstants
                                        .noCompaniesAvailable));
                              }

                              // Display the list of companies once loaded
                              return Column(
                                children: List.generate(
                                  companyController
                                      .availableSpiecialCompany.length,
                                  (index) {
                                    final company = companyController
                                        .availableSpiecialCompany[index];

                                    return Padding(
                                      padding: EdgeInsets.only(bottom: 8.h),
                                      child: AnimationAllDirection(
                                        howFar: 500.h,
                                        delay: index * 10 + 270,
                                        direction: Direction.down,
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
