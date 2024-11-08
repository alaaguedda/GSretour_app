import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:raynaa_app/app/core/components/buttons/sign_in_button_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/services/google_sign_in_service.dart';
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/main_page.dart';

class SignInView extends StatelessWidget {
  final GoogleSignInService _googleSignInService = GoogleSignInService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.center,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              MainColors.primaryColor,
            ],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 60.h),
            Expanded(
              child: Center(
                child: SvgPicture.asset(
                  ImagesConstants.raynaaWriting,
                  width: 50.w,
                  height: 50.h,
                ),
              ),
            ),
            SizedBox(height: 60.h),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'مرحبا بك',
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'إختر طريقة لتسجيل الدخول',
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.bold,
                      fontSize: 16.sp,
                      color: MainColors.blackColor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 110.h),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SignInButtonComponent(
                    height: 63.h,
                    width: 350.w,
                    logo: IconsConstatns.google,
                    logoSize: 36.h,
                    text: 'Continue with Google',
                    borderRadius: 40.r,
                    onPressed: () async {
                      // Show progress indicator while signing in
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) =>
                            Center(child: CircularProgressIndicator()),
                      );

                      // Perform Google Sign-In
                      final user =
                          await _googleSignInService.signInWithGoogle();

                      // Hide progress indicator
                      Navigator.of(context).pop();

                      if (user != null) {
                        // Successful sign-in, redirect to Main Page or Splash Screen
                        Get.offAll(() =>
                            MainPage()); // Adjust to your splash screen widget
                      } else {
                        // Handle sign-in failure
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text('Sign-In Failed. Please try again.'),
                          duration: Duration(seconds: 3), // Customize duration
                        ));
                      }
                    },
                  ),
                  SizedBox(
                    height: 40.h,
                  ),
                  GestureDetector(
                    onTap: (){
                      Get.back();
                    },
                    child: Container(
                      child: Text(
                        'واصل كضيف',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 100.h),
            Expanded(
              child: Container(
                width: 300.w,
                child: Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'من خلال تسجيل الدخول باستخدام حسابك، فإنك توافق على شروط الخدمة و سياسة الخصوصية.',
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.bold,
                      fontSize: 12.sp,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
