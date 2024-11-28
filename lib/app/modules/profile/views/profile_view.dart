import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/dialog_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/google_sign_in_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/animation_boom.dart';
import 'package:raynaa_app/app/core/styles/animation_left.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/category/controllers/category_controller.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/modules/profile/controllers/account_info_controller.dart';
import 'package:raynaa_app/app/modules/profile/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/profile/views/account_info_view.dart';
import 'package:raynaa_app/app/modules/profile/views/call_us_view.dart';
import 'package:raynaa_app/app/modules/profile/views/language_selector.dart';
import 'package:raynaa_app/app/modules/profile/views/my_company_view.dart';
import 'package:raynaa_app/app/modules/profile/views/share_company.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_view.dart';
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';
import 'package:raynaa_app/main_page.dart';

class ProfileView extends StatelessWidget {
  User? user = FirebaseAuth.instance.currentUser;
  final GoogleSignInService _googleSignInService = GoogleSignInService();

  final CompanyController companyController = Get.put(CompanyController());
  final CompanyDetailedController companyDetailedController =
      Get.put(CompanyDetailedController());
  final UserController userController = Get.put(UserController());
  final AccountInfoController accountInfoController =
      Get.put(AccountInfoController());

  ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: MainColors.primaryColor,
      backgroundColor: MainColors.whiteColor,
      onRefresh: () async {
        userController.fetchUser();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 148, 220, 251), // Start with blue
                  Colors.white, // Fade to white
                ],
                begin: Alignment.topCenter,
                end: Alignment(0.0, -0.0),
                stops: [0, 0.4], // 10% blue, 90% white
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: 80.h),
                // Header with Profile Picture (No Gradient)
                Container(
                  height: 200.h,
                  color: const Color.fromARGB(0, 21, 101, 192),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          Obx(() {
                            return CircleAvatar(
                              radius: 47
                                  .r, // Slightly smaller radius to show the ring
                              backgroundImage: userController
                                          .currentUser.value !=
                                      null
                                  ? NetworkImage(
                                      userController.currentUser.value!.image!)
                                  : NetworkImage(
                                      'https://via.placeholder.com/150'),
                            );
                          }),
                          Positioned(
                            bottom: 0,
                            right: 4.w,
                            child: CircleAvatar(
                              radius: 15.r,
                              backgroundColor: MainColors.primaryColor,
                              child: IconButton(
                                icon: const Icon(Icons.edit,
                                    size: 15, color: Colors.white),
                                onPressed: () {},
                              ),
                            ),
                          ),
                          Positioned(
                              bottom: 0.h,
                              child: GestureDetector(
                                  onTap: () {
    if (user == null) {
      Get.to(SignInView());
    } else {
      userController.pickedFile.value = null;
      Get.to(AccountInfoPage());
      userController.fetchUser();
    }
  },
                                  child: Container(
                                    height: 200.h,
                                    width: 200.w,
                                    color: Color.fromARGB(0, 0, 0, 0),
                                  )))
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Obx(() {
                      return Text(
                        userController.currentUser.value != null
                            ? userController.currentUser.value!.username ?? ''
                            : '',
                        style: TextStyle(fontSize: 18.sp,fontFamily: FontsFamilyAssetsConstants.bold),
                      );
                    }),
                      // Text(
                      //   'عدد التقييمات :',
                      //   style: TextStyle(
                      //     color: const Color.fromARGB(179, 0, 0, 0),
                      //     fontSize: 14.sp,
                      //     fontFamily: FontsFamilyAssetsConstants.bold,
                      //   ),
                      // ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                // Share Post Button (Blue Background, No Shadow)
                BoomAnimation(
                  duration: 500,
                  child: GestureDetector(
                    onTap: () {
                      User? user = FirebaseAuth.instance.currentUser;

                      if (user == null) {
                        // If user is signed in, navigate to MainPage
                        Get.to(() => SignInView());
                      } else {
                        // If user is not signed in, navigate to SignInView

                        Get.to(ShareCompanyView());
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          vertical: 12.h, horizontal: 30.w),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              Color.fromARGB(255, 33, 145, 194),
                              Color.fromARGB(255, 95, 185, 224)
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                        color: MainColors.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromARGB(255, 27, 121, 161)
                                .withOpacity(0.5),
                            offset: Offset(2, 2),
                            blurRadius: 12.r,
                            spreadRadius: 1.r,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add_box, color: Colors.white),
                          SizedBox(width: 10.w),
                          Text(
                            StringAssetsConstants.shareCompany,
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: FontsFamilyAssetsConstants.bold,
                              fontSize: 16.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20.h),

                // Gray Container with Two Buttons
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(240, 255, 255, 255),
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: Column(
                    children: [
                      AnimationAllDirection(
                        delay: 300,
                        direction: Get.locale?.languageCode == 'ar'
                            ? Direction.right
                            : Direction.left,
                        howFar: 300,
                        child: buildProfileButton(
                            StringAssetsConstants.accountInformation,
                            Icons.person, () {
                          User? user = FirebaseAuth.instance.currentUser;

                          if (user == null) {
                            // If user is signed in, navigate to MainPage
                            Get.to(() => SignInView());
                          } else {
                            userController.pickedFile.value =null;
                            Get.to(AccountInfoPage());
                            userController.fetchUser();
                          }
                        }),
                      ),
                      Divider(color: Colors.grey.shade400),
                      AnimationAllDirection(
                          delay: 350,
                          direction: Get.locale?.languageCode == 'ar'
                              ? Direction.right
                              : Direction.left,
                          howFar: 300,
                          child: buildProfileButton(
                              StringAssetsConstants.myPosts,
                              Icons.my_library_books, () {
                            companyController.fetchMyCompanies();
                            Get.to(MyCompanyView());
                          })),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                // Gray Container with Four Buttons
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(156, 255, 255, 255),
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: Column(
                    children: [
                      AnimationAllDirection(
                        delay: 400,
                        direction: Get.locale?.languageCode == 'ar'
                            ? Direction.right
                            : Direction.left,
                        howFar: 300,
                        child: buildProfileButton(
                            StringAssetsConstants.changeLanguage,
                            Icons.translate, () {
                          showLanguageSelector(context);
                        }),
                      ),
                      Divider(color: Colors.black26),
                      AnimationAllDirection(
                          delay: 450,
                          direction: Get.locale?.languageCode == 'ar'
                              ? Direction.right
                              : Direction.left,
                          howFar: 300,
                          child: buildProfileButton(
                              StringAssetsConstants.aboutApp, Icons.help, () {
                            Get.to(PrivacyPolicyHtmlView());
                          })),
                      user == null
                          ? Container()
                          : Divider(color: Colors.black26),
                      // AnimationAllDirection(
                      //     delay: 500,
                      //     direction: Get.locale?.languageCode == 'ar'
                      //         ? Direction.right
                      //         : Direction.left,
                      //     howFar: 300,
                      //     child: buildProfileButton(
                      //         StringAssetsConstants.callUs, Icons.call, () {})),
                      // Divider(color: Colors.black26),

                      user == null
                          ? Container()
                          : AnimationAllDirection(
                              delay: 550,
                              direction: Get.locale?.languageCode == 'ar'
                                  ? Direction.right
                                  : Direction.left,
                              howFar: 300,
                              child: buildProfileButton(
                                  StringAssetsConstants.signout, Icons.logout,
                                  () {
                                showCustomDialog(context,
                                    dialogText:
                                        StringAssetsConstants.areYouSureLogOut,
                                    dialogTextColor: MainColors.blackColor,
                                    dialogBackgroundColor:
                                        Color.fromARGB(255, 255, 255, 255),
                                    dialogBorderColor: const Color.fromARGB(
                                        255, 255, 255, 255),
                                    buttonText1: StringAssetsConstants.confirm,
                                    buttonTextColor1: MainColors.whiteColor,
                                    buttonBackgroundColor1: Colors.red,
                                    buttonText2: StringAssetsConstants.cancel,
                                    buttonTextColor2:
                                        Color.fromARGB(255, 0, 0, 0),
                                    onPressedButton1: () async {
                                  try {
                                    await _googleSignInService.signOut();
                                    userController.currentUser.value =
                                        null; // Reset currentUser to null

                                    Get.offAll(SplashView());
                                  } catch (e) {
                                    print('Error during login');
                                  }
                                }, onPressedButton2: () {});
                              }, isLogout: true),
                            ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 120.h,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildProfileButton(String text, IconData icon, VoidCallback onPressed,
      {bool isLogout = false}) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        backgroundColor: Color.fromARGB(191, 243, 243, 243),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        shadowColor: Colors.black.withOpacity(0.0), // Shadow color for button
        elevation: 4, // Elevate the button slightly
        // Customizing the click effect color
        // disabledBackgroundColor: MainColors.blackColor
      ),
      child: Container(
        width: 380.w,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          textDirection: Get.locale?.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          children: [
            // Left Arrow with Shadow

            // Expanded Text
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isLogout
                      ? [Colors.red.shade700, Colors.red.shade400]
                      : [Colors.grey.shade200, Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    offset: Offset(3, 3),
                    blurRadius: 8.r,
                    spreadRadius: 2.r,
                  ),
                ],
              ),
              child: Icon(
                isLogout ? Icons.logout : icon,
                color: isLogout ? Colors.white : Colors.black,
                size: 20.sp,
              ),
            ),
            SizedBox(
              width: 20.w,
            ),
            Container(
              width: 260.w,
              child: Row(
                textDirection: Get.locale?.languageCode == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                children: [
                  Text(
                    textDirection: Get.locale?.languageCode == 'ar'
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    text,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.sp,
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.black, size: 20.sp),
          ],
        ),
      ),
    );
  }
}
