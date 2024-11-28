import 'package:shimmer/shimmer.dart';

import 'package:flutter/material.dart';

/// Shimmer widget for text placeholders
class TextShimmer extends StatelessWidget {
  final double width;
  final double height;

  const TextShimmer({
    Key? key,
    required this.width,
    required this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        color: Colors.grey[300], // Placeholder color
      ),
    );
  }
}

/// Shimmer widget for circular image placeholders
class ProfileImageShimmer extends StatelessWidget {
  final double width;
  final double height;

  const ProfileImageShimmer({
    Key? key,
    required this.width,
    required this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey[300], // Placeholder color
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
