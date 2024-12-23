import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class ImageWithTitleComponent extends StatelessWidget {
  final String svgPath; // Path to the SVG image
  final String title; // Title text
  final double borderRadius; // Border radius for the container
  final Color containerColor; // Color for the bottom row container
  final double shadowOpacity; // Shadow opacity

  ImageWithTitleComponent({
    Key? key,
    required this.svgPath,
    required this.title,
    this.borderRadius = 30,
    this.containerColor = MainColors.primaryColor, // Default orange
    this.shadowOpacity = 0.2, // Default shadow opacity
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h, // Adjust height as needed
      width: 360.w, // Adjust width as needed
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(borderRadius.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(shadowOpacity),
            offset: Offset(0, 4), // Shadow position
            blurRadius: 6, // Shadow blur
          ),
        ],
      ),
      child: Column(
        children: [
          // Top 70% SVG
          Expanded(
            flex: 7, // 70% of the container
            child: Padding(
              padding:
                  EdgeInsets.all(12.0.r), // Add some padding around the SVG
              child: SvgPicture.asset(
                svgPath,
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
          // Bottom 30% Row with text
          Expanded(
            flex: 3, // 30% of the container
            child: Container(
              decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(32.r),
                      bottomRight: Radius.circular(32.r))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
