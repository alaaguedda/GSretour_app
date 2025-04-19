import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class RobotLottieCompoenet extends StatelessWidget {
  final String? text;
  final double? fontsize;
  RobotLottieCompoenet({required this.text, required this.fontsize, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600.h,
      width: 230.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          LottieBuilder.asset(AnimationAssetsConstants.truckEmpty),
          placeHolderText(
              textAlign: TextAlign.center,
              text: text!,
              fontSize: fontsize!,
              fontFamily: FontsFamilyAssetsConstants.bold),
          SizedBox(
            height: 250.h,
          )
        ],
      ),
    );
  }
}
