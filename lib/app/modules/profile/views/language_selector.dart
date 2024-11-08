import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/category/controllers/category_controller.dart';

void showLanguageSelector(BuildContext context) {
  final CategoryController categoryController = Get.put(CategoryController());
  showModalBottomSheet(
    backgroundColor: MainColors.whiteColor,
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(50.0).r),
    ),
    builder: (BuildContext context) {
      return Container(
        padding: EdgeInsets.all(20),
        width: 440.w,
        height: 250, // Adjust this height as needed
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Select Language',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLanguageButton(
                    IconsConstatns.algerianFlag, 'Arabic', 'العربية', () {
                  // Logic to change to Arabic
                  LocalStorageService.saveData(
                      key: StorageKeysConstants.localeLang,
                      value: 'ar',
                      type: DataTypes.string);
                  Get.updateLocale(Locale('ar'));
                  categoryController.fetchCategories();
                  Get.back(); // Close the bottom sheet
                }),
                _buildLanguageButton(
                    IconsConstatns.frenchFlag, 'French', 'Français', () {
                  // Logic to change to French
                  LocalStorageService.saveData(
                      key: StorageKeysConstants.localeLang,
                      value: 'fr',
                      type: DataTypes.string);

                  Get.updateLocale(Locale('fr'));
                  categoryController.fetchCategories();
                  Get.back(); // Close the bottom sheet
                }),
              ],
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildLanguageButton(
    String flagPath, String label, String displayText, VoidCallback onPressed) {
  return GestureDetector(
    onTap: onPressed,
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 120.w, // Adjust the size of the button
        height: 120.h,
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 255, 255, 255)
              .withOpacity(0.7), // Button background color
          borderRadius: BorderRadius.circular(15), // Rounded corners
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 5,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              flagPath, // Path to your PNG image
              height: 50.h, // Use ScreenUtil for height
            ),
            Center(
              child: Text(
                displayText,
                style: TextStyle(
                    fontSize: 18,
                    color: MainColors.blackColor,
                    fontFamily: FontsFamilyAssetsConstants.bold),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
