import 'dart:async'; // Importing async for Timer
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/sign_in/views/choose_account_type_view.dart';

class OtpValidationView extends StatefulWidget {
  @override
  _OtpValidationViewState createState() => _OtpValidationViewState();
}

class _OtpValidationViewState extends State<OtpValidationView> {
  int _start = 120; // 3 minutes in seconds
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    // Start the timer when the view is initialized
    _timer = Timer.periodic(Duration(seconds: 1), _onTimerTick);
  }

  @override
  void dispose() {
    // Cancel the timer when the widget is disposed
    _timer.cancel();
    super.dispose();
  }

  // Function to update the timer every second
  void _onTimerTick(Timer timer) {
    if (_start == 0) {
      timer.cancel();
    } else {
      setState(() {
        _start--;
      });
    }
  }

  // Function to format the timer as mm:ss
  String get _formattedTime {
    int minutes = _start ~/ 60;
    int seconds = _start % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 80.h),
            // Title
            Text(
              StringAssetsConstants.varifyPhoneNumber,
              style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants.extraBold,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8.h),
            // Subtitle
            Text(
              StringAssetsConstants.enterYourCode,
              style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants.light,
                fontSize: 16.sp,
                color: Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 50.h),
            // Timer
            Text(
              'الوقت المتبقي: $_formattedTime',
              style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants.bold,
                fontSize: 18.sp,
                color: MainColors.primaryColor, // Orange color
              ),
            ),
            SizedBox(height: 30.h),
            // OTP Field
            OtpTextField(
              disabledBorderColor: MainColors.primaryColor,
              numberOfFields: 6,
              borderColor: MainColors.primaryColor, // Orange color
              focusedBorderColor: MainColors.primaryColor,
              fieldWidth: 55.w, // Reduced width for smaller fields
              fieldHeight: 55.h,
              showFieldAsBox: true,
              borderRadius: BorderRadius.circular(8.r), // Slightly reduced border radius
              textStyle: TextStyle(
                fontSize: 18.sp, // Smaller font size
                fontWeight: FontWeight.bold,
              ),
              onCodeChanged: (String code) {
                // Handle code change
              },
              onSubmit: (String verificationCode) {
                // Handle OTP submission
                print("Verification Code: $verificationCode");
              },
            ),
            SizedBox(height: 20.h),
            // Row with two texts
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                 StringAssetsConstants.didNotRecieveCode,
                  style: TextStyle(
                    fontFamily: FontsFamilyAssetsConstants.light,
                    fontSize: 14.sp,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(width: 5.w),
                GestureDetector(
                  onTap: () {
                    print("Resend code tapped");
                  },
                  child: Text(
                    StringAssetsConstants.resend,
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.bold,
                      fontSize: 14.sp,
                      color: MainColors.primaryColor,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            // Custom Button
            PrimaryButton(
              text: StringAssetsConstants.confirm,
              width: double.infinity,
              height: 60.h,
              onPressed: () {
                
                Get.to(ChooseAccountTypeView());
              },
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
