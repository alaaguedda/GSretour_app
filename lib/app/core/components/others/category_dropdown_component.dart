import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/profile/controllers/share_company_controller.dart';
import 'package:raynaa_app/app/modules/profile/controllers/update_company_controller.dart';

class CategoryDropdown extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    final ShareCompanyController shareCompanyController =
        Get.put(ShareCompanyController());
    final CompanyDetailedController companyDetailedController =
        Get.put(CompanyDetailedController());

    return Obx(() {
      if (shareCompanyController.isLoadingCategories.value) {
        return CircularProgressIndicator();
      }

      if (shareCompanyController.availableCategories.isEmpty) {
        return Text(StringAssetsConstants.noCategoriesAvailable);
      }
      return Container(
        width: 298.w,
        padding: EdgeInsets.symmetric(horizontal: 10.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25.0).r,
          border: Border.all(color: Colors.black, width: 0.4.w),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: shareCompanyController.selectedCategoryId.value,
            isExpanded: true,
            icon: Icon(Icons.arrow_drop_down, color: Colors.black),
            onChanged: (int? newValue) {
              if (newValue != null) {
                shareCompanyController.updateCategory(newValue);
              }
            },
            hint: Row(
              children: [
                Icon(Icons.category, color: Colors.black),
                SizedBox(width: 8.0),
                Text(StringAssetsConstants.selectCategory),
              ],
            ),
            items: shareCompanyController.availableCategories.map(
              (category) {
                // Check if the image URL ends with .svg
                bool isSvg = category.image.toLowerCase().endsWith('.svg');

                return DropdownMenuItem<int>(
                  value: category.id,
                  child: Row(
                    children: [
                      // Conditionally display Svg or Network Image
                      isSvg
                          ? SvgPicture.network(
                              category.image,
                              width: 24.w,
                              height: 24.h,
                            )
                          : Image.network(
                              category.image,
                              width: 24.w,
                              height: 24.h,
                            ),
                      SizedBox(width: 8.0),
                      Text(
                        category.name,
                        style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.bold,fontSize: 18.sp),
                      ),
                    ],
                  ),
                );
              },
            ).toList(),
            menuMaxHeight: 300.w,
            
            selectedItemBuilder: (BuildContext context) {
  return shareCompanyController.availableCategories.map((category) {
    // Check if the image URL ends with .svg
    bool isSvg = category.image.toLowerCase().endsWith('.svg');

    return Row(
      children: [
        isSvg
            ? SvgPicture.network(
                category.image,
                width: 24.w,
                height: 24.h,
              )
            : Image.network(
                category.image,
                width: 24.w,
                height: 24.h,
              ),
        SizedBox(width: 8.0),
        placeHolderText(
          text: category.name,
          fontSize: 20.sp,
          fontFamily: FontsFamilyAssetsConstants.bold,
        ),
      ],
    );
  }).toList();
}

          ),
        ),
      );
    });
  }
}
