import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/shimmers/review_componenet_shimer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/components/cards/review_component.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/percentage_rate_controller.dart';
import 'package:raynaa_app/app/modules/review_page/controllers/review_controller.dart';

class AllReviewsView extends StatelessWidget {
  final int companyId;
  final int rating;
  final CompanyDetailedController companyDetailedController =
      Get.put(CompanyDetailedController());
  final PercentageRateController percentageRateController =
      Get.put(PercentageRateController());

  AllReviewsView({required this.companyId, required this.rating});

  @override
  Widget build(BuildContext context) {
    companyDetailedController.allReviews.clear();
    percentageRateController.updateMaxRating(rating);
    var preChooseRating = percentageRateController.maxRating.value;
    companyDetailedController.getAllReviewsByRating(companyId, rating);
    if (companyDetailedController.selectedRating.value == 0) {
      companyDetailedController.updateSelectedRating(preChooseRating);
      companyDetailedController.getAllReviewsByRating(
          companyId, preChooseRating);
    }
    var companyDetailedData =
        companyDetailedController.avielableCompanyDetailed.value;
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: SvgPicture.asset(
              ImagesConstants.background,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0).r,
            child: Column(
              children: [
                // Header Section
                Padding(
                  padding: EdgeInsets.all(4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 70.h),
                      Row(
                        textDirection: TextDirection.ltr,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: 25.w),
                          placeHolderText(
                              text: StringAssetsConstants.allRatings,
                              fontSize: 30.sp,
                              fontFamily: FontsFamilyAssetsConstants.bold),
                          GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(4.0).w,
                              child: Container(
                                child: SvgPicture.asset(
                                  IconsConstatns.arrowRight,
                                  color: MainColors.blackColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                    ],
                  ),
                ),

                // Rating Filters Row
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10).r,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(5, (index) {
                      return Obx(() {
                        int rating = index + 1;
                        // Determine selected state based on preChooseRating for the first load
                        bool isSelected =
                            percentageRateController.maxRating.value == rating;
                        return GestureDetector(
                          onTap: () {
                            companyDetailedController.getAllReviewsByRating(
                                companyId, rating);
                            companyDetailedController
                                .updateSelectedRating(rating);
                            percentageRateController.maxRating.value = rating;
                          },
                          child: reviewRatingFilter(
                            rating:
                                rating, // Use the actual rating value for display
                            isSelected: isSelected,
                          ),
                        );
                      });
                    }),
                  ),
                ),

                // Reviews List
                Expanded(
                  child: SingleChildScrollView(
                    child: Obx(() {
                      if (companyDetailedController
                          .onLoadingAllFiltredReviews.value) {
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

                      if (!companyDetailedController
                              .onLoadingAllFiltredReviews.value &&
                          companyDetailedController.allReviews.isEmpty) {
                        // No reviews available
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 20.h),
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
                                  StringAssetsConstants
                                      .noReviewsAvailableInThisRating,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize:
                                        18.sp, // Adjust font size as needed
                                    fontFamily: FontsFamilyAssetsConstants.bold,
                                    color: Colors.grey[700],
                                  ),
                                ),
                                SizedBox(height: 5.h),
                                Text(
                                  StringAssetsConstants.tryAnotherRating,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize:
                                        14.sp, // Adjust font size as needed
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      // Display reviews filtered by selected rating
                      final reviewsToShow =
                          companyDetailedController.allReviews.toList();
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: reviewsToShow.length,
                        itemBuilder: (context, index) {
                          final Rx<ReviewModel> review =
                              reviewsToShow[index].obs;
                          return ReviewComponent(
                            index: index,
                            review: review,
                            ownerId: companyDetailedData!.ownerId!,
                            userId: companyDetailedController.userId.value ??
                                -1, // Replace 0 with an appropriate default
                          );
                        },
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget reviewRatingFilter({required int rating, required bool isSelected}) {
  Color getColorForRating(int rating) {
    if (rating == 1) {
      return Colors.red;
    } else if (rating == 2 || rating == 3) {
      return Colors.orange;
    } else {
      return MainColors.primaryColor;
    }
  }

  Color borderColor = getColorForRating(rating);
  Color backgroundColor =
      isSelected ? borderColor : Color.fromARGB(190, 255, 255, 255);
  Color textColor = isSelected ? MainColors.whiteColor : borderColor;

  return Container(
    width: 78.w,
    height: 60.h,
    decoration: BoxDecoration(
      border: Border.all(color: borderColor, width: 2.8.w),
      borderRadius: BorderRadius.circular(20).r,
      color: backgroundColor,
    ),
    child: Padding(
      padding: const EdgeInsets.all(10.0).r,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          placeHolderText(
            color: textColor,
            text: rating.toString(),
            fontSize: 25.sp,
            fontFamily: FontsFamilyAssetsConstants.extraBold,
          ),
          SizedBox(width: 5.w),
          SvgPicture.asset(
            IconsConstatns.raynaaLikStar,
            height: 25.h,
            color: textColor,
          ),
        ],
      ),
    ),
  );
}
