import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/controllers/gender_selection_controler.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/controllers/driver_user_controller.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';

class GenderSelectionWidget extends StatefulWidget {
  @override
  _GenderSelectionWidgetState createState() => _GenderSelectionWidgetState();
}

class _GenderSelectionWidgetState extends State<GenderSelectionWidget>
    with TickerProviderStateMixin {
  AnimationController? _leftController;
  AnimationController? _rightController;
  late Animation<Offset> _leftAnimation;
  late Animation<Offset> _rightAnimation;

  final UserController userController = Get.find();

  @override
  void initState() {
    super.initState();

    _leftController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 650),
    );

    _rightController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 650),
    );

    _leftAnimation = Tween<Offset>(
      begin: Offset(-0.4, 0),
      end: Offset(0, 0),
    ).chain(CurveTween(curve: Curves.elasticOut)).animate(_leftController!);

    _rightAnimation = Tween<Offset>(
      begin: Offset(0.4, 0),
      end: Offset(0, 0),
    ).chain(CurveTween(curve: Curves.elasticOut)).animate(_rightController!);

    _leftController!.forward();
    _rightController!.forward();
  }

  @override
  void dispose() {
    _leftController?.dispose();
    _rightController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Stack(
        children: [
          // Female selection
          Align(
            alignment: Alignment.centerLeft, // Always align left
            child: SlideTransition(
              position: _leftAnimation,
              child: GestureDetector(
                onTap: () {
                  userController.selectGender('female');
                  Navigator.pop(context);
                },
                child: Container(
                  width: 180.w,
                  height: 180.w,
                  margin: EdgeInsets.only(left: 16.w),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: Color.fromARGB(255, 209, 98, 111), width: 5.w),
                    borderRadius: BorderRadius.circular(100.r),
                    color: MainColors.whiteColor,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Use a network image for the Female icon
                      LottieBuilder.asset(AnimationAssetsConstants.womanSmile),
                      SizedBox(height: 0.h),
                      Text(
                        StringAssetsConstants.female,
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.extraBold,
                          fontSize: 18.sp,
                          color:
                              Colors.black, // Set the text color to avoid red
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Male selection
          Align(
            alignment: Alignment.centerRight, // Always align right
            child: SlideTransition(
              position: _rightAnimation,
              child: GestureDetector(
                onTap: () {
                  userController.selectGender('male');
                  Navigator.pop(context);
                },
                child: Container(
                  width: 180.w,
                  height: 180.w,
                  margin: EdgeInsets.only(right: 16.w),
                  decoration: BoxDecoration(
                    border:
                        Border.all(color: Color.fromARGB(223, 53, 94, 219), width: 5.w),
                    borderRadius: BorderRadius.circular(100.r),
                    color: MainColors.whiteColor,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Use a network image for the Male icon
                      LottieBuilder.asset(
                        AnimationAssetsConstants.manSmile,
                        
                        
                      ),
                      SizedBox(height: 0.h),
                      Text(
                        StringAssetsConstants.male,
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.extraBold,
                          fontSize: 18.sp,
                          color:
                              Colors.black, // Set the text color to avoid red
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
