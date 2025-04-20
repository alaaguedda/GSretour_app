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
        height: 120.h, // extra for line
        child: Column(
          children: [
            SizedBox(
              height: 70.h,
            ),
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: MainColors.primaryColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color.fromARGB(255, 34, 31, 55).withOpacity(0.4),
                    
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(10.0).r,
                  child: Container(
                    height: 30.h,
                    width: 30.w,
                    child: SvgPicture.asset(
                        color: Colors.white, IconsConstatns.sendPaperPlane),
                  ),
                ),
              ),
            ),

            // SizedBox(height: bottomGap,)
          ],
        ));
  }
} 