import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/images/network_image_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/rating/controllers/rate_my_experience_controllers.dart';
import 'package:raynaa_app/app/modules/rating/views/rate_my_experience_view.dart';

class ReviewDetailedView extends StatelessWidget {
  final CompanyDetailedController companyDetailedController =
      Get.put(CompanyDetailedController());
  final RateMyExperienceControllers rateMyExperienceControllers =
      Get.put(RateMyExperienceControllers());
  // Accept the review data as a parameter
  final Rx<ReviewModel> reviewDetailed;
  final bool? isVerified;
  final int? ownerId;
  final int? userId;

  ReviewDetailedView({
    Key? key,
    required this.reviewDetailed,
    required this.ownerId,
    required this.userId,
    this.isVerified,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print('this is owner is :::::::::::::::::: $ownerId');
print('this is user from the last page :::::::::::::: $userId');
    print(
        'this is user is :::::::::::::::::: ${rateMyExperienceControllers.userId.value}');
    double avgRating = (reviewDetailed.value.rating!).toDouble();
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
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0).r,
                          child: Container(
                            height: 50.h,
                            width: 50.w,
                            child: Icon(Icons.arrow_back),
                          ),
                        ),
                      ),
                      // SizedBox(width: 68.w,),

                      Container(
                        width: 300.w,
                        child: Text(
                          textAlign: TextAlign.center,
                          StringAssetsConstants.replyToComment,
                          style: TextStyle(
                            fontSize: 22.sp,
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
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 30.h,
                        ),
                        // Profile Row
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 40.r, // Adjust radius as needed
                              backgroundImage: NetworkImage(reviewDetailed.value
                                  .user!.image), // Replace with your image
                            ),
                            SizedBox(width: 16.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  reviewDetailed.value.user!.username,
                                  style: TextStyle(
                                    fontFamily: FontsFamilyAssetsConstants.extraBold,
                                    fontSize:
                                        24.sp, // Adjust font size as needed
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Container(
                                  width: 180.w,
                                  child: Row(
                                    children: List.generate(
                                      5,
                                      (index) {
                                        // Example rating
                                        double fillPercentage = 0.0;

                                        // Determine the fill percentage based on the rating
                                        if (avgRating >= index + 1) {
                                          fillPercentage = 1.0; // Fully filled
                                        } else if (avgRating > index) {
                                          fillPercentage =
                                              avgRating % 1; // Fractional fill
                                        }

                                        // Calculate the width of the filled portion
                                        double filledWidth = 25.h *
                                            fillPercentage; // 40 is the width of the container

                                        return Container(
                                          width: 25.h,
                                          height: 25.h,
                                          margin: EdgeInsets.symmetric(
                                                  horizontal: 2.7)
                                              .w,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(1.0),
                                            color: const Color.fromARGB(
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
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          1.0),
                                                  color:
                                                      companyDetailedController
                                                          .getContainerColor(
                                                              avgRating, index),
                                                ), // Match the height of the outer container
                                                // Rating color
                                              ),
                                              Center(
                                                child: SvgPicture.asset(
                                                  IconsConstatns.star,
                                                  height: 20.h,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),

                        // Row of Icons

                        SizedBox(height: 30.h),

                        // Huge Text Container
                        Container(
                          width: 400.w,
                          padding: EdgeInsets.all(
                              16.0.r), // Adjust padding as needed
                          color: Colors.transparent, // Background color
                          child: Text(textDirection: TextDirection.rtl,
                            reviewDetailed.value.review!,
                            style: TextStyle(
                              fontFamily: FontsFamilyAssetsConstants.bold,
                              fontSize: 20.sp, // Adjust font size as needed
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),

                        // Horizontal Scrollable Images
                        // Displaying the pictures of the review
                        reviewDetailed.value.pictures!.isEmpty
                            ? SizedBox()
                            : Column(
                                children: [
                                  Text(
                                    StringAssetsConstants.textBelowImages,
                                    style: TextStyle(
                                        fontSize:
                                            16.sp, // Adjust font size as needed
                                        color: Colors.black,
                                        fontFamily:
                                            FontsFamilyAssetsConstants.bold),
                                  ),
                                  SizedBox(
                                    height: 25.h,
                                  ),
                                ],
                              ),
                        reviewDetailed.value.pictures!.isEmpty
                            ? SizedBox()
                            : SizedBox(
                                height:
                                    150.h, // Set a height for the image list
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: reviewDetailed.value.pictures!
                                      .length, // Get the length of pictures
                                  itemBuilder: (context, index) {
                                    return Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: GestureDetector(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return Dialog(
                                                  backgroundColor: Colors
                                                      .transparent, // Makes the dialog background transparent
                                                  child: GestureDetector(
                                                    onTap: () => Navigator.of(
                                                            context)
                                                        .pop(), // Close dialog on tap
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.r),
                                                        image: DecorationImage(
                                                          image: NetworkImage(
                                                              reviewDetailed
                                                                      .value
                                                                      .pictures![
                                                                  index]),
                                                          fit: BoxFit
                                                              .contain, // Display the full image
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child: Container(
                                            height: 150.h,
                                            width: 150.w,
                                            margin:
                                                EdgeInsets.only(right: 16.w),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8.r),
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                    reviewDetailed.value
                                                        .pictures![index]),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ));
                                  },
                                ),
                              ),

                        reviewDetailed.value.pictures!.isEmpty
                            ? SizedBox()
                            : SizedBox(height: 20.h),

                        // Text Field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 5.h,
                            ),
                            Obx(() {
                              if (!companyDetailedController
                                      .onLoadingCompanyDetailed.value &&
                                  reviewDetailed.value.reply == null && userId == ownerId) {
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 20)
                                          .w,
                                  child: Container(
                                    child: TextField(
                                      style: TextStyle(
    fontFamily: FontsFamilyAssetsConstants.light, // Font for entered text
    color: Colors.black, // Set text color if needed
    fontSize: 16, // Adjust size as needed
  ),
                                      onChanged: (value) {
                                        rateMyExperienceControllers
                                            .replyText.value = value;
                                      },
                                      decoration: InputDecoration(
                                        
                                        hintText: StringAssetsConstants
                                            .replytoComment,
                                        hintStyle: TextStyle(
                                          fontFamily:
                                              FontsFamilyAssetsConstants.bold,
                                          color: const Color.fromARGB(
                                              255, 0, 0, 0),
                                        ),
                                        border: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            strokeAlign: 0,
                                            color: Colors.black,
                                          ),
                                        ),
                                        suffixIcon: IconButton(
                                          icon: rateMyExperienceControllers
                                                  .onLoadingSubmitReply.value
                                              ? CircularProgressIndicator(
                                                  color: Colors.black,
                                                )
                                              : Icon(
                                                  Icons.send,
                                                  color: Colors.black,
                                                ),
                                          onPressed: () {
                                            rateMyExperienceControllers
                                                .submitReply(
                                              companyId: reviewDetailed
                                                  .value.companyId!,
                                              reviewId:
                                                  reviewDetailed.value.id!,
                                            )
                                                .then((value) {
                                              if (value == true) {
                                                // Update the reviewDetailed.value.reply directly
                                                reviewDetailed.value.reply =
                                                    rateMyExperienceControllers
                                                        .replyText.value;
                                              }
                                            });
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              } else {
                                return Container();
                              }
                            }),
                            SizedBox(height: 50.h),
                            // Display the reply component immediately after the user submits a reply
                            Obx(() {
                              if (reviewDetailed.value.reply != null) {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    width: 400.w,
                                    padding: EdgeInsets.all(8.0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20.r),
                                      color: MainColors.whiteColor
                                          .withOpacity(0.5),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(width: 3.w),
                                            CircleAvatar(
                                              radius: 30.r,
                                              backgroundImage: NetworkImage(
                                                "${companyDetailedController.avielableCompanyDetailed()!.logoPath}",
                                              ),
                                            ),
                                            SizedBox(width: 10.w),
                                            Expanded(
                                              child: placeHolderText(
                                                text:
                                                    "${companyDetailedController.avielableCompanyDetailed()!.name}",
                                                fontSize: 18.sp,
                                                fontFamily:
                                                    FontsFamilyAssetsConstants
                                                        .bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 8.h),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10.w),
                                          child: Text(
                                            reviewDetailed.value.reply!,
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .bold,
                                            ),
                                            softWrap: true,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              } else {
                                return Container();
                              }
                            }),
                          ],
                        ),
                        SizedBox(height: 70.h),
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
