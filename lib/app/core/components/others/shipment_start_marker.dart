import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class ShipmentStartMarker extends StatelessWidget {
  final double? bottomGap;
  final double? topGap;
  final double? height;

  const ShipmentStartMarker({
    super.key,
    this.bottomGap = 0,
    this.topGap = 20,
    this.height = 80,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      height: 120.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end, // Align to bottom
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 40.h), // SHIFT marker UP
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                border: Border.all(width: 2.w, color: Colors.white),
                color: MainColors.primaryColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color:
                        const Color.fromARGB(255, 88, 84, 116).withOpacity(0.3),
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(10.0).r,
                  child: SvgPicture.asset(
                    IconsConstatns.sendPaperPlane,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
