import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart'; // Import GetX
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/home_page/views/home_page_view.dart';
import 'package:raynaa_app/main_page.dart'; // Your MainPage
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_view.dart'; // SignInView

class SplashComponent extends StatefulWidget {
  final String background;
  final String logo;

  const SplashComponent({
    Key? key,
    required this.background,
    required this.logo,
  }) : super(key: key);

  @override
  _SplashComponentState createState() => _SplashComponentState();
}

class _SplashComponentState extends State<SplashComponent>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Initialize the animation controller
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Set up animation with a smooth deceleration curve
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.decelerate,
      ),
    );

    // Start the animation
    _controller.forward();

    // Add a listener to check authentication once the animation is done
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _checkAuthentication();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Check Firebase Authentication state
  void _checkAuthentication() async {
    User? user = FirebaseAuth.instance.currentUser;
    Get.offAll(SignInView());
    // if (user != null) {
    //   // If user is signed in, navigate to MainPage
    //   Get.offAll(() => MainPage());
    // } else {
    //   // If user is not signed in, navigate to SignInView
    //   Get.offAll(() => SignInView());
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background SVG Image
        Positioned.fill(
          child: SvgPicture.asset(
            widget.background,
            fit: BoxFit.cover,
          ),
        ),
        // Centered Logo and Progress Line
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logo
              SvgPicture.asset(
                widget.logo,
                width: 200.w, // Responsive width
                height: 200.h, // Responsive height
              ),
              SizedBox(height: 20.h), // Spacing between logo and progress line
              // Animated Progress Line
              AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          width: 200.w *
                              _animation
                                  .value, // Progress line grows with animation
                          height: 5.h, // Line thickness
                          color: MainColors
                              .blackColor, // Color of the progress line
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
