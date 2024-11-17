import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/category_component.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/shimmers/category_compoeent_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/category/controllers/category_controller.dart';
import 'package:raynaa_app/app/modules/category/views/category_detail_page.dart';
import 'package:raynaa_app/app/modules/notification/views/notification_view.dart';

class CategoryView extends StatelessWidget {
  CategoryView({Key? key}) : super(key: key);
  final CategoryController categoryController = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
              child: SvgPicture.asset(
            ImagesConstants.background,
            fit: BoxFit.cover,
          )),
          // Content
          Column(
            children: [
              SizedBox(
                height: 60.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0).r,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        child: Center(
                          child: SvgPicture.asset(
                            IconsConstatns.noSign,
                            height: 36.h,
                            color: MainColors.blackColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  placeHolderText(
                      text: StringAssetsConstants.categories,
                      fontSize: 30.sp,
                      fontFamily: FontsFamilyAssetsConstants.extraBold),
                  SizedBox(
                    width: 60.w,
                  )
                ],
              ),
              // Fixed Text Field

              // Manually Add CategoryComponents in Grid View
              Expanded(
                child: Obx(() {
                  if (categoryController.isLoadingCategories.value) {
                    // Show grid of shimmer components while loading
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 0.0.w),
                      child: GridView.count(
                        crossAxisCount: 4, // 4 items horizontally
                        crossAxisSpacing: 0.w,
                        mainAxisSpacing: 40.h,
                        children: List.generate(
                            16,
                            (index) =>
                                CategoryComponentShimmer()), // Display 8 shimmer placeholders
                      ),
                    );
                  }

                  if (categoryController.availableCategories.isEmpty) {
                    return Center(
                        child:
                            Text(StringAssetsConstants.noCategoriesAvailable));
                  }

                  // Show actual category components once data is loaded
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0.0.w),
                    child: GridView.count(
                      crossAxisCount: 4, // 4 items horizontally
                      crossAxisSpacing: 0.w,
                      mainAxisSpacing: 40.h,
                      children: categoryController.availableCategories
                          .map((category) => CategoryComponent(
                                svgAssetPath: category.image,
                                name: category.name,
                                categoryId: category.id,
                              ))
                          .toList(),
                    ),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
