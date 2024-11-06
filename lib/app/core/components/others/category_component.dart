import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart';
import 'package:raynaa_app/app/core/components/cards/company_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/modules/category/views/category_detail_page.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:shimmer/shimmer.dart';

class CategoryComponent extends StatelessWidget {
  final CompanyController companyController = Get.put(CompanyController());
  final String svgAssetPath;
  final String name;
  final int categoryId; // New field for category

  CategoryComponent({
    required this.svgAssetPath,
    required this.name,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        companyController.searchController.clear();
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CategoryDetailPage(
              categoryId: categoryId,
              categoryName: name,
            ),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h), // Small vertical padding
        child: Container(
          height: 170.h, // Adjusted height to fit within screen
          width: 90.w,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                  border: Border.all(
                    color: Colors.transparent,
                    width: 2,
                  ),
                ),
                padding:
                    EdgeInsets.only(left: 8.0, bottom: 7, right: 8.0, top: 8.r)
                        .r,
                child: (svgAssetPath.endsWith('.svg'))
    ? SvgPicture.network(
        svgAssetPath, // Unique SVG URL for each component
        height: 40.0.h,
        width: 40.0.w,
        placeholderBuilder: (context) => Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            height: 40.0.h, // Same height as the SVG
            width: 40.0.w, // Same width as the SVG
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.rectangle,
            ),
          ),
        ),
        fit: BoxFit.cover,
      )
    : Image.network(
        svgAssetPath,
        height: 40.0.h,
        width: 40.0.w,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 40.0.h,
              width: 40.0.w,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.rectangle,
              ),
            ),
          );
        },
        fit: BoxFit.cover,
      ),

              ),
              SizedBox(height: 5.h),
              Flexible(
                // Allows text to adjust based on available space
                child: Container(
                  width: 90.w,
                  height: 120.h, // Keep the width as needed
                  // Remove the fixed height to allow for dynamic height based on content
                  child: Text(
                    name,
                    maxLines: 2, // Adjust this value as needed for your design
                    overflow: TextOverflow
                        .ellipsis, // This allows text to wrap to the next line
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.light,
                      color: Colors.black,
                      fontSize:
                          Get.locale?.languageCode == 'ar' ? 14.sp : 14.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
