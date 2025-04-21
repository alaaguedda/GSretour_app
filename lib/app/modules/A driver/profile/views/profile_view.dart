import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/buttons/toggle_switch.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/delete_acccount_sheet.dart';
import 'package:raynaa_app/app/core/components/others/dialog_component.dart';
import 'package:raynaa_app/app/core/components/others/iconic_text_field.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/google_sign_in_service.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/animation_boom.dart';
import 'package:raynaa_app/app/core/styles/animation_left.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/controllers/account_info_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/controllers/driver_user_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/views/language_selector.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_view.dart';
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class ProfileView extends StatelessWidget {
  final GoogleSignInService googleSignInService = GoogleSignInService();

  final UserController userController = Get.find<UserController>();
  final ImagePicker _picker = ImagePicker();
  ProfileView({Key? key}) : super(key: key);
  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      userController.updateImage(File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    userController.fetchUser();
    bool isActive = userController.currentUser.value!.status! == "active";
    bool isInActive = userController.currentUser.value!.status! == "inactive";

    return Scaffold(
      backgroundColor: MainColors.primaryColor, // Orange background
      body: Stack(
        children: [
          // White Container with rounded corners
          Positioned(
            top: MediaQuery.of(context).size.height * 0.2,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.r),
                  topRight: Radius.circular(30.r),
                ),
              ),
              child: RefreshIndicator(
                color: MainColors.primaryColor,
                backgroundColor: MainColors.whiteColor,
                onRefresh: () async {},
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 120.h),
                      AnimationAllDirection(
                        direction: Direction.up,
                        delay: 300,
                        child: Column(
                          children: [
                            placeHolderText(
                              color: Colors.black,
                              text:
                                  userController.currentUser.value!.name ?? '',
                              fontSize: 28.sp,
                              fontFamily: FontsFamilyAssetsConstants.extraBold,
                            ),
                            placeHolderText(
                              color:
                                  isActive ? MainColors.green : MainColors.red,
                              text: isActive
                                  ? StringAssetsConstants.theAccountIsActivated
                                  : StringAssetsConstants
                                      .theAccountIsInActivated,
                              fontSize: 22.sp,
                              fontFamily: FontsFamilyAssetsConstants.bold,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 6.h,
                      ),
                      AnimationAllDirection(
                          delay: 300,
                          direction: Direction.up,
                          child: placeHolderText(
                              text: StringAssetsConstants.driver,
                              fontSize: 16.sp,
                              fontFamily: FontsFamilyAssetsConstants.light)),
                      SizedBox(height: 40.h),
                      AnimationAllDirection(
                        delay: 500,
                        direction: Direction.right,
                        child: Obx(() {
                          return CustomTextField(
                            labelText: StringAssetsConstants.fullName,
                            initialValue:
                                userController.currentUser.value!.name,
                            onChanged: (value) {
                              userController.fullName.value = value;
                            },
                          );
                        }),
                      ),
                      SizedBox(height: 16.h),
                      AnimationAllDirection(
                        delay: 500,
                        child: Obx(() {
                          return CustomTextField(
                            labelText: StringAssetsConstants.phoneNumber,
                            keyboardType: TextInputType.number,
                            maxLength: 10,
                            initialValue:
                                userController.currentUser.value!.phone!,
                            onChanged: (value) {
                              userController.phoneNumber.value = value;
                            },
                          );
                        }),
                      ),
                      Container(
                        padding: EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ToggleSwitch(),
                          ],
                        ),
                      ),
                      SizedBox(height: 100.h),
                      Obx(() {
                        if (userController.onLoadingUpdateUserProfile.value) {
                          return WaitAnimation();
                        } else {
                          return PrimaryButton(
                            text: StringAssetsConstants.saveEdits,
                            onPressed: () {
                              userController.updateUserProfile();
                            },
                          );
                        }
                      }),
                      SizedBox(
                        height: 18.h,
                      ),
                      Obx(() {
                        if (userController.onLoadingDeleteAccount.value) {
                          return WaitAnimation(
                            color: Colors.red,
                          );
                        } else {
                          return PrimaryButton(
                            color: Colors.red,
                            shadeColor: Colors.red.withOpacity(0.7),
                            text: StringAssetsConstants.deleteAccount,
                            onPressed: () {
                              showDeleteAccountBottomSheet(context,
                                  onPressedConfirm: () {
                                userController.deleteAccount();
                                googleSignInService.signOut();
                              }, onPressedCancel: () {
                                Get.back();
                              });
                            },
                          );
                        }
                      }),
                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Header + Image Picker
          Column(
            children: [
              SizedBox(height: 40.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AnimationAllDirection(
                      direction: Direction.right,
                      delay: 500,
                      child: IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                      ),
                    ),
                    AnimationAllDirection(
                      delay: 500,
                      child: placeHolderText(
                        text: StringAssetsConstants.EditProfile,
                        fontSize: 28.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 40.w),
                  ],
                ),
              ),
              SizedBox(height: 30.h),
              // Avatar Picker on the border
              Center(
                child: AnimationAllDirection(
                  direction: Direction.up,
                  delay: 500,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      GestureDetector(
                        onTap: _pickImage,
                        child: Obx(() {
                          return CircleAvatar(
                            radius: 81.r,
                            backgroundColor: MainColors.primaryColor,
                            child: CircleAvatar(
                              radius: 78.r,
                              backgroundImage: userController
                                          .pickedUserImage.value !=
                                      null
                                  ? FileImage(
                                      userController.pickedUserImage.value!)
                                  : (userController.currentUser.value?.image !=
                                              null
                                          ? NetworkImage(userController
                                              .currentUser.value!.image!)
                                          : const NetworkImage(
                                              'https://via.placeholder.com/150'))
                                      as ImageProvider,
                            ),
                          );
                        }),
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
                                width: 2.w,
                              ),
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
              ),
            ],
          ),
        ],
      ),
    );
  }
}
