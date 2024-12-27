import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class SignInButtonComponent extends StatelessWidget {
  final double height;
  final double width;
  final String logo;
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final double? logoSize;
  final double? textSize;
  final double? borderRadius;
  final VoidCallback onPressed;

  const SignInButtonComponent({
    Key? key,
    required this.height,
    required this.width,
    required this.logo,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.logoSize,
    this.textSize,
    this.borderRadius,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? MainColors.whiteColor, // Background color
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
          ),
          elevation: 5,
          shadowColor: MainColors.blackColor.withOpacity(0.5)
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              logo,
              width: logoSize ?? 24.w, // Logo size
              height: logoSize ?? 24.h, // Logo size
            ),
            SizedBox(width: 12.w), // Space between logo and text
            Text(
              text,
              style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants.bold,
                fontSize: textSize ?? 20.sp,
                color: textColor ?? MainColors.blackColor, // Text color
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}
