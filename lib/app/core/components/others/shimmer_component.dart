
import 'package:flutter/material.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerComponent extends StatelessWidget {
  const ShimmerComponent({Key? key, required this.child}) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: MainColors.disableColor(context) ?? Colors.grey[300]!, // Provide a default color
      highlightColor: Color.fromARGB(255, 232, 231, 231)!,
      child: child,
    );
  }
}

