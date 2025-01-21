import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/animation_boom.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/controller/vehicle_type_controller.dart';

class VehicleTypeComponent extends StatelessWidget {
  final String svgAsset;
  final String bottomText;
  final double height; // Base size for the square component
  final double width; // Base size for the square component
  final int index; // Index of this component
  final VehicleTypeController controller = Get.put(VehicleTypeController());

  VehicleTypeComponent({
    Key? key,
    required this.svgAsset,
    required this.bottomText,
    required this.index,
    this.height = 150.0,
    this.width = 150.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Check if this component is selected
      final isSelected = controller.selectedIndex.value == index;

      return GestureDetector(
        onTap: () => controller.selectVehicleType(index),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Container(
            height: height.h, // Use ScreenUtil for responsive height
            width: width.w, // Use ScreenUtil for responsive width
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(
                  16.r), // Use ScreenUtil for responsive radius
              boxShadow: [
                BoxShadow(
                  color:
                      isSelected ? Colors.orange : Colors.black.withOpacity(0.1),
                  blurRadius: 6.r, // Use ScreenUtil for responsive blur
                  offset: Offset(0, 1.h), // Use ScreenUtil for responsive offset
                ),
              ],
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
                      child: Image.asset(
                        svgAsset,
                        width: 160.h,
                        height: 160.h,
                        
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
                      child: Center(
                        child: TypingText(
                          text: 
                          bottomText,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize:
                                19.sp, // Use ScreenUtil for responsive font size
                            fontWeight: FontWeight.bold,
                            fontFamily: FontsFamilyAssetsConstants.bold
                          ),
                          
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
