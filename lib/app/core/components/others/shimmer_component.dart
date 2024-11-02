
import 'package:flutter/material.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerComponent extends StatelessWidget {
  const ShimmerComponent({Key? key, required this.child}) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: MainColors.disableColor(context)!,
      highlightColor: Colors.grey[400]!,
      child: child,
    );
  }
}
