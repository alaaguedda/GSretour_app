import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class IconicTextField extends StatelessWidget {
  final String icon;
  final int? maxLength;
  final String label;
  final String hintText;
  final Color iconColor;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType; // <-- added this line

  const IconicTextField({
    Key? key,
    this.maxLength,
    this.keyboardType, // <-- added this line
    required this.icon,
    required this.label,
    required this.hintText,
    required this.iconColor,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      height: 90.h,
      width: 380.w,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(32.r),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: 10.w),
          SvgPicture.asset(icon, color: iconColor, height: 28.h),
          SizedBox(width: 16.w),
          Container(
            width: 1.w,
            height: 30.h,
            color: const Color.fromARGB(255, 106, 106, 106),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 2.h),
                Text(
                  label,
                  style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: FontsFamilyAssetsConstants.bold),
                ),
                TextField(
                  maxLength: maxLength,
                  keyboardType: keyboardType, // <-- added this line
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 18.sp,
                      fontFamily: FontsFamilyAssetsConstants.bold,
                    ),
                    border: InputBorder.none,
                    counterText: '', // hides the maxLength counter
                  ),
                  onChanged: onChanged,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
