import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/bottom_sheet_component.dart';
import 'package:raynaa_app/app/core/components/others/dialog_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/services/google_sign_in_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/my_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/my_wallet_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/views/edit_vehical_information_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/views/language_selector.dart';

import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/views/profile_view.dart';
import 'package:raynaa_app/app/modules/policy/views/about_app_view.dart';
import 'package:raynaa_app/app/modules/policy/views/privacy_policy_view.dart';
import 'package:raynaa_app/app/modules/policy/views/terms_of_use_view.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_as_driver_view.dart';
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';

class OverlayDrawer extends StatelessWidget {
  final GoogleSignInService googleSignInService = GoogleSignInService();
  final TruckController truckController = Get.find<TruckController>();
  final UserController userController = Get.find<UserController>();
  // Example User Type
  final String languageCode =
      Get.locale?.languageCode ?? 'ar'; // Get the current language code

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.zero, // Sharp edges
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
            colors: [
              MainColors.primaryColor, // Starting color
              Color.fromARGB(215, 253, 158, 25), // Ending color
            ],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 50.h),
            // User Info Section
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Obx(() {
                    if (userController.currentUser.value?.image != null) {
                      return ClipOval(
                        child: Container(
                          height: 100.r,
                          width: 100.r,
                          child: Image.network(
                            height: 100.h,
                            userController.currentUser.value!.image!,
                            fit: BoxFit
                                .cover, // Ensure the image fits well within the CircleAvatar
                          ),
                        ),
                      );
                    } else {
                      return Container(
                        height: 100.r,
                        width: 100.r,
                        child: Image.asset(
                          height: 100.h,
                          ImagesConstants.driverFace,
                          fit: BoxFit
                              .cover, // Ensure the image fits well within the CircleAvatar
                        ),
                      );
                    }
                  }),
                  SizedBox(width: 16.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userController.currentUser.value!.name,
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.extraBold,
                          color: Colors.white,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        StringAssetsConstants.driverAccount,
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.bold,
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            FadedDivider(
              color: Color.fromARGB(255, 255, 239, 192),
              thickness: 2.3,
              width: 350.w,
            ),

            // Individually Added Rows
            Expanded(
              child: ListView(
                children: [
                  _DrawerRowBuilder(
                    svgIconPath: IconsConstatns.profile,
                    text: StringAssetsConstants.profile,
                    onPressed: () {
                      Get.to(ProfileView());
                    },
                  ),
                  _DrawerRowBuilder(
                    svgIconPath: IconsConstatns.money,
                    text: StringAssetsConstants.wallet,
                    onPressed: () {
                      Get.to(MyWalletView());
                    },
                  ),
                  _DrawerRowBuilder(
                    svgIconPath: IconsConstatns.map,
                    text: StringAssetsConstants.myTrips,
                    onPressed: () {
                      Get.to(MyTripView());
                    },
                  ),
                  _DrawerRowBuilder(
                      svgIconPath: IconsConstatns.car,
                      text: StringAssetsConstants.editVehicalInformation,
                      onPressed: () {
                        if (userController.currentUser.value!.truck != null) {
                          Get.to(EditVehicalInformationView());
                        } else {
                          print(
                              'this is the truck ${userController.currentUser.value!.truck}');

                          // These lines will execute only if truck is null
                          truckController.fetchcategories();
                          userController.createTruckState.value = true;
                          Get.offAll(SignInAsDriverView());
                        }
                      }),
                  _DrawerRowBuilder(
                    svgIconPath: IconsConstatns.conditions,
                    text: StringAssetsConstants.termsOfCondition,
                    onPressed: () {
                      Get.to(TermsOfUseView());
                    },
                  ),
                  _DrawerRowBuilder(
                    svgIconPath: IconsConstatns.about,
                    text: StringAssetsConstants.aboutApp,
                    onPressed: () {
                      Get.to(AboutAppView());
                    },
                  ),
                  _DrawerRowBuilder(
                    svgIconPath: IconsConstatns.privacyPolicy,
                    text: StringAssetsConstants.privacyPolicy,
                    onPressed: () {
                      Get.to(PrivacyPolicyHtmlView());
                    },
                  ),
                  // _DrawerRowBuilder(
                  //   svgIconPath: IconsConstatns.about,
                  //   text: StringAssetsConstants.FAQ,
                  //   onPressed: () {},
                  // ),
                  _DrawerRowBuilder(
                    svgIconPath: IconsConstatns.language,
                    text: StringAssetsConstants.changeLanguage,
                    onPressed: () {
                      showLanguageSelector(context);
                    },
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                placeHolderText(
                    color: Colors.white,
                    text: StringAssetsConstants.version,
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.light),
                    SizedBox(width: 4.w,),
                    placeHolderText(
                    color: Colors.white,
                    text: '1.0.0',
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.light),
              ],
            ),
            FadedDivider(
              color: Color.fromARGB(255, 255, 239, 192),
              thickness: 2.3,
              width: 350.w,
            ),
            Container(
              height: 90.h,
              color: MainColors.transparentColor,
              child: _DrawerRowBuilder(
                  svgIconPath: IconsConstatns.signOut,
                  text: StringAssetsConstants.signout,
                   onPressed: () async {
                    showCustomBottomSheet(
                      context,
                      svgIconPath: IconsConstatns.MyTrip,
                      bottomSheetText:
                          StringAssetsConstants.areYouSureYouWantToSignOut,
                      bottomSheetTextColor: Colors.black,
                      bottomSheetBackgroundColor: Colors.white,
                      buttonText1: StringAssetsConstants.confirm,
                      buttonTextColor1: Colors.white,
                      buttonBackgroundColor1: MainColors.primaryColor,
                      buttonText2: StringAssetsConstants.cancel,
                      buttonTextColor2: MainColors.blackColor,
                      onPressedButton1: () async {
                        try {
                          await googleSignInService.signOut();
                          await userController.logoutUser();
                          Get.offAll(SplashView());
                        } catch (e) {
                          print('Error during login');
                        }
                      },
                      onPressedButton2: () {
                        Get.back(); // Close bottom sheet
                      },
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }
}

class _DrawerRowBuilder extends StatelessWidget {
  final String svgIconPath; // Path for the SVG icon
  final String text; // Text to display in the row
  final VoidCallback onPressed; // Function for the row press action

  const _DrawerRowBuilder({
    required this.svgIconPath,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed, // Call the onPressed function when tapped
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 13.0.h, horizontal: 18.0.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  svgIconPath, // Dynamic SVG path for each row
                  width: 24.w,
                  height: 24.h,
                  color: Colors.white,
                ),
                SizedBox(width: 16.w),
                Text(
                  text, // Dynamic text for each row
                  style: TextStyle(
                    fontFamily: FontsFamilyAssetsConstants.bold,
                    color: Colors.white,
                    fontSize: 18.sp,
                  ),
                ),
              ],
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }
}
