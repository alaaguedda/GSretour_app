import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:raynaa_app/app/core/components/buttons/sign_in_button_component.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/google_sign_in_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/modules/A%20renter/renter_main_page.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/my_wallet_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/choose_account_type_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/mobile_signin_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_as_driver_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_as_renter_view.dart';
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class SignInView extends StatelessWidget {
  final GoogleSignInService _googleSignInService = GoogleSignInService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  MainColors.shadeColor, // Top with 80% opacity
                  MainColors.primaryColor, // Middle with full opacity
                  MainColors.primaryColor, // Bottom with 80% opacity
                ],

                stops: [0.0, 0.5, 1.0], // Define where each color should appear
              ),
            ),
          ),
          Column(
            children: [
              SizedBox(height: 120.h),
              // Logo at the center
              SvgPicture.asset(
                IconsConstatns.splashLogo,
                width: 140.w,
                height: 140.h,
              ),
              SizedBox(height: 100.h),
              // Welcome text
              Column(
                children: [
                  Text(
                    StringAssetsConstants.welcome,
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  TypingText(
                    text :StringAssetsConstants.chooseLogin,
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.bold,
                      fontSize: 16.sp,
                      color: MainColors.blackColor,
                    ),
                    duration:  const Duration(milliseconds: 100),
                  ),
                ],
              ),
              SizedBox(height: 60.h),
              // Buttons for sign-in options
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SignInButtonComponent(
                      height: 63.h,
                      width: 350.w,
                      logo: IconsConstatns.google,
                      logoSize: 36.h,
                      text: StringAssetsConstants.continueWithGoogle,
                      borderRadius: 40.r,
                      onPressed: (){
                        Get.to(RenterMainPage());
                      },
                      // onPressed: () async {
                      //   await _performGoogleSignIn(context);
                      // },
                    ),
                    SizedBox(height: 20.h),
                    SignInButtonComponent(
                      height: 63.h,
                      width: 350.w,
                      logo: IconsConstatns.apple,
                      logoSize: 36.h,
                      text: StringAssetsConstants.continueWithApple,
                      borderRadius: 40.r,
                      onPressed: ()  {
                        Get.to(MyWalletView());
                      },
                    ),
                    SizedBox(height: 20.h),
                    SignInButtonComponent(
                      height: 63.h,
                      width: 350.w,
                      logo: IconsConstatns.phone,
                      logoSize: 36.h,
                      text: StringAssetsConstants.continueWithPhone,
                      borderRadius: 40.r,
                      onPressed: ()  {
                        Get.to(MobileSigninView());
                      },
                    ),
                    SizedBox(height: 20.h),
                    GestureDetector(
                      onTap: () {
                        Get.to(MainPage());
                      },
                      child: Text(
                       StringAssetsConstants.continueAsGuest,
                        style: TextStyle(
                          color: MainColors.whiteColor,
                          fontSize: 18.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold,
                          
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Bottom text
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                width: double.infinity,
              ),
              SizedBox(height: 10.h),
            ],
          ),
          // SVG at the bottom
          AnimationAllDirection(
            direction: Direction.down,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SvgPicture.asset(
                ImagesConstants
                    .bottomTruck, // Replace with your actual SVG asset path
                width: double.infinity,
                height: 125.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _performGoogleSignIn(BuildContext context) async {
    // Show progress indicator while signing in
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(child: CircularProgressIndicator()),
    );

    // Perform Google Sign-In
    final user = await _googleSignInService.signInWithGoogle();

    // Hide progress indicator
    Navigator.of(context).pop();

    if (user != null) {
      // Successful sign-in, redirect to Main Page or Splash Screen
      Get.offAll(SplashView()); // Adjust to your splash screen widget
    } else {
      // Handle sign-in failure
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Sign-In Failed. Please try again.'),
        duration: Duration(seconds: 3), // Customize duration
      ));
    }
  }
}
