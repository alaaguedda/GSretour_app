import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';

class OrderStateComponent extends StatelessWidget {
  final String text;
  final String icon;
  final Color circleColor;
  final double height;
  final double width;
  final bool stateActivatable;

  const OrderStateComponent({
    Key? key,
    required this.text,
    required this.icon,
    required this.circleColor,
    required this.height,
    required this.width,
    required this.stateActivatable,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0).r,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.bold,
              fontSize: 16.0.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.0.h),
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: circleColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(
                icon,
                width: width * 0.6, // Adjust the size of the SVG relative to the container
                height: height * 0.6, // Adjust the size of the SVG relative to the container
                color: Colors.white,
                fit: BoxFit.contain, // Ensures the SVG scales properly within its bounds
              ),
            ),
          ),
          SizedBox(height: 16.0.h),
          // New Container with gradient and text
          stateActivatable?
          FloatingAnimation(
            floatRange: 6.h,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 6.0.h, horizontal: 16.0.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0.r),
                gradient: LinearGradient(
                  colors: [MainColors.primaryColor, MainColors.shadeColor],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Center(
                child: Text(
                 StringAssetsConstants.activate,
                  style: TextStyle(
                    fontFamily: FontsFamilyAssetsConstants.bold,
                    fontSize: 16.0.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ):SizedBox()
        ],
      ),
    );
  }
}
