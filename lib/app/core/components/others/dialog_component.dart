import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/animation_boom.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class DialogComponent extends StatelessWidget {
  final String dialogText;
  final Color dialogTextColor;
  final Color dialogBackgroundColor;
  final Color dialogBorderColor;

  final String buttonText1;
  final Color buttonTextColor1;
  final Color buttonBackgroundColor1;

  final String buttonText2;
  final Color buttonTextColor2;

  final VoidCallback onPressedButton1;
  final VoidCallback onPressedButton2;

  const DialogComponent({
    required this.dialogText,
    required this.dialogTextColor,
    required this.dialogBackgroundColor,
    required this.dialogBorderColor,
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
    return BoomAnimation(
      duration: 100,
      child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.r),
          side: BorderSide(color: dialogBorderColor),
        ),
        backgroundColor: dialogBackgroundColor,
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Dialog Text
              Text(
                dialogText,
                style: TextStyle(
                  fontFamily: FontsFamilyAssetsConstants.extraBold,
                  color: dialogTextColor,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40.h),
              // First Button with Background
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 50.h,
                    width: 120.w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          MainColors.primaryColor,
                          MainColors.shadeColor
                        ], // Gradient from dark red to red
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(
                          15.r), // Match button's border radius
                    ),
                    child: ElevatedButton(
                      onPressed: onPressedButton1,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors
                            .transparent, // Set to transparent to show gradient
                        padding:
                            EdgeInsets.symmetric(vertical: 12.h, horizontal: 5.w),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              15.r), // Match container's border radius
                        ),
                        elevation:
                            0, // Remove shadow to prevent overlap on gradient
                      ),
                      child: Text(
                        buttonText1,
                        style: TextStyle(
                          fontFamily:  FontsFamilyAssetsConstants.extraBold,
                          color: buttonTextColor1, // Keep your button text color
                          fontSize: 17.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w,),
                  Container(
                height: 50.h,
                width: 120.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15).r,
                    border:
                        Border.all(color: MainColors.blackColor, width: 2.w)),
                child: TextButton(
                  onPressed: () {
                    Get.back();
                  },
                  child: Text(
                    buttonText2,
                    style: TextStyle(
                      fontFamily:  FontsFamilyAssetsConstants.extraBold,
                      color: buttonTextColor2,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
                ],
              ),

              SizedBox(height: 2.h),
              // Second Button without Background
              
            ],
          ),
        ),
      ),
    );
  }
}

void showCustomDialog(
  BuildContext context, {
  required String dialogText,
  required Color dialogTextColor,
  required Color dialogBackgroundColor,
  required Color dialogBorderColor,
  required String buttonText1,
  required Color buttonTextColor1,
  required Color buttonBackgroundColor1,
  required String buttonText2,
  required Color buttonTextColor2,
  required VoidCallback onPressedButton1,
  required VoidCallback onPressedButton2,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return DialogComponent(
        dialogText: dialogText,
        dialogTextColor: dialogTextColor,
        dialogBackgroundColor: dialogBackgroundColor,
        dialogBorderColor: dialogBorderColor,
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
