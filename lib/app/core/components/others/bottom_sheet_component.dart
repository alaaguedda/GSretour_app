import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';

class BottomSheetComponent extends StatelessWidget {
  final String svgIconPath;

  final String bottomSheetText;
  final Color bottomSheetTextColor;
  final Color bottomSheetBackgroundColor;

  final String buttonText1;
  final Color buttonTextColor1;
  final Color buttonBackgroundColor1;

  final String buttonText2;
  final Color buttonTextColor2;

  final VoidCallback onPressedButton1;
  final VoidCallback onPressedButton2;

  const BottomSheetComponent({
    required this.svgIconPath,
    required this.bottomSheetText,
    required this.bottomSheetTextColor,
    required this.bottomSheetBackgroundColor,
    required this.buttonText1,
    required this.buttonTextColor1,
    required this.buttonBackgroundColor1,
    required this.buttonText2,
    required this.buttonTextColor2,
    required this.onPressedButton1,
    required this.onPressedButton2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 340.h,
      decoration: BoxDecoration(
        color: bottomSheetBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.r),
          topRight: Radius.circular(25.r),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingAnimation(
            floatRange: 10,
            child: SvgPicture.asset(
              svgIconPath,
              height: 70.h,
              width: 70.w,
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            bottomSheetText,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.extraBold,
              color: bottomSheetTextColor,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 30.h),

          // First Button - Gradient, Full Width
          NormalButton(
              width: 400.w, text: buttonText1, onPressed: onPressedButton1),
          SizedBox(height: 18.h),

          // Second Button - Outline, Full Width
          GestureDetector(
            onTap: onPressedButton2,
            child: Container(
              height: 40.h,
              width: double.infinity,
              
              alignment: Alignment.center,
              child: Text(
                buttonText2,
                style: TextStyle(
                  fontFamily: FontsFamilyAssetsConstants.extraBold,
                  fontSize: 18.sp,
                  color: buttonTextColor2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void showCustomBottomSheet(
  BuildContext context, {
  required String svgIconPath,
  required String bottomSheetText,
  required Color bottomSheetTextColor,
  required Color bottomSheetBackgroundColor,
  required String buttonText1,
  required Color buttonTextColor1,
  required Color buttonBackgroundColor1,
  required String buttonText2,
  required Color buttonTextColor2,
  required VoidCallback onPressedButton1,
  required VoidCallback onPressedButton2,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
    ),
    backgroundColor: Colors.transparent,
    builder: (context) {
      return BottomSheetComponent(
        svgIconPath: svgIconPath,
        bottomSheetText: bottomSheetText,
        bottomSheetTextColor: bottomSheetTextColor,
        bottomSheetBackgroundColor: bottomSheetBackgroundColor,
        buttonText1: buttonText1,
        buttonTextColor1: buttonTextColor1,
        buttonBackgroundColor1: buttonBackgroundColor1,
        buttonText2: buttonText2,
        buttonTextColor2: buttonTextColor2,
        onPressedButton1: onPressedButton1,
        onPressedButton2: onPressedButton2,
      );
    },
  );
}
