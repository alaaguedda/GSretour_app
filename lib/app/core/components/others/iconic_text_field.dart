import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IconicTextField extends StatelessWidget {
  final String icon;
  final String label;
  final String hintText;
  final Color iconColor;

  const IconicTextField({
    Key? key,
    required this.icon,
    required this.label,
    required this.hintText,
    required this.iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      height: 100.h,
      width: 380.w,
      decoration: BoxDecoration(
        color: Colors.grey.shade100, // Slightly gray background
        borderRadius: BorderRadius.circular(42.r),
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

          // Column for Label & Input Field
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 6.h,),
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 
                TextField(
                  style: TextStyle(fontSize: 16.sp),
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 20.sp),
                    border: InputBorder.none,
                  ),
                ),
                
              ],
            ),
          ),
        ],
      ),
    );
  }
}
