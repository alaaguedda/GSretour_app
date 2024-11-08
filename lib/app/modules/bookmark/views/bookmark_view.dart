import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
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

class BookmarkView extends StatelessWidget {
  final CompanyController companyController = Get.put(CompanyController());

  BookmarkView({Key? key}) : super(key: key);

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
                  color: Colors.transparent,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(width: 60.w),
                      Text(
                        StringAssetsConstants.bookmark,
                        style: TextStyle(
                          fontSize: 25.sp,
                          fontFamily: FontsFamilyAssetsConstants.extraBold,
                          color: Colors.black,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0).r,
                        child: SizedBox(height: 50.h, width: 45.w),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Obx(() {
                    if (companyController.onLoadingCompanies.value &&
                        companyController
                            .availableBookmarkedCompanies.isEmpty) {
                      return ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: 8,
                        itemBuilder: (context, index) => Padding(
                          padding: EdgeInsets.only(bottom: 8.h),
                          child: ShimmerCompanyComponent(
                            height: 290.h,
                            width: 468.w,
                          ),
                        ),
                      );
                    }

                    if (!companyController.onLoadingCompanies.value &&
                        companyController
                            .availableBookmarkedCompanies.isEmpty) {
                      return ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                           Column(
                             mainAxisAlignment: MainAxisAlignment.center,
                             children: [
                              SizedBox(height: 77.h,),
                               Container(
                                   height: 450.h,
                                   width: 320.w,
                                   child: RobotLottieCompoenet(
                                     text: StringAssetsConstants.noBookmarkedCompanies,
                                     fontsize: 20.sp,
                                   ),
                                 ),
                                 SizedBox(height: 0.h,)
                             ],
                           )
                        ],
                      );
                    }

                    return ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount:
                          companyController.availableBookmarkedCompanies.length,
                      itemBuilder: (context, index) {
                        final company = companyController
                            .availableBookmarkedCompanies[index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 8.h),
                          child: AnimationAllDirection(
                            direction: Get.locale?.languageCode == 'ar'
                                ? Direction.right
                                : Direction.left,
                            howFar: 500.h,
                            delay: index * 20 + 300,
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
                                            : 0.0,
                              height: 290.h,
                              width: 468.w,
                            ),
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
      ),
    );
  }
}
