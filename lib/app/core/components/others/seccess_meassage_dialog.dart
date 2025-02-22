import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class SubmitSuccessDialog extends StatefulWidget {
  final String successText; // Define the successText parameter

  // Constructor to accept the successText
  SubmitSuccessDialog({Key? key, required this.successText}) : super(key: key);

  @override
  _SubmitSuccessDialogState createState() => _SubmitSuccessDialogState();
}

class _SubmitSuccessDialogState extends State<SubmitSuccessDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimation();
    _animateDialog();
  }

  void _setupAnimation() {
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1300),
      vsync: this,
    );

    // Scale animation for the dialog
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.fastLinearToSlowEaseIn,
      ),
    );
  }

  void _animateDialog() async {
    await _animationController.forward(); // Play entrance animations
    await Future.delayed(Duration(milliseconds: 300)); // Wait for a second before starting exit

    // Reverse the animation
    await _animationController.reverse();
    
    // Wait for the exit animation to complete and then dismiss the dialog
    await Future.delayed(Duration(milliseconds: 300)); // Delay before dismissing
    Get.back(); 
    // Get.back(); 
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: 250.w,
          height: 300.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.grey.shade300],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
              BoxShadow(
                color: MainColors.primaryColor.withOpacity(0.7),
                blurRadius: 30,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _scaleAnimation,
                child: Icon(
                  Icons.check_circle,
                  size: 65,
                  color: MainColors.primaryColor,
                ),
              ),
              SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.all(15.0).r,
                child: Text(
                  widget.successText, // Use the successText parameter
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: MainColors.primaryColor,
                    decoration: TextDecoration.none,
                    fontFamily: FontsFamilyAssetsConstants.extraBold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
