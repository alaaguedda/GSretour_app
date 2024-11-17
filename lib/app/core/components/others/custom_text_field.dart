import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/category/views/category_view.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onPressedSuffix;
  final Function(String)? onChanged;
  final TextEditingController? controller;

  CustomTextField({
     this.onChanged,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.onPressedSuffix,
    this.controller,
    
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      width: 400.w,
      margin: EdgeInsets.symmetric(horizontal: 8.0.w, vertical: 16.h),
      child: TextField(
        style: TextStyle(
    fontFamily: FontsFamilyAssetsConstants.light, // Font for entered text
    color: Colors.black, // Set text color if needed
    fontSize: 16, // Adjust size as needed
  ),
        controller: controller,
        onChanged: onChanged,
        cursorColor: MainColors.selectedcolor,
        textDirection: Get.locale?.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        textAlign: Get.locale?.languageCode == 'ar' ? TextAlign.right : TextAlign.left,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          prefixIcon: prefixIcon != null
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: 13.0.w),
                  child: SizedBox(
                    width: 24.w,
                    height: 24.h,
                    child: prefixIcon,
                  ),
                )
              : null, // If no prefixIcon, leave it blank
          suffixIcon: suffixIcon != null
              ? GestureDetector(
                  onTap: onPressedSuffix,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 13.0.w),
                    child: SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: suffixIcon,
                    ),
                  ),
                )
              : null, // If no suffixIcon, leave it blank
          hintText: hintText ?? '',
          hintStyle: TextStyle(
            color: Colors.grey,
            fontFamily: FontsFamilyAssetsConstants.bold,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.0.w,
            vertical: 10.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: Colors.black, width: 0.2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: Colors.black, width: 0.2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: Colors.black, width: 0.2),
          ),
        ),
      ),
    );
  }
}
