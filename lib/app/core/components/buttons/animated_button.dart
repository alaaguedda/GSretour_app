import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class AnimatedButton extends StatefulWidget {
  final String buttonText;
  final VoidCallback onPressed;
  final bool isLoading; // New parameter for loading state

  const AnimatedButton({
    Key? key,
    required this.buttonText,
    required this.onPressed,
    this.isLoading = false, // Default to false
  }) : super(key: key);

  @override
  _AnimatedButtonState createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _buttonAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );

    _buttonAnimation = Tween<double>(begin: 300.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _buttonAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _buttonAnimation.value),
          child: GestureDetector(
            onTap: widget.isLoading ? null : widget.onPressed, // Disable onPressed if loading
            child: Container(
              height: 55.h,
              width: 340.w,
              decoration: BoxDecoration(
                color: MainColors.primaryColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: widget.isLoading
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 22.h,
                            height: 22.h,
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              strokeWidth: 2,
                            ),
                          ),
                          SizedBox(width: 8.0), // Space between indicator and text
                          Text(
                            'Submitting...', // Optional: Change text to indicate loading
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        widget.buttonText,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          fontFamily: FontsFamilyAssetsConstants.extraBold,
                        ),
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}
