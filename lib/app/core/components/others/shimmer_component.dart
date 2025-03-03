import 'package:flutter/material.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerComponent extends StatelessWidget {
  final double height;
  final double width;
  final double borderRadius;

  const ShimmerComponent({
    Key? key,
    this.height = 250, // Default height
    this.width = double.infinity, // Default width
    this.borderRadius = 8.0, // Default border radius
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: MainColors.disableColor(context) ?? Colors.grey[300]!,
      highlightColor: const Color.fromARGB(255, 232, 231, 231),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey[300], // Grey shimmer area
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
