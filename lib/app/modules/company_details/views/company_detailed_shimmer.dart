import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';


class CompanyDetailedModelShimmer extends StatelessWidget {
  const CompanyDetailedModelShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background shimmer effect for the image
          Positioned.fill(
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                color: Colors.grey[300],
              ),
            ),
          ),
          Column(
            children: [
              // Top Image with Overlaying Icons shimmer effect
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  height: 0.37.sh,
                  width: double.infinity,
                  color: Colors.grey[300],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.all(10.w),
                  children: [
                    // First Part: Five Stars and Text shimmer effect
                    Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: 80.h,
                        color: Colors.grey[300],
                      ),
                    ),
                    SizedBox(height: 20.h),
                    // Second Part: Grey Container shimmer effect
                    Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: 150.h,
                        color: Colors.grey[300],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    // Third Part: Text on Left and Right shimmer effect
                    Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: 40.h,
                        color: Colors.grey[300],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    // Fourth Part: Circle Avatar and User Info shimmer effect
                    Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: 80.h,
                        color: Colors.grey[300],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    // Fifth Part: Similar to Fourth Part shimmer effect
                    Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: 80.h,
                        color: Colors.grey[300],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    // Sixth Part: Large Blue Button shimmer effect
                    Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: 50.h,
                        color: Colors.grey[300],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
