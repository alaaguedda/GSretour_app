import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';

import 'package:raynaa_app/app/modules/review_page/view/review_detailed_view.dart';

class ReviewComponent extends StatelessWidget {
  // Accept the review data as a parameter
  final Rx<ReviewModel> review; 
  final CompanyController companyController = Get.put(CompanyController());
final int ownerId;
final int index;
   ReviewComponent({
    Key? key,
    required this.index,
    required this.review, // Required review object
    required this.ownerId// Required review object
  }) : super(key: key);
  

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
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
                  width: 55.w,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          blurRadius: 5,
                          spreadRadius: 0.5,
                          color: Color.fromARGB(86, 48, 48, 48),
                          offset: Offset(0, 1)),
                    ],
                    borderRadius: BorderRadius.circular(5).r,
                    color: MainColors.whiteColor,
                  ),
                  child: Stack(
                    children: [
                      // Positioning the star square on the left half
                      Positioned(
                        left: 0,
                        child: Container(
                          width: 25.w,
                          height: 25.h,
                          color:
                              companyController.getRatingColor(review.value.rating!.toDouble()),
                          child: Padding(
                            padding: const EdgeInsets.all(1.0).h,
                            child: Center(
                              child: Container(
                                height: 20.h,
                                width: 20
                                    .w, // Half of the parent container's width
                                child: SvgPicture.asset(
                                  IconsConstatns.star,
                                  fit: BoxFit
                                      .cover, // Ensures the image covers the left half
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Centering the rating number on the right half
                      Positioned(
                        right: 10.w,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: Text(
                            review.value.rating.toString(),
                            style: TextStyle(
                                fontSize:
                                    15.sp, // Adjust the font size as needed
                                fontFamily: FontsFamilyAssetsConstants.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),////////////////
                        Text(
                          review.value.user!.username!, // Display username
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
                            review.value.review!, // Display comment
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
                backgroundImage: NetworkImage(review.value.user!.image!), // Display avatar
              ),
            ],
          ),
        ),
      ),
    );
  }
}
