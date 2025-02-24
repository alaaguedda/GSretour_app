import 'package:flutter/material.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextFieldShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: MainColors.primaryColor.withOpacity(0.7), // Light orange base color
                highlightColor: MainColors.shadeColor.withOpacity(0.2), // Lighter highlight
      child: Container(
        width: 380.w,
        height: 60.h,
        decoration: BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.circular(18.r),
        ),
      ),
    );
  }
}
