import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:raynaa_app/app/core/components/others/dialog_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/shimmers/text_image_shimmers.dart';
import 'package:raynaa_app/app/core/components/shimmers/text_shimmer_animation_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/google_sign_in_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/company_details/views/company_detailed_shimmer.dart';
import 'package:raynaa_app/app/modules/profile/controllers/date_picker_controller.dart';
import 'package:raynaa_app/app/modules/profile/controllers/gender_selection_controler.dart';
import 'package:raynaa_app/app/core/components/others/gender_selection_component.dart';
import 'package:raynaa_app/app/modules/profile/controllers/account_info_controller.dart';
import 'package:raynaa_app/app/modules/profile/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_view.dart';

class AccountInfoPage extends StatelessWidget {
  final GoogleSignInService _googleSignInService = GoogleSignInService();
  final GenderController genderController = Get.put(GenderController());
  final UserController userController = Get.put(UserController());
  final AccountInfoController accountInfoController =
      Get.put(AccountInfoController());
  final ImagePicker _picker = ImagePicker();
  final datePickerController = Get.put(DatePickerController());

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      userController.updateImage(File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (userController.isLoadingUser.value &&
        userController.currentUser.value == null) {
      return CompanyDetailedModelShimmer();
    }
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 252, 252),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(
              height: 55.h,
            ),
            AnimationAllDirection(
              direction: Direction.up,
              howFar: 500.h,
              delay: 500,
              child: Container(
                height: 60.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        size: 40.h,
                      ),
                    ),
                    placeHolderText(
                        text: StringAssetsConstants.EditProfile,
                        fontSize: 30.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                    SizedBox(
                      width: 60.w,
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 55.h,
                    ),

                    // CircleAvatar with blue ring and camera icon
                    AnimationAllDirection(
                      direction: Direction.up,
                      delay: 500,
                      howFar: 300.h,
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(4.0).r,
                            child: GestureDetector(
                              onTap: _pickImage,
                              child: Obx(() {
                                return CircleAvatar(
                                  radius: 52.r,
                                  backgroundColor: MainColors
                                      .primaryColor, // Blue ring color
                                  child: CircleAvatar(
                                    radius: 47
                                        .r, // Slightly smaller radius to show the ring
                                    backgroundImage: userController
                                                .pickedFile.value !=
                                            null
                                        ? FileImage(userController.pickedFile
                                            .value!) as ImageProvider<Object>
                                        : (userController
                                                    .currentUser.value?.image !=
                                                null
                                            ? NetworkImage(userController
                                                    .currentUser.value!.image!)
                                                as ImageProvider<Object>
                                            : const NetworkImage(
                                                'https://via.placeholder.com/150')),
                                  ),
                                );
                              }),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: _pickImage,
                              child: Container(
                                width: 40.w,
                                height: 40.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  border: Border.all(
                                      color: MainColors.primaryColor,
                                      width: 2.w),
                                ),
                                child: Icon(
                                  Icons.camera_alt,
                                  color: MainColors.primaryColor,
                                  size: 24.sp,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimationAllDirection(
                      direction: Direction.up,
                      delay: 450,
                      howFar: 300.h,
                      child: Obx(() {
                        return placeHolderText(
                            color: MainColors.primaryColor,
                            text:
                                '${userController.currentUser.value?.username ?? ''}',
                            fontSize: 20.sp,
                            fontFamily: FontsFamilyAssetsConstants.bold);
                      }),
                    ),
                    SizedBox(height: 30.h),
                    AnimationAllDirection(
                      direction: Direction.up,
                      delay: 400,
                      howFar: 300.h,
                      child: Divider(
                        color: MainColors.greyColor,
                        thickness: 0.5.h,
                        endIndent: 50.w,
                        indent: 50.w,
                      ),
                    ),
                    SizedBox(height: 50.h),

                    // Username container
                    AnimationAllDirection(
                      howFar: 500.w,
                      direction: Direction.left,
                      delay: 500,
                      child: Container(
                        height: 75.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: MainColors.greyColor.withOpacity(0.8),
                              width: 0.5.w),
                          borderRadius: BorderRadius.circular(19.r),
                          color: MainColors.whiteColor,
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 5.h,
                              left: Get.locale?.languageCode == 'ar'
                                  ? null
                                  : 16.w,
                              right: Get.locale?.languageCode == 'ar'
                                  ? 16.w
                                  : null,
                              child: Container(
                                color: Colors.white,
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                                child: Text(
                                  StringAssetsConstants.username,
                                  style: TextStyle(
                                    fontFamily: FontsFamilyAssetsConstants.bold,
                                    color: Color.fromARGB(255, 0, 0, 0),
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                      vertical: 4, horizontal: 19)
                                  .r,
                              child: Obx(() {
                                return TextField(
                                  style: TextStyle(
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold),
                                  onChanged: (value) {
                                    userController.userName.value = value;
                                  },
                                  decoration: InputDecoration(
                                    hintText:
                                        '${userController.currentUser.value?.username ?? StringAssetsConstants.enterYourName}',
                                    hintStyle: TextStyle(
                                        fontFamily:
                                            FontsFamilyAssetsConstants.bold,
                                        color: MainColors.greyColor
                                            .withOpacity(0.8)),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.only(top: 24.h),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Phone number container
                    AnimationAllDirection(
                      howFar: 500.w,
                      direction: Direction.right,
                      delay: 500,
                      child: Container(
                        height: 75.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: MainColors.greyColor.withOpacity(0.8),
                              width: 0.5.w),
                          borderRadius: BorderRadius.circular(19.r),
                          color: MainColors.whiteColor,
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 5.h,
                              left: Get.locale?.languageCode == 'ar'
                                  ? null
                                  : 16.w,
                              right: Get.locale?.languageCode == 'ar'
                                  ? 16.w
                                  : null,
                              child: Container(
                                color: Colors.white,
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                                child: Text(
                                  StringAssetsConstants.phoneNumber,
                                  style: TextStyle(
                                    fontFamily: FontsFamilyAssetsConstants.bold,
                                    color: Color.fromARGB(255, 0, 0, 0),
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                      vertical: 4, horizontal: 19)
                                  .r,
                              child: TextField(
                                onChanged: (value) {
                                  userController.mobile.value = value;
                                },
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  hintText:
                                      '${userController.currentUser.value?.mobile ?? StringAssetsConstants.enterYourPhoneNumber}',
                                  hintStyle: TextStyle(
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold,
                                      color: MainColors.greyColor
                                          .withOpacity(0.8)),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.only(top: 24.h),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 30.h),

                    // Gender selector button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => Dialog(
                                insetPadding: EdgeInsets.zero,
                                backgroundColor: Colors.transparent,
                                child: Container(
                                  width: 450.w,
                                  height: 200.h,
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(16.r),
                                  ),
                                  child: GenderSelectionWidget(),
                                ),
                              ),
                            );
                          },
                          child: AnimationAllDirection(
                            howFar: 500.w,
                            direction: Get.locale?.languageCode == 'ar'
                                ? Direction.right
                                : Direction.left,
                            delay: 500,
                            child: Container(
                              height: 80.h,
                              width: 180.w,
                              padding: EdgeInsets.symmetric(
                                  vertical: 5.h, horizontal: 5.w),
                              margin: EdgeInsets.symmetric(horizontal: 0.w),
                              decoration: BoxDecoration(
                                color: MainColors.whiteColor,
                                border: Border.all(
                                    color:
                                        MainColors.greyColor.withOpacity(0.8),
                                    width: 0.5.w),
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(2.0).r,
                                    child: Text(
                                      StringAssetsConstants.selectGender,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontFamily:
                                            FontsFamilyAssetsConstants.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                  Obx(() => Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          userController.selectedGender.value ==
                                                  'male'
                                              ? Icon(
                                                  Icons.male,
                                                  color:
                                                      MainColors.primaryColor,
                                                )
                                              : userController.selectedGender
                                                          .value ==
                                                      'female'
                                                  ? Icon(Icons.female,
                                                      color: Color.fromARGB(
                                                          255, 236, 167, 190))
                                                  : Text(''),
                                          Text(
                                            userController
                                                    .selectedGender.isEmpty
                                                ? StringAssetsConstants
                                                    .noDataSelected
                                                : userController.selectedGender
                                                            .value ==
                                                        'male'
                                                    ? StringAssetsConstants.male
                                                    : userController
                                                                .selectedGender
                                                                .value ==
                                                            'female'
                                                        ? StringAssetsConstants
                                                            .female
                                                        : '',
                                            style: TextStyle(
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .bold,
                                              fontSize: 17.sp,
                                              color: MainColors.greyColor,
                                            ),
                                          ),
                                        ],
                                      )),
                                ],
                              ),
                            ),
                          ),
                        ),
                        AnimationAllDirection(
                          howFar: 500.w,
                          direction: Get.locale?.languageCode == 'ar'
                              ? Direction.left
                              : Direction.right,
                          delay: 500,
                          child: InkWell(
                            onTap: () => datePickerController
                                .selectDate(context), // Show date picker on tap
                            child: Container(
                              height: 80.h,
                              width: 180.w,
                              padding: EdgeInsets.symmetric(
                                  vertical: 5.h, horizontal: 10.w),
                              margin: EdgeInsets.symmetric(horizontal: 0.w),
                              decoration: BoxDecoration(
                                color: MainColors.whiteColor,
                                border: Border.all(
                                    color:
                                        MainColors.greyColor.withOpacity(0.8),
                                    width: 0.5.w),
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    StringAssetsConstants.selectBirthday,
                                    style: TextStyle(
                                        fontSize: 12.sp,
                                        fontFamily:
                                            FontsFamilyAssetsConstants.bold),
                                  ),
                                  SizedBox(height: 0.5.h),
                                  Obx(
                                    () => Text(
                                      datePickerController
                                              .getFormattedDate()
                                              .isEmpty
                                          ? StringAssetsConstants.noDataSelected
                                          : datePickerController
                                              .getFormattedDate(),
                                      style: TextStyle(
                                          fontFamily:
                                              FontsFamilyAssetsConstants.bold,
                                          fontSize: datePickerController
                                                  .getFormattedDate()
                                                  .isEmpty
                                              ? 16.sp
                                              : 22.sp,
                                          color: MainColors.greyColor),
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 70.h),
                    // Save button (unchanged)
                    AnimationAllDirection(
                      howFar: 500.w,
                      direction: Direction.down,
                      delay: 500,
                      child: Padding(
                        padding: EdgeInsets.all(8.0).r,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                userController.updateUser();
                              },
                              child: Container(
                                height: 70.h,
                                width: 240.w,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color.fromARGB(255, 34, 149, 198),
                                      MainColors.primaryColor
                                    ], // Gradient for primary color
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                      25.r), // Rounded corners
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color.fromARGB(255, 90, 153, 212)
                                          .withOpacity(0.8),
                                      offset: Offset(2,
                                          2), // Bottom-right shadow for depth
                                      blurRadius: 8,
                                      spreadRadius: 1, // Blur for soft shadow
                                    ),
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.4),
                                      offset: Offset(-0,
                                          -0), // Top-left shadow for 3D effect
                                      blurRadius: 6,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 30.h,
                                      width: 30.h,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.check_circle, // Delete icon
                                        color: MainColors
                                            .primaryColor, // Red icon color
                                        size: 23.sp,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                   Obx(() {
  return userController.onLoadingUpdateUser.value
      ? Center(
          child: CircularProgressIndicator(
            color: MainColors.whiteColor,
          ),
        )
      : Container(
          child: placeHolderText(
            color: MainColors.whiteColor,
            text: StringAssetsConstants.save,
            fontSize: 30.sp,
            fontFamily: FontsFamilyAssetsConstants.extraBold,
          ),
        );
}),

                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    // Delete account button with icon and adjustments
                    AnimationAllDirection(
                      howFar: 500.w,
                      direction: Direction.down,
                      delay: 550,
                      child: Padding(
                        padding: EdgeInsets.all(8.0).r,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                showCustomDialog(context,
                                    dialogText: StringAssetsConstants
                                        .areYouSureDeleteAccount,
                                    dialogTextColor: MainColors.blackColor,
                                    dialogBackgroundColor:
                                        Color.fromARGB(255, 255, 255, 255),
                                    dialogBorderColor: const Color.fromARGB(
                                        255, 255, 255, 255),
                                    buttonText1: StringAssetsConstants.confirm,
                                    buttonTextColor1: MainColors.whiteColor,
                                    buttonBackgroundColor1: Colors.red,
                                    buttonText2: StringAssetsConstants.cancel,
                                    buttonTextColor2: const Color.fromARGB(
                                        255, 209, 104, 104),
                                    onPressedButton1: () async {
                                  try {
                                    await _googleSignInService.signOut();
                                    Get.offAll(SignInView());
                                  } catch (e) {
                                    print('Error during login');
                                  }
                                }, onPressedButton2: () {});
                                // Define your onTap action here
                              },
                              child: Container(
                                height: 68.h,
                                width: 240.w,
                                // Less width
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color.fromARGB(255, 199, 10, 10),
                                      const Color.fromARGB(255, 248, 73, 61)
                                    ], // Red gradient
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                      25.r), // More border radius
                                  border: Border.all(
                                    color: Colors
                                        .red.shade800, // Darker red border
                                    width: 0.w, // Thick border
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Color.fromARGB(255, 100, 10, 10)
                                            .withOpacity(0.8),
                                        offset: Offset(2,
                                            2), // Shadow right-down for depth
                                        blurRadius: 5,
                                        spreadRadius: 1 // Soft shadow
                                        ),
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.4),
                                      offset: Offset(-4,
                                          -4), // Shadow left-up for 3D effect
                                      blurRadius: 6,
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(2.0).r,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // Icon inside white container
                                      Container(
                                        height: 30.h,
                                        width: 30.h,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.delete, // Delete icon
                                          color: Colors.red, // Red icon color
                                          size: 22.sp,
                                        ),
                                      ),
                                      SizedBox(
                                          width: 5
                                              .w), // Space between icon and text
                                      // Delete account text
                                      placeHolderText(
                                        color: MainColors.whiteColor,
                                        text:
                                            StringAssetsConstants.deleteAccount,
                                        fontSize:
                                            Get.locale?.languageCode == 'ar'
                                                ? 23.sp
                                                : 20.sp,
                                        fontFamily: FontsFamilyAssetsConstants
                                            .extraBold,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
