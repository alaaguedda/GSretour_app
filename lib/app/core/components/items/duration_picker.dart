import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DurationPickerWidget extends StatelessWidget {
  final String initialDurationText;
  final Function(Duration?)? onDurationPicked;

  DurationPickerWidget({
    Key? key,
    this.initialDurationText = 'Select duration',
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
            title: const Text('Select Duration'),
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
                      minutes: controller.selectedMinutes.value),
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
        width: 160.w,
        padding:  EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.orange, width: 1.w),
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
                          : initialDurationText,
                      style:  TextStyle(fontSize: 16.sp, color: Colors.black),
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
  var selectedDuration = Rx<Duration?>(null);
}
