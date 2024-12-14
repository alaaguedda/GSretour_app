import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/choose_account_type_controller.dart';

class ChooseAccountTypeView extends StatelessWidget {
  final ChooseAccountTypeController controller = Get.put(ChooseAccountTypeController());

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
              'Title Goes Here',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10.h),
            // Subtitle
            Text(
              'Smaller text goes here',
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 210.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Driver Button
                Obx(() => _buildSpecialButton(
                      title: 'سائق',
                      svgPath: ImagesConstants.driver,
                      isSelected: controller.selectedType.value == 1,
                      onTap: () => controller.chooseAccountType(1),
                    )),
                SizedBox(height: 40.h),
                // Renter Button
                Obx(() => _buildSpecialButton(
                      title: 'مستاجر',
                      svgPath: ImagesConstants.renter,
                      isSelected: controller.selectedType.value == 2,
                      onTap: () => controller.chooseAccountType(2),
                    )),
                SizedBox(height: 200.h),
                // Normal Button
                Container(),
              ],
            ),
            PrimaryButton(text: 'التالي', onPressed: (){})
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
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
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
              right: -40.w,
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
                  child: SvgPicture.asset(
                    svgPath,
                    width: 50.h,
                    height: 50.h,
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
