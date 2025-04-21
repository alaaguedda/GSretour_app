import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class StartMarkerWidget extends StatelessWidget {
  final double? bottomGap ;
  final double? topGap ;
  final double? height;
  const StartMarkerWidget({
    super.key,
    this.bottomGap = 0,
    this.topGap = 20,
    this.height = 80,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 30,
        height: height, // extra for line
        child: Column(
          children: [
            SizedBox(
              height: topGap,
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: MainColors.primaryColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: MainColors.primaryColor.withOpacity(0.6),
                    blurRadius: 5,
                    spreadRadius: 3,
                  ),
                ],
              ),
            ),
            Container(
              width: 2,
              height: 40,
              color: Colors.black,
            ),
            // SizedBox(height: bottomGap,)
          ],
        ));
  }
}
