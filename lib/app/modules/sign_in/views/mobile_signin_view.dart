import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/sign_in/views/otp_validation_view.dart';

class MobileSigninView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
              colors: [
                MainColors.primaryColor, // Orange color
                MainColors.shadeColor, // Light orange color
              ],
            ),
          ),
        ),
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Icon(Icons.arrow_back, color: Colors.white),
            ),
            Spacer(),
            Text(
              StringAssetsConstants.SignInWithPhone,
              style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants.extraBold,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Spacer(),
            SizedBox(
              width: 30.w,
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 60.h),
            // Big title
            TypingText(
              text: StringAssetsConstants.verifyPhoneNumber,
              style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants
                    .extraBold, // Replace with your font family
                fontSize: 32.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              duration:
                  const Duration(milliseconds: 100), // Adjust typing speed
            ),
            SizedBox(height: 8.h),
            // Smaller text
            Container(
              width: 250.w,
              child: Text(
                StringAssetsConstants.weWillSendVarificationCode,
                style: TextStyle(
                  fontFamily: FontsFamilyAssetsConstants.light,
                  fontSize: 16.sp,
                  color: Colors.grey[700],
                ),
              ),
            ),
            SizedBox(height: 55.h),
            Row(
              children: [
                placeHolderText(
                    text: StringAssetsConstants.enterYourPhoneNumber,
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.bold)
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            // Row with two containers
            Row(
              children: [
                // Wide container with text field
                Expanded(
                  flex: 3,
                  child: Container(
                    height: 60.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 18.h),
                        hintStyle: TextStyle(fontSize: 14.sp),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide:
                              BorderSide(color: Colors.orange, width: 2.w),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide:
                              BorderSide(color: Colors.black, width: 2.w),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                // Less wide container with arrow and prefix
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 60.h,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.black,
                        width: 2.w,
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '213 +',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(Icons.arrow_drop_down, size: 24.sp),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 50.h,
            ),
            PrimaryButton(
                text: StringAssetsConstants.recieveCode,
                onPressed: () {
                  Get.to(OtpValidationView());
                }),
          ],
        ),
      ),
    );
  }
}
