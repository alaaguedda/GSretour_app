import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/modules/category/views/category_detail_page.dart';
import 'package:shimmer/shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class CategoryComponent extends StatelessWidget {
  final String svgAssetPath;
  final String name;
  final int categoryId;

  CategoryComponent({
    required this.svgAssetPath,
    required this.name,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CategoryDetailPage(
              categoryId: categoryId,
              categoryName: name,
            ),
          ),
        );
      },
      child: Container(
        width: 90.w,
        child: Column(
          mainAxisSize: MainAxisSize.min, // Use minimum space needed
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
              padding: EdgeInsets.all(8.r),
              child: svgAssetPath.endsWith('.svg')
                  ? SvgPicture.network(
                      svgAssetPath,
                      height: 40.h,
                      width: 40.w,
                      placeholderBuilder: (context) => Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          height: 40.h,
                          width: 40.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.rectangle,
                          ),
                        ),
                      ),
                      fit: BoxFit.contain,
                    )
                  : Image.network(
                      svgAssetPath,
                      height: 40.h,
                      width: 40.w,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(
                            height: 40.h,
                            width: 40.w,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.rectangle,
                            ),
                          ),
                        );
                      },
                      fit: BoxFit.contain,
                    ),
            ),
            SizedBox(height: 8.h),
            Container(
              constraints: BoxConstraints(minHeight: 40.h), // Minimum height for text
              child: Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: FontsFamilyAssetsConstants.light,
                  color: Colors.black,
                  fontSize: Get.locale?.languageCode == 'ar' ? 14.sp : 14.sp,
                  height: 1.2, // Add line height for better text spacing
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}