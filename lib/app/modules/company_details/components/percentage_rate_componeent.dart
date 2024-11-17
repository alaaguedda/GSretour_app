import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/percentage_rate_controller.dart';

class PercentageRateComponent extends StatefulWidget {
  final int companyId;
  final int maxPercStar;
  final StarCounts starCountsList;

  PercentageRateComponent({
    required this.companyId,
    required this.maxPercStar,
    required this.starCountsList,
  });

  @override
  _PercentageRateComponentState createState() => _PercentageRateComponentState();
}

class _PercentageRateComponentState extends State<PercentageRateComponent>
    with AutomaticKeepAliveClientMixin {
  final PercentageRateController percentageRateController = Get.put(PercentageRateController());
  final CompanyDetailedController companyDetailedController = Get.put(CompanyDetailedController());

  @override
  bool get wantKeepAlive => true; // Ensures the widget stays alive

  Color _getBarColor(int starCount) {
    if (percentageRateController.isFiveMax.value && starCount == 5) {
      return MainColors.primaryColor;
    } else if (percentageRateController.isFourMax.value && starCount == 4) {
      return MainColors.primaryColor;
    } else if (percentageRateController.isThreeMax.value && starCount == 3) {
      return Colors.orange;
    } else if (percentageRateController.isTwoMax.value && starCount == 2) {
      return Colors.orange;
    } else if (percentageRateController.isOneMax.value && starCount == 1) {
      return Colors.red;
    } else {
      return MainColors.blackColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Call super.build to apply AutomaticKeepAliveClientMixin

    // Reset flags and values if necessary
    percentageRateController.maxRating.value = 0;
    percentageRateController.resetMaxFlags();

    return Obx(() {
      if (widget.starCountsList == []) {
        return Center(child: CircularProgressIndicator());
      }

      return Container(
        height: 175.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: Colors.white.withOpacity(0.7),
        ),
        padding: EdgeInsets.all(12.0).r,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildRatingRow(5, widget.starCountsList.fiveStar,
                percentageRateController.isFiveMax.value, MainColors.primaryColor),
            _buildRatingRow(4, widget.starCountsList.fourStar,
                percentageRateController.isFourMax.value, MainColors.primaryColor),
            _buildRatingRow(3, widget.starCountsList.threeStar,
                percentageRateController.isThreeMax.value, Colors.orange),
            _buildRatingRow(2, widget.starCountsList.twoStar,
                percentageRateController.isTwoMax.value, Colors.orange),
            _buildRatingRow(1, widget.starCountsList.oneStar,
                percentageRateController.isOneMax.value, Colors.red),
          ],
        ),
      );
    });
  }

Widget _buildRatingRow(
      int starCount, int percentage, bool isMax, Color maxColor) {
    // Determine the color based on the star count and max values
    Color barColor = _getBarColor(starCount);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            companyDetailedController.getReviewsByRating(widget.companyId , starCount);
            percentageRateController.updateMaxRating(starCount);
            // Reset all to false
          },
          child: Container(
            width: 20.w,
            height: 20.h,
            decoration: BoxDecoration(
              border: Border.all(
                color: isMax
                    ? maxColor
                    : MainColors.blackColor, // Border color based on max
                width: 2.0,
              ),
              borderRadius: BorderRadius.circular(4.0.r),
            ),
            child: isMax
                ? Center(
                    child: Container(
                      width: 10.w,
                      height: 10.h,
                      decoration: BoxDecoration(
                        color: barColor, // Small box color same as the bar
                        borderRadius: BorderRadius.circular(4.0.r),
                      ),
                    ),
                  )
                : null,
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
        Text(
          starCount.toString(),
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: barColor,
          ),
        ),
        SizedBox(width: 0.0.w),
        placeHolderText(
          text: StringAssetsConstants.stars,
          fontSize: 15.sp,
          fontFamily: FontsFamilyAssetsConstants.extraBold,
          color: barColor,
        ),
        SizedBox(width: 8.0.w),
        Container(
          width: 230.w,
          height: 17.h,
          child: Stack(
            children: [
              // Background grey line
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: Colors.grey[300],
                ),
                width: 230.w,
                height: 17.h,
              ),
              // Animated indicator bar
              Align(
                alignment: Get.locale?.languageCode == 'ar'
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.0, end: percentage.toDouble()),
                  duration: Duration(seconds: 1),
                  curve: Curves.easeOut,
                  builder: (context, value, child) {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        color: barColor,
                      ),
                      height: 17.h,
                      width:
                          value > 0 ? (value * 2.w) + 30.w : (value * 2.w),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 0.0.w),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              height: 25.h,
              width: 60.w,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: percentage * 1),
            
                duration: Duration(seconds: 1),
                builder: (context, value, child) {
                  return Text(
                    textDirection: TextDirection.rtl,
                    // '%${value.toStringAsFixed(0)}',
                    '%${value.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: barColor,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
