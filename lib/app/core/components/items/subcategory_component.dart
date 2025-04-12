import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/styles/animation_boom.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/truck_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/controller/vehicle_type_controller.dart';

class SubcategoryComponent extends StatelessWidget {
  final SubcategoryModel subCategory;

  SubcategoryComponent({
    Key? key,
    required this.subCategory,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Check if this component is selected

    return Padding(
      padding: EdgeInsets.all(12.0).r,
      child: Container(
        height: 150.h, // Use ScreenUtil for responsive height
        width: 150.w, // Use ScreenUtil for responsive width
        decoration: BoxDecoration(
          border: Border.all(color: MainColors.primaryColor, width: 1.w),
          color: Colors.white,
          borderRadius: BorderRadius.circular(
              16.r), // Use ScreenUtil for responsive radius
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
              16.r), // Use ScreenUtil for responsive radius
          child: Column(
            children: [
              // Top 70%: SVG section
              Expanded(
                flex: 7, // 70% of the container's height
                child: BoomAnimation(
                  child: subCategory.image != null
    ? subCategory.image!.toLowerCase().endsWith('.svg')
        ? SvgPicture.network(
            subCategory.image!,
            width: 160.h,
            height: 160.h,
            fit: BoxFit.cover,
          )
        : Image.network(
            subCategory.image!,
            width: 160.h,
            height: 160.h,
            fit: BoxFit.fitWidth,
          )
                      : Container(
                          height: 150.h,
                          width: 150.w,
                          child: Image.asset(
                            ImagesConstants.carryingGmc,
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                ),
              ),
              // Bottom 30%: Gradient and text
              Expanded(
                flex: 3, // 30% of the container's height
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        MainColors.primaryColor,
                        MainColors.shadeColor,
                      ],
                    ),
                  ),
                  child: Padding(
                    padding:  EdgeInsets.all(8.0).r,
                    child: Center(
                      child: TypingText(
                        duration: Duration(milliseconds: 20),
                        text: subCategory.name,
                        style: TextStyle(
                          overflow: TextOverflow.ellipsis,
                            color: Colors.black,
                            fontSize:
                                19.sp, // Use ScreenUtil for responsive font size
                            fontWeight: FontWeight.bold,
                            fontFamily: FontsFamilyAssetsConstants.bold),
                      ),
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
