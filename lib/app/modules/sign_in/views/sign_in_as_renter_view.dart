import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'dart:io';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/image_picker_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/modules/A%20renter/renter_main_page.dart';
import 'package:raynaa_app/app/modules/policy/controllers/privacy_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/signin_as_driver_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/signin_as_renter_controller.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class SignInAsRenterView extends StatelessWidget {
  // Instantiate the controller
  final PrivacyController privacyController = Get.put(PrivacyController());

  final UserController controller = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
              colors: [
                MainColors.primaryColor, // Orange color
                MainColors.shadeColor, // Light orange color
              ],
            ),
          ),
        ),
        title: Text(
          StringAssetsConstants.signInSteps,
          style: TextStyle(
            fontFamily: FontsFamilyAssetsConstants.extraBold,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {},
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Step Circles

            SizedBox(height: 20.h),

            // Stepper Content (Different Widgets for each step)
            Expanded(
              child: SingleChildScrollView(child: _buildStep()),
            ),

            Obx(() {
              if (controller.onLoadingUpdateUser.value) {
                return WaitAnimation();
              } else {
                return PrimaryButton(
                  text: StringAssetsConstants.next,
                  width: double.infinity,
                  height: 60.h,
                  onPressed: controller.nextStep,
                );
              }
            }),
          ],
        ),
      ),
    );
  }

  // Step 1: Text Fields

  // Step 2: Radio Buttons

  // Step 3: Large Text and Radio Button
  Widget _buildStep() {
    // Initialize the controller

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 12.h,
        ),
        // Top Text
        CustomTextField(
          onChanged: (value) {
            controller.fullName.value = value;
          },
          labelText: StringAssetsConstants.fullName,
        ),
        SizedBox(
          height: 15.h,
        ),
        CustomTextField(
          maxLength: 10,
          onChanged: (value) {
            controller.phoneNumber.value = value;
          },
          labelText: StringAssetsConstants.phoneNumber,
        ),
        SizedBox(
          height: 32.h,
        ),
        Row(
          children: [
            SizedBox(
              width: 26.w,
            ),
            placeHolderText(
                color: MainColors.greyColor,
                text: StringAssetsConstants.addIdCard,
                fontSize: 20.sp,
                fontFamily: FontsFamilyAssetsConstants.bold)
          ],
        ),
        SizedBox(
          height: 8.h,
        ),
        ImagePickerComponent(
          initialSvg: ImagesConstants.idCard,
          componentKey: StorageKeysConstants.renterIdCard,
          onImagePicked: (File? image) {
            if (image != null) {
              controller.IdCard.value = image;
            }
          },
        ),
        SizedBox(
          height: 32.h,
        ),
        Row(
          children: [
            SizedBox(
              width: 26.w,
            ),
            placeHolderText(
                color: MainColors.greyColor,
                text: StringAssetsConstants.selfieWithIdCard,
                fontSize: 20.sp,
                fontFamily: FontsFamilyAssetsConstants.bold)
          ],
        ),
        SizedBox(
          height: 8.h,
        ),
        ImagePickerComponent(
          initialSvg: ImagesConstants.selfieWithCard,
          componentKey: StorageKeysConstants.renterSelfie,
          onImagePicked: (File? image) {
            if (image != null) {
              controller.selfieIdCard.value = image;
            }
          },
        ),
        SizedBox(
          height: 32.h,
        ),
        // Top Text
        Obx(() {
  return controller.isSignInWithPhoneNumber.value
      ? Column(
          children: [
            CustomTextField(
              labelText: StringAssetsConstants.password,
            ),
            SizedBox(height: 15.h),
            CustomTextField(
              labelText: StringAssetsConstants.confirmPassword,
            ),
          ],
        )
      : Container(); // Or use: SizedBox.shrink()
}),

        SizedBox(
          height: 15.h,
        ),
        placeHolderText(
            text: 'شروط الإستخدام',
            fontSize: 20.sp,
            fontFamily: FontsFamilyAssetsConstants.bold),
        SizedBox(height: 20.h),

        // Scrollable Container
        Container(
          width: 0.9.sw,
          height: 0.3.sh, // 70% of screen height
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Obx(() {
              if (privacyController.isLoadingtermsOfUseHtml.value) {
                return WaitAnimation();
              } else {
                return Html(
                  data: privacyController.termsOfUseHtml.value,
                  style: {
                    "body": Style(
                      fontFamily: FontsFamilyAssetsConstants.bold,
                      fontSize: FontSize(15.sp),
                      color: Colors
                          .black, // Ensure content is visible on the background
                    ),
                  },
                );
              }
            }),
          ),
        ),
        SizedBox(height: 20.h),

        // Outlined Box with Clickable Toggle
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              StringAssetsConstants.iConfirmIHaveReadTheTermsOfCondition,
              style: TextStyle(
                  fontSize: 16.sp, fontFamily: FontsFamilyAssetsConstants.bold),
            ),
            SizedBox(width: 10.w),
            Obx(() => GestureDetector(
                  onTap: () {
                    controller.confirmation.value =
                        !controller.confirmation.value;
                  },
                  child: Container(
                    width: 30.w,
                    height: 30.w,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromARGB(255, 0, 0, 0),
                          width: 2.w),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: controller.confirmation.value
                        ? Center(
                            child: Container(
                              width: 20.w,
                              height: 20.w,
                              color: Colors.orange,
                            ),
                          )
                        : null,
                  ),
                )),
          ],
        ),
        SizedBox(
          height: 50.h,
        )
      ],
    );
  }
}
