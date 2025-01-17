import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class WarningPopup extends StatelessWidget {
  final String title;
  final String text;
  final double height;
  final double width;
  final Color? componentColor;
  final Color? titleColor;
  final Color? textColor;
  final VoidCallback onClose;
  final String svgPath;

  const WarningPopup({
    Key? key,
    required this.title,
    required this.text,
    required this.svgPath,
    required this.onClose,
    this.height = 200.0,
    this.width = 300.0,
   required  this.componentColor,
    this.titleColor = Colors.white,
    this.textColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: componentColor,
        borderRadius: BorderRadius.circular(32).r,
      ),
      padding: EdgeInsets.all(16).r,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row for title, SVG, and close button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 24.w,),
              // Title and Icon
              Row(
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  SvgPicture.asset(
                    svgPath,
                    width: 24.w,
                    height: 24.h,
                  ),
                ],
              ),
              // Close Button
              GestureDetector(
                onTap: onClose,
                child: Container(
                  width: 30.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Center(child: Icon(Icons.cancel,color: MainColors.primaryColor,)),
                ),
              ),
            ],
          ),
          // Spacer between title and text
          SizedBox(height: 16.h),
          // Text content
          Expanded(
            child: Align(
              alignment: Alignment.center,
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: FontsFamilyAssetsConstants.bold,
                  fontSize: 18.sp,
                  color: textColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
