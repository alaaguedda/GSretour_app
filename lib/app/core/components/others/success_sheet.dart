import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';

class SuccessSheet {
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      isScrollControlled: true,
      enableDrag: false,
      builder: (BuildContext context) {
        Future.delayed(const Duration(milliseconds: 1500), () {
          Navigator.of(context).pop(); // Closes the sheet automatically
        });

        return Container(
          height: MediaQuery.of(context).size.height * 0.5,
          width: double.infinity, // 50% of screen height
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(32.r),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Lottie animation with smaller size
              SizedBox(
                height: 220.h, // Adjust height as needed
                width: 220.w, // Adjust width as needed
                child: Lottie.asset(
                  AnimationAssetsConstants.success, // Your Lottie file path
                  repeat: false, // Play animation once
                ),
              ),
              SizedBox(height: 20.h), // Space between Lottie and text
              // Typing text under Lottie
              Text(
                StringAssetsConstants.operationCompletedSuccessfully,
                style: TextStyle(
                  fontFamily: FontsFamilyAssetsConstants.bold,
                  fontSize: 20.sp, // Adjust font size as needed
                  color: Colors.black,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
