import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';

class NavigatorButton extends StatelessWidget {
  final double width;
  final double height;
  final String svgPath;
  final String indicatorText;
  final VoidCallback onTap;

  const NavigatorButton({
    Key? key,
     required this.width,
    required this.height,
    required this.svgPath,
    required this.indicatorText,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(8.0.r),
        child: Container(
          width: width,
          height: height,
          padding:  EdgeInsets.all(16.0.r),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                MainColors.whiteColor,
                Color.fromARGB(255, 245, 243, 243)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(30.0.r),
            border: Border.all(
              color: const Color.fromARGB(255, 218, 218, 217),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 2.0,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 18.h,),
              FloatingAnimation(
                floatRange: 8.h,
                child: SvgPicture.asset(
                  svgPath,
                  width: 60.w,
                  height: 60.h,
                ),
              ),
               SizedBox(height: 8.h),
              Text(
                indicatorText,
                style: TextStyle(
                  fontFamily: FontsFamilyAssetsConstants.bold,
                  fontSize: 18.sp,
                  color: Color.fromARGB(255, 0, 0, 0),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
