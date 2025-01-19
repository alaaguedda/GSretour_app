import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';

void showLanguageSelector(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Colors.transparent,
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 255, 255, 255).withOpacity(0.9),
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(32.r),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.only(bottom: 20.h),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              // Title
              Text(
                'Select Language',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsFamilyAssetsConstants.extraBold,
                ),
              ),
              SizedBox(height: 32.h),
              // Language options
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildLanguageOption(
                    context: context,
                    flagPath: IconsConstatns.algeriaCircle,
                    languageName: 'العربية',
                    nativeName: 'Arabic',
                    locale: 'ar',
                  ),
                  _buildLanguageOption(
                    context: context,
                    flagPath: IconsConstatns.franceCircle,
                    languageName: 'Français',
                    nativeName: 'French',
                    locale: 'fr',
                  ),
                  _buildLanguageOption(
                    context: context,
                    flagPath: IconsConstatns.usaCircle,
                    languageName: 'English',
                    nativeName: 'English',
                    locale: 'en',
                  ),
                ],
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      );
    },
  );
}


Widget _buildLanguageOption({
  required BuildContext context,
  required String flagPath,
  required String languageName,
  required String nativeName,
  required String locale,
}) {
  return TweenAnimationBuilder(
    duration: Duration(milliseconds: 300),
    tween: Tween<double>(begin: 0.5, end: 1.0),
    builder: (context, double value, child) {
      return Transform.scale(
        scale: value,
        child: child,
      );
    },
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () async {
          // Add haptic feedback
          await HapticFeedback.mediumImpact();

          // Save selected language
          await LocalStorageService.saveData(
            key: StorageKeysConstants.localeLang,
            value: locale,
            type: DataTypes.string,
          );

          // Update locale
          Get.updateLocale(Locale(locale));

          // Close bottom sheet with scale animation
          Navigator.of(context).pop();
        },
        borderRadius: BorderRadius.circular(24.r),
        child: Container(
          height: 160.h,
          width: 120.w,
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.08),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: Colors.black.withOpacity(0.5),
              width: 2.h,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingAnimation(
                child: Container(
                  width: 60.w,
                  height: 60.w, 
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      flagPath,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 0.h),
              Text(
                languageName,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsFamilyAssetsConstants.bold,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                nativeName,
                style: TextStyle(
                  color: Colors.black.withOpacity(0.7),
                  fontSize: 14.sp,
                  fontFamily: FontsFamilyAssetsConstants.extraBold,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
