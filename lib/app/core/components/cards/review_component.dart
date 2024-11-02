import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';

import 'package:raynaa_app/app/modules/review_page/view/review_detailed_view.dart';

class ReviewComponent extends StatelessWidget {
  // Accept the review data as a parameter
  final ReviewModel review; 
final int ownerId;
  const ReviewComponent({
    Key? key,
    required this.review, // Required review object
    required this.ownerId// Required review object
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to detailed review view when tapped
        Get.to(() => ReviewDetailedView(reviewDetailed: review,ownerId: ownerId,));
      },
      child: Padding(
        padding: EdgeInsets.only(bottom: 10, left: 10, right: 10).r,
        child: Container(
          decoration: BoxDecoration(
            color: MainColors.whiteColor.withOpacity(0.6),
            borderRadius: BorderRadius.circular(15).r,
          ),
          height: 110.h,
          width: 420.w,
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 14.h),
          child: Row(
            textDirection: TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      textDirection: TextDirection.ltr,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 25.h,
                          width: 60.w,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 5,
                                spreadRadius: 0.5,
                                color: Color.fromARGB(32, 48, 48, 48),
                                offset: Offset(0, 1),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(5).r,
                            color: MainColors.whiteColor,
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0,
                                child: Container(
                                  height: 25.h,
                                  width: 30.w,
                                  child: SvgPicture.asset(
                                    IconsConstatns.starSquar,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Row(
                                textDirection: TextDirection.ltr,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    width: 30.w,
                                    child: Center(
                                      child: Text(
                                        review.rating.toString(), // Display rating
                                        style: TextStyle(
                                          fontSize: 15.sp,
                                          fontFamily:
                                              FontsFamilyAssetsConstants.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Text(
                          review.user!.username!, // Display username
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontFamily: FontsFamilyAssetsConstants.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      textDirection: TextDirection.ltr,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          constraints: BoxConstraints(
                            maxWidth: 0.67.sw,
                          ),
                          child: Text(
                            review.review!, // Display comment
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis, // Ensure long comments don't overflow
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontFamily: FontsFamilyAssetsConstants.light,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
              CircleAvatar(
                radius: 30.r,
                backgroundImage: NetworkImage(review.user!.image!), // Display avatar
              ),
            ],
          ),
        ),
      ),
    );
  }
}
