import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/choose_account_type_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_as_driver_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_as_renter_view.dart';
import 'package:raynaa_app/app/settings/app_setting_controller.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';

class ChooseAccountTypeView extends StatelessWidget {
  final UserController userController =
      Get.find<UserController>();
  final ChooseAccountTypeController controller =
      Get.put(ChooseAccountTypeController());
      final TruckController truckController = Get.find<TruckController>();
  final AppSettingController appSettingController =
      Get.put(AppSettingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 0.w),
        child: Column(
          children: [
            SizedBox(height: 100.h),
            // Title
            Text(
              StringAssetsConstants.chooseAccountType,
              style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsFamilyAssetsConstants.extraBold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10.h),
            // Subtitle
            Text(
              StringAssetsConstants.signInBasedOnServiceType,
              style: TextStyle(
                  fontSize: 16.sp,
                  color: const Color.fromARGB(255, 117, 117, 117),
                  fontFamily: FontsFamilyAssetsConstants.light),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 210.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Driver Button
                Obx(() => _buildSpecialButton(
                      title: StringAssetsConstants.signInAsDriver,
                      svgPath: ImagesConstants.driverAccount,
                      isSelected: controller.selectedType.value == 1,
                      onTap: () => controller.chooseAccountType(1),
                    )),
                SizedBox(height: 40.h),
                // Renter Button
                Obx(() => _buildSpecialButton(
                      title: StringAssetsConstants.signInAsRenter,
                      svgPath: ImagesConstants.renterAccount,
                      isSelected: controller.selectedType.value == 2,
                      onTap: () => controller.chooseAccountType(2),
                    )),
                SizedBox(height: 200.h),
                // Normal Button
                Container(),
              ],
            ),
            PrimaryButton(
                text: StringAssetsConstants.next,
                onPressed: () {
                  appSettingController.fetchAppSettings();
                  truckController.fetchcategories();

                  if (controller.selectedType.value == 0) {
                    SnackBarCustom(title: 'خطا', message: 'يجب اختيار صنف')
                        .show();
                  } else if (controller.selectedType.value == 1) {
                    userController.chosenRole.value = "driver";
                    Get.to(SignInAsDriverView());
                  } else {
                    userController.chosenRole.value = "renter";
                    Get.to(SignInAsRenterView());
                  }
                }),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialButton({
    required String title,
    required String svgPath,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    // Check for current language direction (LTR or RTL)
    bool isRtl =
        Get.locale?.languageCode == 'ar'; // Arabic is RTL, others are LTR

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 320.w,
        height: 100.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(0.r),
          gradient: LinearGradient(
            colors: isSelected
                ? [MainColors.primaryColor, Colors.white] // Selected state
                : [Colors.grey, Colors.white], // Default state
            begin: isRtl ? Alignment.centerLeft : Alignment.centerRight,
            end: isRtl ? Alignment.centerRight : Alignment.centerLeft,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: MainColors.primaryColor.withOpacity(0.6),
                    blurRadius: 10,
                    spreadRadius: 3,
                  ),
                ]
              : [],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Text
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: FontsFamilyAssetsConstants.extraBold,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            // Circle with SVG
            Positioned(
              right: isRtl ? -40.w : null, // Mirror position based on language
              left: isRtl ? null : -40.w, // Mirror position based on language
              bottom: -10.h,
              top: -10.h,
              child: Container(
                width: 110.h,
                height: 110.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: MainColors.primaryColor.withOpacity(0.6),
                            blurRadius: 10,
                            spreadRadius: 3,
                          ),
                        ]
                      : [
                          BoxShadow(
                            color: MainColors.greyColor.withOpacity(0.6),
                            blurRadius: 10,
                            spreadRadius: 3,
                          ),
                        ],
                ),
                child: Center(
                  child: Image.asset(
                    svgPath,
                    width: 108.w,
                    height: 108.h,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
