import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/animated_button.dart';
import 'package:raynaa_app/app/core/components/buttons/image_picker_example.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/rating/controllers/rate_my_experience_controllers.dart';

class RateMyExperienceView extends StatefulWidget {
  final int? companyId;

  RateMyExperienceView({required this.companyId});

  @override
  _RateMyExperienceViewState createState() => _RateMyExperienceViewState();
}

class _RateMyExperienceViewState extends State<RateMyExperienceView>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _starScaleAnimation;

  @override
  void initState() {
    super.initState();
    final ratingController = Get.put(RateMyExperienceControllers());

    _controller = AnimationController(
      duration: Duration(milliseconds: 100),
      vsync: this,
    );

    _starScaleAnimation =
        Tween<double>(begin: 1.0, end: 1.2).animate(_controller)
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              _controller.reverse();
            }
          });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _triggerPageAnimations();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _triggerPageAnimations() {
    // Additional animations can be added here as needed
  }

  @override
  Widget build(BuildContext context) {
    final RateMyExperienceControllers ratingController =
        Get.find<RateMyExperienceControllers>();

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              ImagesConstants.background,
              fit: BoxFit.cover,
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 50.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0).r,
                      child: IconButton(
                          onPressed: () {
                            Get.back();
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: MainColors.blackColor,
                            size: 35.w,
                          )),
                    ),
                    placeHolderText(
                      text: StringAssetsConstants.rateExperience,
                      fontSize: 28.sp,
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                    ),
                    SizedBox(width: 60.w),
                  ],
                ),
                SizedBox(height: 60.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    placeHolderText(
                      text: StringAssetsConstants.leaveReview,
                      fontSize: 17.sp,
                      fontFamily: FontsFamilyAssetsConstants.light,
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Obx(() => Container(
                      height: 60.h,
                      width: 330.w,
                      decoration: BoxDecoration(
                        color: MainColors.whiteColor,
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: 2,
                            color: MainColors.blackColor.withOpacity(0.2),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(5, (index) {
                          int selectedIndex =
                              ratingController.selectedStarIndex.value ?? 0;
                          String assetName =
                              _getStarAsset(index, selectedIndex);

                          return GestureDetector(
                            onTap: () {
                              ratingController.updateStarIndex(index + 1);
                              _controller.forward();
                            },
                            child: AnimatedBuilder(
                              animation: _controller,
                              builder: (context, child) {
                                return Transform.scale(
                                  scale: index < selectedIndex
                                      ? _starScaleAnimation.value
                                      : 1.0,
                                  child: child,
                                );
                              },
                              child: SvgPicture.asset(
                                assetName,
                                width: 40.w,
                                height: 40.h,
                              ),
                            ),
                          );
                        }),
                      ),
                    )),
                SizedBox(height: 40.h),
                placeHolderText(
                    text: StringAssetsConstants.describeExperience,
                    fontSize: 17.sp,
                    fontFamily: FontsFamilyAssetsConstants.light),
                SizedBox(height: 20.h),
                Container(
                  height: 180.h,
                  width: 350.w,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(
                      color: Colors.black,
                      width: 1.0,
                    ),
                  ),
                  child: TextField(
                    onChanged: (value) {
                      ratingController.reviewText.value = value;
                    },
                    textDirection: Get.locale?.languageCode == 'ar'
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: FontsFamilyAssetsConstants.light,
                      fontSize: 16.sp,
                    ),
                    cursorColor: Colors.black,
                    maxLines: null,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
                placeHolderText(
                    text: StringAssetsConstants.addPhotos,
                    fontSize: 15.sp,
                    fontFamily: FontsFamilyAssetsConstants.light),
                SizedBox(height: 20.h),
                ImagePickerExample(
                  onImagesPicked: (images) {
                    ratingController.selectedImages.value = images;
                  },
                ),
                SizedBox(height: 40.h),
                Obx(() {
                  bool isLoading = ratingController.onLoadingSubmitReview.value;

                  return AnimatedButton(
                    buttonText: StringAssetsConstants.rateExperience,
                    onPressed: () {
                      // Validation logic
                      if (ratingController.selectedStarIndex.value == null) {
                        SnackBarCustom(
                            title: 'validation ERROR',
                            message: 'please add a rating').show();
                        return;
                      }

                      if (ratingController.reviewText.value == null) {
                        SnackBarCustom(
                            title: 'validation ERROR',
                            message: 'please write a review').show();

                        return;
                      }

                      // If both validations pass, call the submit method
                      ratingController.submitReview(
                          companyId: widget.companyId!);
                    },
                    isLoading: isLoading,
                  );
                }),
                SizedBox(height: 100.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getStarAsset(int index, int selectedIndex) {
    if (index < selectedIndex) {
      switch (selectedIndex) {
        case 1:
          return IconsConstatns.redStar;
        case 2:
        case 3:
          return IconsConstatns.orangeStar;
        default:
          return IconsConstatns.starSquar;
      }
    } else {
      return IconsConstatns.greyStar;
    }
  }

  void _showCustomTopSnackbar(String title, String message) {
    Get.rawSnackbar(
      duration: Duration(milliseconds: 1300),
      title: title,
      message: message,
      snackPosition: SnackPosition.TOP, // Position the Snackbar at the top
      backgroundColor: Color.fromARGB(
          190, 232, 95, 95), // Set to transparent for custom design
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      borderRadius: 10,
      isDismissible: true,

      snackStyle: SnackStyle.FLOATING, // Use floating style for elegance
      overlayBlur: 2, // Add some blur effect in the background
      titleText: Row(
        children: [
          Icon(Icons.error, color: Colors.white), // Add an icon
          SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
      messageText: Text(
        message,
        style: TextStyle(
          color: Colors.white,
          fontSize: 14,
        ),
      ),
      backgroundGradient: LinearGradient(
        colors: [
          Color.fromARGB(255, 244, 102, 92),
          Color.fromARGB(255, 255, 27, 27),
        ], // Gradient colors
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    );
  }
}
