import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/core/components/cards/my_company_component.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/notification_compoenet.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/routes/app_pages.dart';

class MyCompanyView extends GetView<HomeController> {
  final CompanyController companyController = Get.put(CompanyController());
  MyCompanyView({Key? key}) : super(key: key);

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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0).r,
                        child: Container(
                          height: 60.h,
                          width: 60.w,
                          child: IconButton(
                            icon: Icon(
                              Icons.arrow_back,
                              size: 40.h,
                              color: MainColors.blackColor,
                            ),
                            onPressed: () => Get.back(), // Arrow back icon
                          ),
                        ),
                      ),
                      // SizedBox(width: 68.w,),

                      Container(
                        child: Text(
                          StringAssetsConstants.myPosts,
                          style: TextStyle(
                            fontSize: 25.sp,
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 60.w,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  color: MainColors.primaryColor,
                  backgroundColor: MainColors.whiteColor,
                  onRefresh: () async {
                    companyController.fetchCompanies();
                  },
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Obx(() {
                            // Show shimmer list while loading
                            if (companyController.onLoadingMyCompanies.value) {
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
                                .MyavailableCompanies.isEmpty) {
                              return Column(
                                children: [
                                  SizedBox(height: 110.h,),
                                  Center(
                                    child: Container(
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
                                  ),
                                ],
                              );
                              // return Center(
                              //     child: Text(StringAssetsConstants
                              //         .noCompaniesAvailable));
                            }

                            // Display the list of companies once loaded
                            return Column(
                              children: List.generate(
                                companyController.MyavailableCompanies.length,
                                (index) {
                                  final company = companyController
                                      .MyavailableCompanies[index];

                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 8.h),
                                    child: MyCompanyComponent(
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
                                      height: 420.h,
                                      width: 468.w,
                                    ),
                                  );
                                },
                              ),
                            );
                          }),
                        ],
                      ),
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
