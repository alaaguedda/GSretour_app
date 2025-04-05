import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/dialog_component.dart';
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

  OverlayDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine the alignment based on the language code
    final isArabic = Get.locale?.languageCode == 'ar';
    final alignment = isArabic ? Alignment.bottomRight : Alignment.bottomLeft;

    // Get the system padding to adjust for the notch
    final paddingTop = MediaQuery.of(context).padding.top;

    return GestureDetector(
      onTap: () =>
          Navigator.of(context).pop(), // Dismiss dialog when tapping outside
      child: Stack(
        children: [
          // The transparent backdrop
          Container(
            color:
                Colors.black.withOpacity(0.0), // Transparent background color
          ),
          // The dialog
          AnimationAllDirection(
            direction: isArabic ? Direction.right : Direction.left,
            child: Dialog(
              backgroundColor:
                  Colors.transparent, // Make the dialog background transparent
              insetPadding:
                  EdgeInsets.zero, // Remove padding to make it full screen
              child: Align(
                alignment: alignment, // Align container based on language
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                      colors: [
                        MainColors.primaryColor, // Starting color
                        Color.fromARGB(245, 253, 158, 25), // Ending color
                      ],
                    ),
                    color: Color.fromARGB(255, 233, 154, 63),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(isArabic ? 20.0.r : 0.0),
                      topRight: Radius.circular(isArabic ? 0.0 : 20.0.r),
                    ),
                  ),
                  width: 0.8.sw, // 80% of screen width
                  height: double.infinity,
                  // Add padding to make the container extend beyond the safe area
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: paddingTop), // Adjust for the status bar
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(8.0.r),
                          child: IconButton(
                            onPressed: () =>
                                Navigator.of(context).pop(), // Close dialog
                            icon: Icon(
                              Icons.close,
                              size: 24.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 50.h),
                        // User Info Section
                        Padding(
                          padding: EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Obx(() {
                                if (userController.currentUser.value?.image !=
                                    null) {
                                  return ClipOval(
                                    child: Container(
                                      height: 100.r,
                                      width: 100.r,
                                      child: Image.network(
                                        height: 100.h,
                                        userController
                                            .currentUser.value!.image!,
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
                                      fontFamily:
                                          FontsFamilyAssetsConstants.extraBold,
                                      color: Colors.white,
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    StringAssetsConstants.driver,
                                    style: TextStyle(
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold,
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
                                  text: StringAssetsConstants
                                      .editVehicalInformation,
                                  onPressed: () {
                                    if (userController
                                            .currentUser.value!.truck !=
                                        null) {
                                      Get.to(EditVehicalInformationView());
                                    } else {
                                      print(
                                          'this is the truck ${userController.currentUser.value!.truck}');

                                      // These lines will execute only if truck is null
                                      truckController.fetchcategories();
                                      userController.createTruckState.value =
                                          true;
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
                                svgIconPath: IconsConstatns.list,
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
                                showCustomDialog(context,
                                    dialogText: StringAssetsConstants
                                        .areYouSureYouWantToSignOut,
                                    dialogTextColor: Colors.black,
                                    dialogBackgroundColor: Colors.white,
                                    dialogBorderColor: Colors.black,
                                    buttonText1: StringAssetsConstants.confirm,
                                    buttonTextColor1: Colors.white,
                                    buttonBackgroundColor1:
                                        MainColors.primaryColor,
                                    buttonText2: StringAssetsConstants.cancel,
                                    buttonTextColor2: Colors.black,
                                    onPressedButton1: () async {
                                  try {
                                    await googleSignInService.signOut();
                                    await userController.logoutUser();
                                    Get.offAll(SplashView());
                                  } catch (e) {
                                    print('Error during login');
                                  }
                                }, onPressedButton2: () {
                                  Get.back();
                                });
                              }),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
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
