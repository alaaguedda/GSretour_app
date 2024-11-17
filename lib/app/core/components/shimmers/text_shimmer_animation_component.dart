import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextShimmerAnimation extends StatelessWidget {
  final double height;
  final double width;

  const TextShimmerAnimation({
    Key? key,
    required this.height,
    required this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!, // Color of the shimmer lines
      highlightColor: Colors.grey[100]!, // Color the lines fade to
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60).h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(25, (index) {
            // 5 lines for the shimmer effect
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Container(
                height: height,
                width: width,
                color: Colors.white,
              ),
            );
          }),
        ),
      ),
    );
  }
}
