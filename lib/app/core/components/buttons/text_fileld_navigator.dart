import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class TextFieldNavigator extends StatelessWidget {
  final String? hintText;
  final String? suffixIconSvg;
  final String? prefixIconSvg;
  final VoidCallback? onPressedSuffix;
  final VoidCallback? onPressedField;

  TextFieldNavigator({
    this.hintText,
    this.suffixIconSvg,
    this.prefixIconSvg,
    this.onPressedSuffix,
    this.onPressedField,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.h,
      width: 400.w,
      margin: EdgeInsets.symmetric(horizontal: 8.0.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.black, width: 0.2),
      ),
      child: Row(
        children: [
          // Prefix Icon
          if (prefixIconSvg != null)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 13.0.w),
              child: SvgPicture.asset(
                prefixIconSvg!,
                width: 28.w,
                height: 28.h,
                fit: BoxFit.contain,
              ),
            ),
          // Hint Text
          Expanded(
            child: GestureDetector(
              onTap: onPressedField,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                color: Colors.transparent, // To capture taps but remain invisible
                child: Text(
                  hintText ?? '',
                  textAlign: Get.locale?.languageCode == 'ar'
                      ? TextAlign.right
                      : TextAlign.left,
                  style: TextStyle(
                    fontSize: 22.sp,
                    color: Colors.grey,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                ),
              ),
            ),
          ),
          // Suffix Icon
          if (suffixIconSvg != null)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 13.0.w),
              child: GestureDetector(
                onTap: onPressedSuffix,
                child: SvgPicture.asset(
                  suffixIconSvg!,
                  width: 28.w,
                  height: 28.h,
                  fit: BoxFit.contain,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
