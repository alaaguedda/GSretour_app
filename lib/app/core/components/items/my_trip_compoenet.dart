import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';

class MyTripComponent extends StatelessWidget {
  final String startLocation;
  final String endLocation;
  final int state;

  // Constructor with named parameters and default values
  const MyTripComponent({
    Key? key,
    this.startLocation = 'نيويورك', // Default start location
    this.endLocation = 'لوس أنجلوس', // Default end location
    this.state = 1, // Default state
  }) : super(key: key);

  // Method to get state color
  Color _getStateColor(int state) {
    switch (state) {
      case 1:
        return MainColors.green; // Started
      case 2:
        return MainColors.primaryColor; // Ongoing
      case 3:
        return MainColors.red; // Completed
      case 4:
        return MainColors.blue; // Planned
      case 5:
        return Colors.grey; // Pending
      case 6:
        return Colors.grey; // Cancelled
      default:
        return Colors.grey; // Default state
    }
  }

  // Method to get state icon
  IconData _getStateIcon(int state) {
    switch (state) {
      case 1:
        return Icons.check_circle; // Started
      case 2:
        return Icons.hourglass_bottom; // Ongoing
      case 3:
        return Icons.cancel; // Completed
      case 4:
        return Icons.check_sharp; // Planned
      case 5:
        return Icons.pending; // Pending
      case 6:
        return Icons.cancel; // Cancelled
      default:
        return Icons.help_outline; // Default icon
    }
  }

  // Method to get state text
  String _getStateText(int state) {
    switch (state) {
      case 1:
        return StringAssetsConstants.completed; // Started
      case 2:
        return StringAssetsConstants.onWaiting; // Ongoing
      case 3:
        return StringAssetsConstants.cancelled; // Completed
      case 4:
        return StringAssetsConstants.accepted; // Planned
      case 5:
        return 'معلق'; // Pending
      case 6:
        return StringAssetsConstants.onDoing; // Cancelled
      default:
        return 'غير محدد'; // Undefined
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get color, icon, and text based on state
    final Color stateColor = _getStateColor(state);
    final IconData stateIcon = _getStateIcon(state);
    final String stateText = _getStateText(state);

    return Container(
      width: 390.w,
      height: 375.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32.0.r),
        color: Color.fromARGB(255, 255, 255, 255),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5), // Soft grey shadow
            spreadRadius: 2,
            blurRadius: 7,
            offset: Offset(0, 3), // Shadow position: bottom right
          ),
        ], // Background color for the whole container
      ),
      child: Column(
        children: [
          // Top 20% with state color, locations, and dots
         Container(
            width: double.infinity,
            height: 95.h, // 20% height for the top section
            decoration: BoxDecoration(
              color: stateColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(32.0.r)),
            ),
            child: Padding(
              padding: EdgeInsets.all(0.0).r,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left side: State and Icon

                  // Right side: Start and End locations with dots
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Start Location
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 22.0.w),
                        child: Row(
                          children: [
                            Container(
                              width: 8.w,
                              height: 8.w,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.white),
                            ),
                            SizedBox(width: 8.w),
                            Text(startLocation,
                                style: TextStyle(
                                    color: MainColors.whiteColor,
                                    fontSize: 17.sp,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ],
                        ),
                      ),
                      // Line
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 25.5.w),
                        child: Container(
                          width: 2.w,
                          height: 20.h,
                          color: Colors.white,
                        ),
                      ),
                      // End Location
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 22.0.w),
                        child: Row(
                          children: [
                            Container(
                              width: 8.w,
                              height: 8.w,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.white),
                            ),
                            SizedBox(width: 8.w),
                            Text(endLocation,
                                style: TextStyle(
                                    color: MainColors.whiteColor,
                                    fontSize: 17.sp,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding:  EdgeInsets.all(16.0).r,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'الحالة: ${state == 1 ? 'مبدوء' : state == 2 ? 'جارِ' : 'مكتمل'}',
                          style: TextStyle(
                              color: MainColors.whiteColor,
                              fontSize: 17.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: FontsFamilyAssetsConstants.bold),
                        ),
                        FloatingAnimation(
                        floatRange: 5.h,
                          child: Icon(
                            stateIcon,
                            size: 30.sp,
                            color: MainColors.whiteColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom 80% with Arabic indicator texts
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(18.0).r,
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(16.0.r),
                        bottomRight: Radius.circular(16.0.r))),
                // White background for the remaining space
                child: Column(
                  children: [
                    // First indicator row
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(0.0).r,
                          child: SvgPicture.asset(
                            IconsConstatns.truck,
                            height: 24.h,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text(StringAssetsConstants.vehicalType,
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: FontsFamilyAssetsConstants.bold)),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text('بعض التفاصيل عن الرحلة',
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold)),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.all(10.0).r,
                      child: FadedDivider(
                        color: MainColors.dividerGrey,
                        thickness: 1.2,
                        width: 350.w,
                      ),
                    ),

                    // Second indicator row
                    Row(
                      children: [
                        SvgPicture.asset(
                          IconsConstatns.calender,
                          height: 24.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text(StringAssetsConstants.tripDate,
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: FontsFamilyAssetsConstants.bold)),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text('مزيد من المعلومات عن الرحلة',
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold)),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.all(10.0).r,
                      child: FadedDivider(
                        color: MainColors.dividerGrey,
                        thickness: 1.2,
                        width: 350.w,
                      ),
                    ),
                    // Third indicator row
                    Row(
                      children: [
                        SvgPicture.asset(
                          IconsConstatns.timer,
                          height: 24.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text(StringAssetsConstants.waitTime,
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: FontsFamilyAssetsConstants.bold)),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text('بيانات إضافية',
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold)),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.all(10.0).r,
                      child: FadedDivider(
                        color: MainColors.dividerGrey,
                        thickness: 1.2,
                        width: 350.w,
                      ),
                    ),
                    

                    // Fourth indicator row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('المؤشر 4:',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                        Text('25000دج',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('المؤشر 4:',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                        Text('2000دج',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                      ],
                    ),
                   Padding(
                      padding: EdgeInsets.all(10.0).r,
                      child: FadedDivider(
                        color: MainColors.dividerGrey,
                        thickness: 1.2,
                        width: 350.w,
                      ),
                    ),

                    // Fifth indicator row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('المؤشر 5:',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold)),
                        Text('27000دج',
                            style: TextStyle(
                                color: MainColors.primaryColor,
                                fontSize: 19.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
