import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/animation_boom.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_as_driver_view.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';

class EditVehicalInformationView extends StatelessWidget {
  final TruckController truckController = Get.find<TruckController>();
  final UserController userController =
      Get.find<UserController>();
  final RxList<int> selectedIndexes = <int>[].obs;

  EditVehicalInformationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 50.h,
              ),
              // Top Row with Back Arrow and Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Icon(Icons.arrow_back, size: 24.w),
                  ),
                  Text(
                    StringAssetsConstants.editVehicalInformation,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: FontsFamilyAssetsConstants.bold,
                    ),
                  ),
                  SizedBox(width: 24.w), // Placeholder for alignment
                ],
              ),
              SizedBox(height: 24.h),

              // Big PNG Image
              BoomAnimation(
                child: Center(
                  child: Image.asset(
                    ImagesConstants.carryingGmc,
                    height: 200.h,
                    width: 380.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 26.h),

              // Orange Divider
              FadedDivider(
                color: MainColors.primaryColor,
                thickness: 3,
                width: 390.w,
              ),
              SizedBox(height: 16.h),

              // First Row with Text
              Row(
                children: [
                  TypingText(
                    text: StringAssetsConstants.vehicalInformation,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // First Row with Two Texts
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    StringAssetsConstants.type,
                    style: TextStyle(
                        fontFamily: FontsFamilyAssetsConstants.bold,
                        fontSize: 16.sp),
                  ),
                  SizedBox(
                    width: 40.w,
                  ),
                  Text(
                    "Toyota",
                    style: TextStyle(
                        fontFamily: FontsFamilyAssetsConstants.bold,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 4.h),

              // Similar Rows
              _buildDetailRow(StringAssetsConstants.vehicalModel, "Corolla"),
              _buildDetailRow(StringAssetsConstants.vehicalWeight, "2022"),
              _buildDetailRow(StringAssetsConstants.vehicalNumber, "White"),
              SizedBox(height: 16.h),

              // Section Header
              Row(
                children: [
                  TypingText(
                    text: StringAssetsConstants.photosAndPapers,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Feature Rows with Checkboxes
              _buildFeatureRow(0, StringAssetsConstants.vehicalPhotos),
              _buildFeatureRow(1, StringAssetsConstants.greyCard),
              _buildFeatureRow(2, StringAssetsConstants.drivingLicense),
              _buildFeatureRow(3, StringAssetsConstants.insuranceCertificate),
              _buildFeatureRow(4, StringAssetsConstants.scannerCertificate),
              _buildFeatureRow(5, StringAssetsConstants.agencyDocuments),
              SizedBox(height: 36.h),

              // Empty Container
              PrimaryButton(
                  text: StringAssetsConstants.EDIT,
                  onPressed: () {
                    truckController.fetchcategories();
                    userController.updateTruckState.value = true;
                    print("this is the step ${userController.currentStep.value}");
                    Get.to(SignInAsDriverView());
                  })
            ],
          ),
        ),
      ),
    );
  }

  // Helper Method for Detail Rows
  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: 120.w,
          child: Text(
            label,
            style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants.bold, fontSize: 16.sp),
          ),
        ),
        SizedBox(
          width: 16.w,
        ),
        Text(
          value,
          style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.bold,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // Helper Method for Feature Rows with Checkboxes
  Widget _buildFeatureRow(int index, String feature) {
    return Obx(() {
      final isSelected = selectedIndexes.contains(index);

      return Padding(
        padding: EdgeInsets.all(2.0.r),
        child: GestureDetector(
          onTap: () {
            if (isSelected) {
              selectedIndexes.remove(index);
            } else {
              selectedIndexes.add(index);
            }
          },
          child: AnimationAllDirection(
            delay: index * 30 + 300,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  feature,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                ),
                Container(
                  height: 28.h,
                  width: 28.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6.r),
                    color: isSelected ? Colors.orange : Colors.transparent,
                    border: Border.all(
                      color: isSelected ? Colors.orange : Colors.grey,
                      width: 1.5.w,
                    ),
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check,
                          size: 16.w,
                          color: Colors.white,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
