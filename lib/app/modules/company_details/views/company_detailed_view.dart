import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:lottie/lottie.dart';
import 'package:raynaa_app/app/core/components/buttons/animated_button.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/shimmers/review_componenet_shimer.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/deep_link_service.dart';
import 'package:raynaa_app/app/core/services/url_launching_service.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';
import 'package:raynaa_app/app/modules/company_details/components/percentage_rate_componeent.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/percentage_rate_controller.dart';
import 'package:raynaa_app/app/core/components/cards/review_component.dart';
import 'package:raynaa_app/app/modules/company_details/views/company_detailed_shimmer.dart';
import 'package:raynaa_app/app/modules/rating/views/rate_my_experience_view.dart';
import 'package:raynaa_app/app/modules/review_page/view/all_reviews_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_view.dart';
import 'package:shimmer/shimmer.dart';
import 'package:html/parser.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';

class CompanyDetailedView extends StatelessWidget {
  User? user = FirebaseAuth.instance.currentUser;
  final ShareService _shareService = ShareService();

  final PercentageRateController percentageRateController =
      Get.put(PercentageRateController());

  final int companyId;
  // final int maxRating;
  final CompanyDetailedController controller =
      Get.put(CompanyDetailedController());
  CompanyDetailedView({
    required this.companyId,
    // required this.maxRating,
  });

  @override
  Widget build(BuildContext context) {
    controller.allReviews.clear();
    controller.reviews.clear();
    controller.selectedRating.value = 0;

    controller.getReviewsByRating(companyId, 0);
    controller.avielableCompanyDetailed.value = CompanyDetailedModel();
    if (controller.onLoadingCompanyDetailed.value &&
        controller.avielableCompanyDetailed.value == null) {
      return CompanyDetailedModelShimmer();
    }
    controller.getReviewsByRating(companyId, 0);
    controller.getCompanyDetails(companyId);

    return RefreshIndicator(
      color: MainColors.primaryColor,
      onRefresh: () async {
        await controller.getCompanyDetails(companyId);
        await controller.getReviewsByRating(companyId, 0);
      },
      child: Scaffold(
        body: Obx(() {
          controller.currentIndex.value = 0;
          if (controller.onLoadingCompanyDetailed.value &&
              controller.avielableCompanyDetailed.value == null) {
            return CompanyDetailedModelShimmer();
          }
          if (!controller.onLoadingCompanyDetailed.value &&
              controller.avielableCompanyDetailed.value == null) {
            return Center(
                child: Text(StringAssetsConstants.noCompanyDetailsAvailable));
          }

          // Obtain the company detailed data if available
          var companyDetailedData = controller.avielableCompanyDetailed.value;

          // Check if companyDetailedData is still null before accessing avgRating
          if (companyDetailedData == null ||
              companyDetailedData.avgRating == null) {
            return CompanyDetailedModelShimmer();
          }

          // Parse avgRating safely now that we know it's non-null

          return Stack(
            children: [
              // Background Image
              Positioned.fill(
                child: SvgPicture.asset(
                  ImagesConstants.background,
                  fit: BoxFit.cover,
                ),
              ),
              // Content
              Column(
                children: [
                  // Top Image with Overlaying Icons
                  Stack(
                    children: [
                      SizedBox(
                        height:
                            0.32.sh, // Set the height for the scrollable area
                        child: GestureDetector(
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: PageView.builder(
                              scrollDirection: Axis.horizontal,
                              controller: controller.pageController,
                              itemCount:
                                  companyDetailedData.pictures!.length + 1,
                              itemBuilder: (context, index) {
                                return Container(
                                  width: MediaQuery.of(context).size.width,
                                  child: Stack(
                                    children: [
                                      // Shimmer placeholder
                                      Shimmer.fromColors(
                                        baseColor: Colors.grey[300]!,
                                        highlightColor:
                                            Colors.white.withOpacity(0.5),
                                        period: Duration(
                                            seconds:
                                                2), // Adjust speed of shimmer
                                        child: Container(
                                          width:
                                              MediaQuery.of(context).size.width,
                                          height: double
                                              .infinity, // Cover full height of the page
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.grey[300]!,
                                                Colors.grey[100]!,
                                                Colors.grey[300]!
                                              ],
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                              stops: [
                                                0.1,
                                                0.3,
                                                0.4
                                              ], // Creates a more realistic shine effect
                                            ),
                                            borderRadius: BorderRadius.circular(
                                                8), // Optional: rounded edges
                                          ),
                                        ),
                                      ),
                                      // Network Image with loading builder
                                      Image.network(
                                        (index == 0)
                                            ? companyDetailedData.logoPath!
                                            : companyDetailedData
                                                .pictures![index - 1],
                                        fit: BoxFit.cover,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        loadingBuilder:
                                            (context, child, loadingProgress) {
                                          if (loadingProgress == null) {
                                            // Image has loaded, so we display it
                                            return child;
                                          } else {
                                            // Image is still loading, show shimmer
                                            return SizedBox.shrink();
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                          bottom: Get.locale?.languageCode == 'ar'
                              ? 27.h
                              : 62.h, // Adjust the position as needed
                          left: 0,
                          right: 0,
                          child: Obx(() {
                            return Row(
                                textDirection: TextDirection.ltr,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                    companyDetailedData!.pictures!.length + 1,
                                    (index) {
                                  return Container(
                                    margin: EdgeInsets.symmetric(
                                        horizontal: 4), // Spacing between dots
                                    height: controller.currentIndex.value ==
                                            index
                                        ? 8
                                        : 6, // Change size based on the current index
                                    width: controller.currentIndex.value ==
                                            index
                                        ? 8
                                        : 6, // Change size based on the current index
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: controller.currentIndex.value ==
                                              index
                                          ? Colors.white
                                          : Color.fromARGB(211, 231, 231,
                                              231), // White for the active dot, grey for others
                                    ),
                                  );
                                }));
                          })),

                      // Overlaying Icons
                      Obx(() {
                        return Positioned(
                          top: 39.h,
                          left: 18.w,
                          child: IconButton(
                            icon: (controller.onLoadingAddBookmark.value ||
                                    controller.onLoadingRemoveBookmark.value)
                                ? SizedBox(
                                    width: 35.h,
                                    height: 35.h,
                                    child: CircularProgressIndicator(
                                      color: MainColors.whiteColor,
                                      strokeWidth: 2.0,
                                    ),
                                  )
                                : controller.isBookmarked.value
                                    ? Icon(Icons.bookmark,
                                        color: MainColors.whiteColor,
                                        size: 35.h)
                                    : Icon(Icons.bookmark_outline,
                                        color: MainColors.whiteColor,
                                        size: 35.h),
                            onPressed: () {
                              if (!controller.onLoadingAddBookmark.value &&
                                  !controller.onLoadingRemoveBookmark.value) {
                                if (controller.isBookmarked.value) {
                                  user == null
                                      ? Get.to(SignInView())
                                      : controller.removeBookmark(
                                          companyId:
                                              companyDetailedData.companyId!);
                                } else {
                                  user == null
                                      ? Get.to(SignInView())
                                      : controller.addBookmark(
                                          companyId:
                                              companyDetailedData.companyId!);
                                }
                              }
                            },
                          ),
                        );
                      }),

                      Positioned(
                        top: 39.h,
                        left: 60.w,
                        child: IconButton(
                            icon: SvgPicture.asset(IconsConstatns.share,
                                color: Colors.white),
                            onPressed: () {
                              _shareService.shareCompanyInSocial(
                                companyId: companyDetailedData.companyId!,
                              );
                            }),
                      ),
                      Positioned(
                        top: 39.h,
                        right: 16.w,
                        child: IconButton(
                          icon: SvgPicture.asset(IconsConstatns.arrowRight,
                              color: Colors.white),
                          onPressed: () {
                            controller.reviews.clear();
                            Get.back();
                          },
                        ),
                      ),
                      Positioned(
                        bottom: 10.h,
                        left: 16.w,
                        child: GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              backgroundColor:
                                  Colors.white, // Bottom sheet background color
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(30.0).r,
                                  topRight: Radius.circular(30.0).r,
                                ),
                              ), // Rounded top corners
                              builder: (BuildContext context) {
                                return Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 0.h, horizontal: 16.w),
                                  child: ListView(
                                    // Use ListView for scrollable content
                                    children: [
                                      // The image in the middle
                                      Container(
                                        height: 150.h,
                                        width: 120.w,
                                        // Adjust the size of the image
                                        child: LottieBuilder.asset(
                                            AnimationAssetsConstants.thinking),
                                      ),
                                      SizedBox(
                                          height: 20
                                              .h), // Space between image and text

                                      // The big text
                                      Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              if (companyDetailedData
                                                  .mobile!.isNotEmpty)
                                                GestureDetector(
                                                  onTap: () {
                                                    launchWhatsApp(
                                                        companyDetailedData
                                                            .mobile!);
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Container(
                                                      width: 58.w,
                                                      height: 58.h,
                                                      decoration: BoxDecoration(
                                                        gradient:
                                                            LinearGradient(
                                                          colors: [
                                                            Color(0xFF25D366),
                                                            Color.fromARGB(255, 46, 168, 125)
                                                          ],
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      alignment:
                                                          Alignment.center,
                                                      child:  Container(
                                                          height: 30.h,
                                                          child:
                                                              Image.asset(
                                                            IconsConstatns
                                                                .whatsappLogo,
                                                            color: MainColors
                                                                .whiteColor,
                                                          ),
                                                        ),
                                                    ),
                                                  ),
                                                ),
                                              if (companyDetailedData
                                                  .facebookUsername!.isNotEmpty)
                                                GestureDetector(
                                                  onTap: () {
                                                    launchFacebook(
                                                        companyDetailedData
                                                            .facebookUsername!);
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Container(
                                                        width: 58.w,
                                                        height: 58.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          gradient:
                                                              LinearGradient(
                                                            colors: [
                                                              Color.fromARGB(
                                                                  255,
                                                                  96,
                                                                  129,
                                                                  197),
                                                              Color(0xFF3B5998)
                                                            ],
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        child: Container(
                                                          height: 30.h,
                                                          child:
                                                              SvgPicture.asset(
                                                            IconsConstatns
                                                                .Facebook,
                                                            color: MainColors
                                                                .whiteColor,
                                                          ),
                                                        )),
                                                  ),
                                                ),
                                              if (companyDetailedData
                                                  .instagramUsername!
                                                  .isNotEmpty)
                                                GestureDetector(
                                                  onTap: () {
                                                    launchInstagram(
                                                        companyDetailedData
                                                            .instagramUsername!);
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Container(
                                                        width: 58.w,
                                                        height: 58.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          gradient:
                                                              LinearGradient(
                                                            colors: [
                                                              Color(0xFFFEDA77),
                                                              Color(0xFFD62976),
                                                              Color(0xFF4F5BD5)
                                                            ],
                                                            begin: Alignment
                                                                .topLeft,
                                                            end: Alignment
                                                                .bottomRight,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        child: SvgPicture.asset(
                                                          IconsConstatns
                                                              .instagram,
                                                          color: MainColors
                                                              .whiteColor,
                                                        )),
                                                  ),
                                                ),
                                              if (companyDetailedData
                                                  .domain!.isNotEmpty)
                                                GestureDetector(
                                                  onTap: () {
                                                    launchDomain(
                                                        companyDetailedData
                                                            .domain!);
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Container(
                                                      width: 58.w,
                                                      height: 58.h,
                                                      decoration: BoxDecoration(
                                                        gradient:
                                                            LinearGradient(
                                                          colors: [
                                                            Color(0xFF34A853),
                                                            Color(0xFFFBBC05),
                                                            Color(0xFFEA4335)
                                                          ],
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      alignment:
                                                          Alignment.center,
                                                      child: Icon(
                                                          Icons.language,
                                                          color: Colors.white),
                                                    ),
                                                  ),
                                                ),
                                              if (companyDetailedData
                                                  .mobile!.isNotEmpty)
                                                GestureDetector(
                                                  onTap: () {
                                                    launchPhoneApp(
                                                        companyDetailedData
                                                            .mobile!);
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Container(
                                                      width: 58.w,
                                                      height: 58.h,
                                                      decoration: BoxDecoration(
                                                        gradient:
                                                            LinearGradient(
                                                          colors: [
                                                            Color(0xFF25D366),
                                                            Color(0xFF128C7E)
                                                          ],
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      alignment:
                                                          Alignment.center,
                                                      child: Icon(Icons.call,
                                                          color: Colors.white),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),

                                          // Your ListTile below
                                          ListTile(
                                            title: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              // child: Text(
                                              //   companyDetailedData
                                              //       .description!,
                                              //   style: TextStyle(
                                              //     fontFamily:
                                              //         FontsFamilyAssetsConstants
                                              //             .light,
                                              //     fontSize: 24
                                              //         .sp, // Adjust the font size
                                              //     fontWeight: FontWeight.bold,
                                              //     color: Colors.black,
                                              //   ),
                                              //   textAlign: TextAlign.center,
                                              // ),
                                              child: Html(
                                                data: companyDetailedData
                                                    .description,
                                                style: {
                                                  '*': Style(
                                                      fontSize: FontSize(20.sp),
                                                      fontFamily:
                                                          FontsFamilyAssetsConstants
                                                              .bold,
                                                      color: Colors
                                                          .black // White color (opaque)
                                                      ),
                                                },
                                              ),
                                            ),
                                            contentPadding: EdgeInsets
                                                .zero, // Remove padding around the text
                                            dense:
                                                true, // Remove extra spacing in ListTile
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                );
                              },
                            );
                          }, //////////////////
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25).r,
                              color: MainColors.blackColor.withOpacity(0.3),
                            ),
                            height: 50.h,
                            width: Get.locale?.languageCode == 'ar'
                                ? 130.w
                                : 188.w,
                            child: Row(
                              textDirection: Get.locale?.languageCode == 'ar'
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  StringAssetsConstants.aboutStore,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13.sp,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.light,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                SvgPicture.asset(
                                  IconsConstatns.about,
                                  height: 30.h,
                                ),
                                SizedBox(width: 10.w),
                              ],
                            ),
                          ),
                        ),
                      ),
                      companyDetailedData.companyStatus == 1
                          ? Positioned(
                              bottom: 10.h,
                              right: 20.w,
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25).r,
                                    color:
                                        MainColors.blackColor.withOpacity(0.3)),
                                height: 50.h,
                                width: Get.locale?.languageCode == 'ar'
                                    ? 140.w
                                    : 188.w,
                                child: Row(
                                  textDirection:
                                      Get.locale?.languageCode == 'ar'
                                          ? TextDirection.ltr
                                          : TextDirection.rtl,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      StringAssetsConstants.trustedStore,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 13.sp,
                                          fontFamily:
                                              FontsFamilyAssetsConstants.light),
                                    ),
                                    SizedBox(width: 8.w),
                                    SvgPicture.asset(
                                      IconsConstatns.verified,
                                      height: 30.h,
                                    ),
                                    SizedBox(width: 10.w),
                                  ],
                                ),
                              ),
                            )
                          : Container()
                    ],
                  ),
                  // Remaining 60% of the screen
                  Expanded(
                    child:
                        // Check if companyDetailed is null or contains data
                        (controller.onLoadingCompanyDetailed.value)
                            ? Center(
                                child:
                                    CircularProgressIndicator(), // Display loader while loading
                              )
                            :

                            // Check if companyDetailed is null or contains data
                            (controller.avielableCompanyDetailed.value == null)
                                ? Center(
                                    child: Text(StringAssetsConstants
                                        .noCompanyDetailsAvailable), // Display message if no data
                                  )
                                :

                                // Now we can safely access companyDetailed's properties

                                Stack(children: [
                                    ListView(
                                      padding: EdgeInsets.all(10.w),
                                      children: [
                                        // First Part: Five Stars and Text
                                        Container(
                                          padding: EdgeInsets.all(8.w),
                                          child: Row(
                                            textDirection:
                                                Get.locale?.languageCode == 'ar'
                                                    ? TextDirection.ltr
                                                    : TextDirection.rtl,
                                            children: [
                                              // Stars and Text
                                              Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  SizedBox(height: 10.h),
                                                  Row(
                                                    children: List.generate(
                                                      5,
                                                      (index) {
                                                        // Example rating
                                                        double fillPercentage =
                                                            0.0;

                                                        // Determine the fill percentage based on the rating
                                                        if (double.parse(
                                                                companyDetailedData
                                                                    .avgRating!) >=
                                                            index + 1) {
                                                          fillPercentage =
                                                              1.0; // Fully filled
                                                        } else if (double.parse(
                                                                companyDetailedData
                                                                    .avgRating!) >
                                                            index) {
                                                          fillPercentage = double.parse(
                                                                  companyDetailedData
                                                                      .avgRating!) %
                                                              1; // Fractional fill
                                                        }

                                                        // Calculate the width of the filled portion
                                                        double filledWidth = 25
                                                                .h *
                                                            fillPercentage; // 40 is the width of the container

                                                        return Container(
                                                          width: 25.h,
                                                          height: 25.h,
                                                          margin: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          2.7)
                                                              .w,
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        1.0),
                                                            color: const Color
                                                                .fromARGB(
                                                                255,
                                                                198,
                                                                198,
                                                                198), // Grey background color
                                                          ),
                                                          child: Stack(
                                                            children: [
                                                              // The colored part representing the rating
                                                              Container(
                                                                width:
                                                                    filledWidth, // Width based on fill percentage
                                                                height: 25.h,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              1.0),
                                                                  color: controller.getContainerColor(
                                                                      double.parse(
                                                                          companyDetailedData
                                                                              .avgRating!),
                                                                      index),
                                                                ), // Match the height of the outer container
                                                                // Rating color
                                                              ),
                                                              Center(
                                                                child:
                                                                    SvgPicture
                                                                        .asset(
                                                                  IconsConstatns
                                                                      .star,
                                                                  height: 20.h,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  SizedBox(height: 4.h),
                                                  Row(
                                                    textDirection: Get.locale
                                                                ?.languageCode ==
                                                            'ar'
                                                        ? TextDirection.rtl
                                                        : TextDirection.ltr,
                                                    children: [
                                                      placeHolderText(
                                                          text:
                                                              ' ${companyDetailedData!.reviewCount!}',
                                                          fontSize: 22.sp,
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .extraBold),
                                                      SizedBox(
                                                        width: 7.w,
                                                      ),
                                                      placeHolderText(
                                                          text:
                                                              StringAssetsConstants
                                                                  .ratings,
                                                          fontSize: 20.sp,
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .bold),
                                                      placeHolderText(
                                                          text: '  |  ',
                                                          fontSize: 20.sp,
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .bold),
                                                      placeHolderText(
                                                          text: double.parse(
                                                                  companyDetailedData
                                                                      .avgRating!)
                                                              .toString(),
                                                          fontSize: 22.sp,
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .extraBold),
                                                    ],
                                                  ),
                                                  SizedBox(height: 4.h),
                                                ],
                                              ),
                                              Spacer(),
                                              // Right Side Text
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  placeHolderText(
                                                      text: companyDetailedData!
                                                          .name!,
                                                      fontSize: 22.sp,
                                                      fontFamily:
                                                          FontsFamilyAssetsConstants
                                                              .extraBold),
                                                  SizedBox(height: 4.h),
                                                  Row(
                                                    textDirection: Get.locale
                                                                ?.languageCode ==
                                                            'ar'
                                                        ? TextDirection.ltr
                                                        : TextDirection.rtl,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      Container(
                                                        width: 180.w,
                                                        child: placeHolderText(
                                                            text:
                                                                companyDetailedData!
                                                                    .address!,
                                                            fontSize: 16.sp,
                                                            fontFamily:
                                                                FontsFamilyAssetsConstants
                                                                    .light),
                                                      ),
                                                      SizedBox(
                                                        width: 5.w,
                                                      ),
                                                      SvgPicture.asset(
                                                        IconsConstatns.location,
                                                        color: MainColors
                                                            .blackColor,
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 20.h),
                                        // Second Part: Percentage Rate Component
                                        PercentageRateComponent(
                                          companyId: companyId!,
                                          maxPercStar:
                                              companyDetailedData!.maxPerStar!,
                                          starCountsList:
                                              companyDetailedData!.starCounts!,
                                        ),

                                        SizedBox(height: 30.h),
                                        // Third Part: Text on Left and Right
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 8.w),
                                              child: Row(
                                                textDirection:
                                                    Get.locale?.languageCode ==
                                                            'ar'
                                                        ? TextDirection.ltr
                                                        : TextDirection.rtl,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      Get.to(AllReviewsView(
                                                          companyId:
                                                              companyDetailedData!
                                                                  .companyId!,
                                                          rating:
                                                              percentageRateController
                                                                  .maxRating
                                                                  .value));
                                                    },
                                                    child: Container(
                                                      height: 20.h,
                                                      width: 60.w,
                                                      child: Row(
                                                        children: [
                                                          placeHolderText(
                                                              text:
                                                                  StringAssetsConstants
                                                                      .more,
                                                              fontSize: 16.sp,
                                                              fontFamily:
                                                                  FontsFamilyAssetsConstants
                                                                      .light),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        3),
                                                            child: placeHolderText(
                                                                color: Color
                                                                    .fromARGB(
                                                                        255,
                                                                        0,
                                                                        0,
                                                                        0),
                                                                text:
                                                                    '(${companyDetailedData.reviewCount})',
                                                                fontSize: 16.sp,
                                                                fontFamily:
                                                                    FontsFamilyAssetsConstants
                                                                        .light),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  placeHolderText(
                                                      text:
                                                          StringAssetsConstants
                                                              .ratings,
                                                      fontSize: 19.sp,
                                                      fontFamily:
                                                          FontsFamilyAssetsConstants
                                                              .extraBold),
                                                ],
                                              ),
                                            ),
                                            Obx(() {
                                              if (controller
                                                  .onLoadingFiltredReviews
                                                  .value) {
                                                // Display shimmer when loading
                                                return Center(
                                                  child: Column(
                                                    children: [
                                                      SizedBox(height: 20.h),
                                                      ReviewShimmerComponent(),
                                                      ReviewShimmerComponent(),
                                                    ],
                                                  ),
                                                );
                                              }

                                              if (!controller
                                                      .onLoadingFiltredReviews
                                                      .value &&
                                                  controller.reviews.isEmpty) {
                                                return Container(
                                                  height: 175.h,
                                                  width: 150.w,
                                                  child: RobotLottieCompoenet(
                                                    text: StringAssetsConstants
                                                        .noReviewsAvailable,
                                                    fontsize: 14,
                                                  ),
                                                );
                                              }
                                              // Access the maxRating value from PercentageRateController
                                              final maxRating =
                                                  percentageRateController
                                                      .maxRating.value;

                                              if (maxRating == null) {
                                                return Text(
                                                  StringAssetsConstants
                                                      .noRatingDataAvailable,
                                                ); // Handle case when no rating is available
                                              } // StringAssetsConstants  .noReviewsAvailable,

                                              // Filter reviews by the selected star rating (maxRating)
                                              final filteredReviews =
                                                  controller.reviews;

                                              if (filteredReviews == []) {
                                                return Text(StringAssetsConstants
                                                    .noReviewsForSelectedRating); // Show message if no reviews match the maxRating
                                              }

                                              // Limit the reviews to two at most
                                              final reviewsToShow =
                                                  filteredReviews
                                                      .take(10)
                                                      .toList();

                                              return ListView.builder(
                                                shrinkWrap: true,
                                                physics:
                                                    NeverScrollableScrollPhysics(),
                                                itemCount: reviewsToShow
                                                    .length, // Limit to 2 or fewer reviews
                                                itemBuilder: (context, index) {
                                                  final Rx<ReviewModel> review =
                                                      reviewsToShow[index].obs;
                                                  return ReviewComponent(
                                                    index: index,
                                                    review: review,
                                                    ownerId: companyDetailedData
                                                        .ownerId!,
                                                    userId: controller
                                                                .userId.value !=
                                                            null
                                                        ? controller
                                                            .userId.value!
                                                        : -1,
                                                  ); // Pass each review to the component
                                                },
                                              );
                                            })
                                          ],
                                        ),
                                        SizedBox(height: 0.h),
                                        // Fourth Part: Circle Avatar and User Info

                                        SizedBox(height: 70.h),
                                        // Fifth Part: Similar to Fourth Part

                                        // Sixth Part: Large Blue Button
                                      ],
                                    ),
                                  ]),
                  ),
                ],
              ),
              Positioned(
                left: 50.w,
                right: 50.w,
                bottom: 10.h,
                child: companyDetailedData.ownerId != controller.userId.value
                    ? AnimatedButton(
                        buttonText: StringAssetsConstants.myrating,
                        onPressed: () {
                          User? user = FirebaseAuth.instance.currentUser;

                          if (user == null) {
                            // If user is signed in, navigate to MainPage
                            Get.to(() => SignInView());
                          } else {
                            // If user is not signed in, navigate to SignInView
                            print(
                                "Owner ID: ${companyDetailedData.ownerId}, User ID: ${controller.userId.value}");

                            Get.to(RateMyExperienceView(
                              companyId: companyDetailedData!.companyId,
                            ));
                          }
                          // Print userId and ownerId values for debugging
                        },
                      )
                    : Container(), // Or SizedBox.shrink() to render nothing if IDs match
              )
            ],
          );
        }),
      ),
    );
  }
}
