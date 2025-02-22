import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:shimmer/shimmer.dart';

class InputPageShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: List.generate(7, (index) {
            return Padding(
              padding:  EdgeInsets.symmetric(vertical: 12.0).h,
              child: Shimmer.fromColors(
                baseColor: MainColors.primaryColor.withOpacity(0.7), // Light orange base color
                highlightColor: MainColors.shadeColor.withOpacity(0.2), // Lighter highlight
                child: Container(
                  height: 65.h, // Same height as a text field
                  width: 390.w,
                  decoration: BoxDecoration(
                    color: Colors.orange[200],
                    borderRadius: BorderRadius.circular(22.r),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}