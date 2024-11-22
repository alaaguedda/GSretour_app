import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerCompanyComponent extends StatelessWidget {
  final double width;
  final double height;

  const ShimmerCompanyComponent({
    Key? key,
    this.width = 400,
    this.height = 220,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: width.w,
        height: height.h,
        decoration: BoxDecoration(
          color: MainColors.whiteColor,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            children: [
              Container(
  height: height * 0.72.h,
  width: double.infinity,
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(15.r),
      topRight: Radius.circular(15.r),
    ),
  ),
),

              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 100.w,
                    height: 20.h,
                    color: Colors.white,
                  ),
                  Container(
                    width: 50.w,
                    height: 20.h,
                    color: Colors.white,
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Container(
                width: 200.w,
                height: 15.h,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
