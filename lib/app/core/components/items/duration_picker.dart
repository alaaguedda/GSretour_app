import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class DurationPickerWidget extends StatelessWidget {
  final Function(Duration?)? onDurationPicked;

  DurationPickerWidget({
    Key? key,
    this.onDurationPicked,
  }) : super(key: key);

  final DurationPickerController controller =
      Get.put(DurationPickerController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        Duration? pickedDuration = await Get.dialog<Duration>(
          AlertDialog(
            title: placeHolderText(
                text: StringAssetsConstants.selectDuration,
                fontSize: 26.sp,
                fontFamily: FontsFamilyAssetsConstants.bold),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Hours:'),
                    Obx(() => DropdownButton<int>(
                          value: controller.selectedHours.value,
                          items: List.generate(24, (index) => index)
                              .map((hour) => DropdownMenuItem(
                                    value: hour,
                                    child: Text(hour.toString()),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            controller.selectedHours.value = value ?? 0;
                          },
                        )),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Minutes:'),
                    Obx(() => DropdownButton<int>(
                          value: controller.selectedMinutes.value,
                          items: List.generate(60, (index) => index)
                              .map((minute) => DropdownMenuItem(
                                    value: minute,
                                    child: Text(minute.toString()),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            controller.selectedMinutes.value = value ?? 0;
                          },
                        )),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(
                  Duration(
                      hours: controller.selectedHours.value,
                      minutes: controller.selectedMinutes.value,
                      seconds: 00),
                ),
                child: const Text('OK'),
              ),
            ],
          ),
        );

        if (pickedDuration != null) {
          controller.selectedDuration.value = pickedDuration;
          if (onDurationPicked != null) {
            onDurationPicked!(pickedDuration);
          }
        }
      },
      child: Container(
        height: 50.h,
        width: 170.w,
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
        decoration: BoxDecoration(
          border: Border.all(color: MainColors.primaryColor, width: 1.w),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(Icons.timer, color: Colors.orange),
                SizedBox(width: 5.w),
                Obx(() => Text(
                      controller.selectedDuration.value != null
                          ? '${controller.selectedDuration.value!.inHours}h ${controller.selectedDuration.value!.inMinutes % 60}m'
                          : StringAssetsConstants.selectDuration,
                      style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.black,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DurationPickerController extends GetxController {
  var selectedHours = 0.obs;
  var selectedMinutes = 0.obs;
  var selectedSeconds = 0.obs;
  var selectedDuration = Rx<Duration?>(null);
}
