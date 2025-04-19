import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:raynaa_app/app/core/components/buttons/sign_in_button_component.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/endpoint_constants.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/google_sign_in_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/empty_page.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/notification/views/notification_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/renter_main_page.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/my_wallet_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/choose_account_type_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/mobile_signin_view.dart';
import 'package:raynaa_app/app/settings/app_setting_controller.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class SplashComponent extends StatefulWidget {
  @override
  _SplashSignInViewState createState() => _SplashSignInViewState();
}

class _SplashSignInViewState extends State<SplashComponent>
    with SingleTickerProviderStateMixin {
  late UserController userController;
  late AnimationController _controller;
  late Animation<double> _svgAnimation;
  late Animation<Offset> _svgPositionAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<double> _gifOpacityAnimation;
  bool _showSignIn = false;

  @override
  void initState() {
    super.initState();
    userController = Get.find<UserController>();
    // Simulating a user check (Replace this with actual user check)
    bool userExist = checkIfUserExists(); // Implement this function

    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    _svgAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.0),
        weight: 3.0,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.5),
        weight: 2.0,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.6, 1.0, curve: Curves.easeInOut),
    ));

    _svgPositionAnimation = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween<Offset>(begin: Offset.zero, end: Offset.zero),
        weight: 3.0,
      ),
      TweenSequenceItem(
        tween: Tween<Offset>(begin: Offset.zero, end: Offset(0, -0.4)),
        weight: 2.0,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.6, 1.0, curve: Curves.easeInOut),
    ));

    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.8, 1.0, curve: Curves.easeIn),
    ));

    _gifOpacityAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.58, 0.6, curve: Curves.easeOut),
    ));

    _controller.addListener(() {
      if (_controller.value >= 0.7) {
        if (userExist) {
          _controller.stop();

          Get.offAll(
              EmptyPage()); // Redirect user to another page if they exist
        } else if (!_showSignIn) {
          setState(() {
            _showSignIn = true; // Continue normally to part 2
          });
        }
      }
    });

    Future.delayed(const Duration(milliseconds: 640), () {
      _controller.forward();
    });
  }

  bool checkIfUserExists() {
    final user = FirebaseAuth.instance.currentUser;
    print('======================================= from firebase $user');
    return user != null;

    // Change to true to simulate an existing user
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildSignInComponents() {
    return FadeTransition(
      opacity: _opacityAnimation,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TypingText(
            text: StringAssetsConstants.welcome,
            style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.extraBold,
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8.h),
          TypingText(
            text: StringAssetsConstants.chooseLogin,
            style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.bold,
              fontSize: 16.sp,
              color: MainColors.blackColor,
            ),
            duration: const Duration(milliseconds: 100),
          ),
          SizedBox(height: 40.h),
          _buildSignInButtons(),
        ],
      ),
    );
  }

  Widget _buildSignInButtons() {
    final GoogleSignInService _googleSignInService = GoogleSignInService();
    final AppSettingController appSettingController =
        Get.put(AppSettingController());

    return Column(
      children: [
        AnimationAllDirection(
          direction: Direction.right,
          after: 800,
          delay: 400,
          child: SignInButtonComponent(
              height: 63.h,
              width: 350.w,
              logo: IconsConstatns.google,
              logoSize: 36.h,
              text: StringAssetsConstants.continueWithGoogle,
              borderRadius: 40.r,
              onPressed: () async {
                userController.isGuest.value = false;

                // Show progress indicator
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) =>
                      Center(child: CircularProgressIndicator()),
                );

                // Perform Google Sign-In
                final user = await _googleSignInService.signInWithGoogle();

                if (user != null) {
                  await userController
                      .fetchUser(); // ✅ Now correctly updates role before navigation

                  // Hide progress indicator
                  Navigator.of(context).pop();

                  print(
                      'Final role value: ${userController.role.value}'); // Debug print

                  // ✅ Now role.value is updated before checking it
                  if (userController.role.value == EndpointConstants.driver) {
                    Get.offAll(MainPage());
                  } else if (userController.role.value ==
                      EndpointConstants.renter) {
                    Get.offAll(RenterMainPage());
                  } else if (userController.role.value == null) {
                    Get.offAll(ChooseAccountTypeView());
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Sign-In Failed. Please try again.'),
                        duration: Duration(seconds: 3),
                      ),
                    );
                  }
                } else {
                  Navigator.of(context)
                      .pop(); // Hide progress indicator if sign-in fails
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Sign-In Failed. Please try again.'),
                      duration: Duration(seconds: 3),
                    ),
                  );
                }
              }),
        ),
        SizedBox(height: 20.h),
        // AnimationAllDirection(
        //   direction: Direction.right,
        //   after: 800,
        //   delay: 450,
        //   child: SignInButtonComponent(
        //     height: 63.h,
        //     width: 350.w,
        //     logo: IconsConstatns.apple,
        //     logoSize: 36.h,
        //     text: StringAssetsConstants.continueWithApple,
        //     borderRadius: 40.r,
        //     onPressed: () => appSettingController.fetchAppSettings(),
        //   ),
        // ),
        // SizedBox(height: 20.h),
        AnimationAllDirection(
          direction: Direction.right,
          after: 800,
          delay: 500,
          child: SignInButtonComponent(
            height: 63.h,
            width: 350.w,
            logo: IconsConstatns.phone,
            logoSize: 36.h,
            text: StringAssetsConstants.continueWithPhone,
            borderRadius: 40.r,
            onPressed: () {
              Get.to(MobileSigninView());
              userController.isSignInWithPhoneNumber.value = true;
            },
          ),
        ),
        SizedBox(height: 20.h),
        GestureDetector(
          onTap: () {
            userController.isGuest.value = true;
            // userController.setAccountType();
            Get.offAll(RenterMainPage());
          },
          child: AnimationAllDirection(
            delay: 900,
            direction: Direction.right,
            child: Text(
              StringAssetsConstants.continueAsGuest,
              style: TextStyle(
                color: MainColors.whiteColor,
                fontSize: 18.sp,
                fontFamily: FontsFamilyAssetsConstants.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // First Background: Gradient Colors
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  MainColors.shadeColor,
                  MainColors.primaryColor,
                  MainColors.shadeColor,
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
          // Second Background: Wheel Truck Splash SVG with fading opacity
          TweenAnimationBuilder(
            duration: Duration(
                milliseconds: 1000), // Adjust duration for initial fade in
            tween: Tween<double>(begin: 0.0, end: 1.0),
            builder: (context, double initialOpacity, child) {
              return FadeTransition(
                opacity: _opacityAnimation.drive(
                  Tween<double>(begin: 1.0, end: 0.0),
                ),
                child: Opacity(
                  opacity: initialOpacity,
                  child: SvgPicture.asset(
                    ImagesConstants.wheelTruckSplash,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              );
            },
          ),
          // Center Content
          Stack(
            children: [
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    FadeTransition(
                      opacity: _gifOpacityAnimation,
                      child: Image.asset(
                        AnimationAssetsConstants.gsRetour,
                        height: 700.h,
                        width: 700.w,
                      ),
                    ),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Opacity(
                          opacity: 1 - _gifOpacityAnimation.value,
                          child: Transform.translate(
                            offset: Offset(
                              0,
                              MediaQuery.of(context).size.height *
                                  _svgPositionAnimation.value.dy,
                            ),
                            child: Transform.scale(
                              scale: _svgAnimation.value,
                              child: SvgPicture.asset(
                                ImagesConstants.gsSplash,
                                height: 145.h,
                                width: 145.w,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              if (_showSignIn) Center(child: _buildSignInComponents()),
            ],
          ),
          if (_showSignIn)
            Positioned(
              bottom: 0.h,
              child: AnimationAllDirection(
                direction: Direction.down,
                delay: 1500,
                child: SvgPicture.asset(ImagesConstants.bottomTruck),
              ),
            ),
        ],
      ),
    );
  }
}
