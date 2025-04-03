import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class DurationPickerWidget extends StatelessWidget {
  final Function(int?)? onHoursPicked;

  DurationPickerWidget({
    Key? key,
    this.onHoursPicked,
  }) : super(key: key);

  final DurationPickerController controller =
      Get.put(DurationPickerController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        int? pickedHours = await Get.dialog<int>(
          Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: EdgeInsets.all(20.w),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeInOut,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    StringAssetsConstants.selectDuration,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: MainColors.primaryColor,
                      fontFamily: FontsFamilyAssetsConstants.bold
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Obx(() => Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22).r,
                              border: Border.all(
                                  color: MainColors.primaryColor, width: 2.w),
                            ),
                            width: 260.w, // Fixed width for dropdown menu
                            height: 50.h, // Fixed height for dropdown menu
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<int>(
                                value: controller.selectedHours.value,
                                dropdownColor: Colors.white,
                                icon: Icon(Icons.arrow_drop_down,
                                    size: 30.sp,
                                    color: MainColors.primaryColor),
                                elevation: 2,
                                isExpanded: true,
                                alignment: Alignment
                                    .center, // Centers the selected value
                                style: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                                items: List.generate(16, (index) => index * 4)
                                    .map((hour) => DropdownMenuItem(
                                          value: hour,
                                          child: Center(
                                            // Centering dropdown items
                                            child: Text(
                                              '$hour ${StringAssetsConstants.hour}',
                                              style: TextStyle(
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w500,
                                                                      fontFamily: FontsFamilyAssetsConstants.bold

                                              ),
                                            ),
                                          ),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  controller.selectedHours.value = value ?? 0;
                                },
                                menuMaxHeight:
                                    200.h, // Ensures scrolling if needed
                              ),
                            ),
                          )),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Get.back(),
                        child: Text(
                          StringAssetsConstants.cancel,
                          style: TextStyle(
                                                  fontFamily: FontsFamilyAssetsConstants.bold

                            ,fontSize: 18.sp,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      ElevatedButton(
                        onPressed: () => Navigator.of(context)
                            .pop(controller.selectedHours.value),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MainColors.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 10.h),
                        ),
                        child: Text(
                          StringAssetsConstants.confirm,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                                                  fontFamily: FontsFamilyAssetsConstants.bold

                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );

        if (pickedHours != null) {
          controller.selectedHours.value = pickedHours;
          if (onHoursPicked != null) {
            onHoursPicked!(pickedHours);
          }
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 50),
        curve: Curves.easeInOut,
        height: 50.h,
        width: 180.w,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: MainColors.primaryColor, width: 1.5.w),
          borderRadius: BorderRadius.circular(25.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.timer,
              color: MainColors.primaryColor,
              size: 24.sp,
            ),
            SizedBox(width: 8.w),
            Obx(() => Text(
                  controller.selectedHours.value != null
                      ? '${controller.selectedHours.value} ${StringAssetsConstants.hour}'
                      : StringAssetsConstants.selectDuration,
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                                          fontFamily: FontsFamilyAssetsConstants.bold

                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class DurationPickerController extends GetxController {
  var selectedHours = 0.obs;
}
