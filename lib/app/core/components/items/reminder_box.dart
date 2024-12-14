import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class ReminderBox extends StatelessWidget {
  final String title;
  final String description;
  final String buttonText;
  final VoidCallback onClose;

  const ReminderBox({
    Key? key,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 0.9.sw,
      height: 200.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color.fromARGB(255, 255, 214, 156),
            const Color.fromARGB(255, 252, 196, 75),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(
          color: const Color.fromARGB(255, 233, 154, 17),
          width: 2.w,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(8.0.w),
        child: Stack(
          children: [
            // Close Button (X)
            Positioned(
              top: 8.h,
              right: 8.w,
              child: GestureDetector(
                onTap: onClose,
                child: Icon(
                  Icons.close,
                  color: Colors.black,
                  size: 24.sp,
                ),
              ),
            ),
            // Content
            Positioned(
              top: 20.h,
              left: 0,
              right: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Title
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                      fontSize: 25.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  // Description
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      description,
                      style: TextStyle(
                        fontFamily: FontsFamilyAssetsConstants.bold,
                        fontSize: 14.sp,
                        color: const Color.fromARGB(179, 0, 0, 0),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  // Bottom Container
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    width: 0.5.sw,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color.fromARGB(255, 255, 255, 255),
                          const Color.fromARGB(255, 250, 250, 250),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: Color.fromARGB(255, 195, 194, 194),
                        width: 1.5.w,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        buttonText,
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.extraBold,
                          fontSize: 16.sp,
                          color: const Color.fromARGB(255, 0, 0, 0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
