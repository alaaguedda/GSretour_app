import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class EditVehicalInformationView extends StatelessWidget {
  final RxList<int> selectedIndexes = <int>[].obs;

  EditVehicalInformationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 50.h,
            ),
            // Top Row with Back Arrow and Title
            Row(
              children: [
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Icon(Icons.arrow_back, size: 24.w),
                ),
                Expanded(
                  child: Text(
                    "Edit Vehicle Information",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: FontsFamilyAssetsConstants.bold,
                    ),
                  ),
                ),
                SizedBox(width: 24.w), // Placeholder for alignment
              ],
            ),
            SizedBox(height: 24.h),

            // Big PNG Image
            Center(
              child: SvgPicture.asset(
                ImagesConstants.truckExample,
                height: 200.h,
                width: 200.w,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16.h),

            // Orange Divider
            Divider(
              color: Colors.orange,
              thickness: 2.h,
            ),
            SizedBox(height: 16.h),

            // First Row with Text
            Row(
              children: [
                Text(
                  "Vehicle Details",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: FontsFamilyAssetsConstants.bold,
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
                  "Make",
                  style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.bold,
                      fontSize: 16.sp),
                ),
                SizedBox(width: 40.w,),
                Text(
                  "Toyota",
                  style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.bold,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Similar Rows
            _buildDetailRow("Model", "Corolla"),
            _buildDetailRow("Year", "2022"),
            _buildDetailRow("Color", "White"),
            SizedBox(height: 16.h),

            // Section Header
            Row(
              children: [
                Text(
                  "Features",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Feature Rows with Checkboxes
            _buildFeatureRow(0, "Air Conditioning"),
            _buildFeatureRow(1, "GPS Navigation"),
            _buildFeatureRow(2, "Leather Seats"),
            _buildFeatureRow(3, "Sunroof"),
            _buildFeatureRow(4, "Heated Seats"),
            _buildFeatureRow(5, "Bluetooth Connectivity"),
            SizedBox(height: 36.h),

            // Empty Container
            Center(child: PrimaryButton(text: 'تاكيد', onPressed: () {}))
          ],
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
          width: 60.w,
          child: Text(
            label,
            style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants.bold, fontSize: 16.sp),
          ),
        ),
        SizedBox(width: 16.w,),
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
      );
    });
  }
}
