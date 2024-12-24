import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/sign_in_button_component.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20renter/renter_main_page.dart';
import 'package:raynaa_app/app/modules/my%20wallet/views/my_wallet_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/mobile_signin_view.dart';
import 'package:raynaa_app/main_page.dart';

import 'package:flutter/material.dart';
// ... (other imports remain the same)

class SplashComponent extends StatefulWidget {
  @override
  _SplashSignInViewState createState() => _SplashSignInViewState();
}

class _SplashSignInViewState extends State<SplashComponent>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _robotAnimation;
  late Animation<Offset> _robotPositionAnimation;
  late Animation<double> _opacityAnimation;
  bool _showSignIn = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    // Robot animation sequence (0% - 75% of total duration)
    _robotAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.0),
        weight: 1.5,  // Hold for 1.5 seconds
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.5),
        weight: 1.5,  // Scale down for 1.5 seconds
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.0, 1.0, curve: Curves.easeInOut),  // Complete by 75%
    ));

    _robotPositionAnimation = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween<Offset>(begin: Offset.zero, end: Offset.zero),
        weight: 1.5,
      ),
      TweenSequenceItem(
        tween: Tween<Offset>(begin: Offset.zero, end: Offset(0, -0.4)),
        weight: 1.5,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.0, 1.0, curve: Curves.easeInOut),  // Complete by 75%
    ));

    // Sign-in components fade in (starting at 75% of animation)
    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(0.75, 1.0, curve: Curves.easeIn),
    ));

    

    // Add a listener to trigger sign-in visibility earlier
    _controller.addListener(() {
      if (_controller.value >= 0.4 && !_showSignIn) {
        setState(() {
          _showSignIn = true;
        });
      }
    });

    _controller.forward();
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
    return Column(
      children: [
        AnimationAllDirection(
          direction: Direction.down,
          delay: 600,
          child: SignInButtonComponent(
            height: 63.h,
            width: 350.w,
            logo: IconsConstatns.google,
            logoSize: 36.h,
            text: StringAssetsConstants.continueWithGoogle,
            borderRadius: 40.r,
            onPressed: () => Get.to(RenterMainPage()),
          ),
        ),
        SizedBox(height: 20.h),
        AnimationAllDirection(
          direction: Direction.down,
          delay: 650,
          child: SignInButtonComponent(
            height: 63.h,
            width: 350.w,
            logo: IconsConstatns.apple,
            logoSize: 36.h,
            text: StringAssetsConstants.continueWithApple,
            borderRadius: 40.r,
            onPressed: () => Get.to(MyWalletView()),
          ),
        ),
        SizedBox(height: 20.h),
        AnimationAllDirection(
          direction: Direction.down,
          delay: 700,
          child: SignInButtonComponent(
            height: 63.h,
            width: 350.w,
            logo: IconsConstatns.phone,
            logoSize: 36.h,
            text: StringAssetsConstants.continueWithPhone,
            borderRadius: 40.r,
            onPressed: () => Get.to(MobileSigninView()),
          ),
        ),
        SizedBox(height: 20.h),
        GestureDetector(
          onTap: () => Get.to(MainPage()),
          child: AnimationAllDirection(
            delay: 900,
            direction: Direction.down,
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
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  MainColors.shadeColor,
                  MainColors.primaryColor,
                  MainColors.primaryColor,
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
          Stack(
            children: [
              // Animated Robot
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Positioned(
                    left: 0,
                    right: 0,
                    top: MediaQuery.of(context).size.height *
                        (0.32 + _robotPositionAnimation.value.dy),
                    child: Transform.scale(
                      scale: _robotAnimation.value,
                      child: RobotLottieCompoenet(text: '', fontsize: 0.sp),
                    ),
                  );
                },
              ),
              if (_showSignIn)
                Center(child: _buildSignInComponents()),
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