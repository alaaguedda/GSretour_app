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
    bool isActive = userController.currentUser.value!.status! == "active";
    bool isInActive = userController.currentUser.value!.status! == "inactive";
    return RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {},
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 40.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.h),
                width: double.infinity,
                color: MainColors.whiteColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    AnimationAllDirection(
                      direction: Direction.right,
                      delay: 500,
                      child: Container(
                        child: IconButton(
                            onPressed: () {
                              Get.back();
                            },
                            icon: Icon(Icons.arrow_back_ios)),
                      ),
                    ),
                    AnimationAllDirection(
                      delay: 500,
                      child: Container(
                        width: 250.w,
                        child: Center(
                          child: placeHolderText(
                              text: StringAssetsConstants.EditProfile,
                              fontSize: 32.sp,
                              fontFamily: FontsFamilyAssetsConstants.extraBold),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 55.w,
                    )
                  ],
                ),
              ),
              Expanded(
                  child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 40.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimationAllDirection(
                          direction: Direction.up,
                          delay: 500,
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0).r,
                                child: GestureDetector(
                                  onTap: _pickImage,
                                  child: Obx(() {
                                    return CircleAvatar(
                                      radius: 81.r,
                                      backgroundColor: MainColors
                                          .primaryColor, // Blue ring color
                                      child: CircleAvatar(
                                        radius: 78
                                            .r, // Slightly smaller radius to show the ring
                                        backgroundImage: userController
                                                    .pickedUserImage.value !=
                                                null
                                            ? FileImage(userController
                                                    .pickedUserImage.value!)
                                                as ImageProvider<Object>
                                            : (userController.currentUser.value?.image !=
                                                    null
                                                ? NetworkImage(userController
                                                        .currentUser
                                                        .value!
                                                        .image!)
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
                      ],
                    ),
                    AnimationAllDirection(
                      direction: Direction.up,
                      delay: 300,
                      child: Container(
                        child: Column(
                          children: [
                            placeHolderText(
                                color: Colors.black.withOpacity(0.5),
                                text: StringAssetsConstants.accountState,
                                fontSize: 19.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                            placeHolderText(
                                color: Colors.black.withOpacity(0.5),
                                text: isActive
                                    ? StringAssetsConstants.active
                                    : StringAssetsConstants.inActive,
                                fontSize: 24.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    AnimationAllDirection(
                      delay: 500,
                      direction: Direction.right,
                      child: Obx(() {
                        return IconicTextField(
                            onChanged: (value) {
                              userController.userName.value = value;
                            },
                            icon: IconsConstatns.list,
                            label: StringAssetsConstants.fullName,
                            hintText: userController.currentUser.value!.name,
                            iconColor: MainColors.primaryColor);
                      }),
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    AnimationAllDirection(
                      delay: 500,
                      child: Obx(() {
                        return IconicTextField(
                            keyboardType: TextInputType.number,
                            maxLength: 10,
                            onChanged: (value) {
                              userController.phoneNumber.value = value;
                            },
                            icon: IconsConstatns.phoneCall,
                            label: StringAssetsConstants.phoneNumber,
                            hintText: userController.currentUser.value!.phone!,
                            iconColor: MainColors.primaryColor);
                      }),
                    ),
                    
                    SizedBox(
                      height: 150.h,
                    ),
                    Obx(() {
                      if (userController.onLoadingUpdateUserProfile.value) {
                        return WaitAnimation();
                      } else {
                        return PrimaryButton(
                            text: StringAssetsConstants.update,
                            onPressed: () {
                              userController.updateUserProfile();
                            });
                      }
                    })
                  ],
                ),
              ))
            ],
          ),
        ));
  }
}
