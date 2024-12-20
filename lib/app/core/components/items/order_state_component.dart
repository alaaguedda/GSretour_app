import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class OrderStateComponent extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color circleColor;

  const OrderStateComponent({
    Key? key,
    required this.text,
    required this.icon,
    required this.circleColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          style: TextStyle(
            fontFamily: FontsFamilyAssetsConstants.bold,
            fontSize: 16.0.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
         SizedBox(height: 8.0.h),
        Container(
          width: 50.0.w,
          height: 50.0.h,
          decoration: BoxDecoration(
            color: circleColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
