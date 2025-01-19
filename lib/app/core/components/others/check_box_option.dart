import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

// Controller
class CheckBoxController extends GetxController {
  var selectedIndex = (-1).obs; // Initially, no box is selected

  void toggleSelection(int index) {
    if (selectedIndex.value == index) {
      selectedIndex.value = -1; // Uncheck if the same box is clicked
    } else {
      selectedIndex.value = index; // Select the clicked box
    }
  }
}

// CheckboxOption Component
class CheckBoxOption extends StatelessWidget {
  final int index;
  final String text;

  const CheckBoxOption({
    Key? key,
    required this.index,
    this.text = 'Option',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CheckBoxController>();

    return GestureDetector(
      onTap: () => controller.toggleSelection(index),
      child: Row(
        children: [
          Obx(() {
            bool isSelected = controller.selectedIndex.value == index;
            return Container(
              width: 24.w,
              height: 24.h,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2.w),
              ),
              child: isSelected
                  ? Container(
                      margin:  EdgeInsets.all(2.r), // Gap from the border
                      decoration: BoxDecoration(
                        color: MainColors.primaryColor,
                      ),
                    )
                  : null,
            );
          }),
           SizedBox(width: 8.w),
          Text(
            text,
            style:  TextStyle(fontSize: 16.sp,fontFamily: FontsFamilyAssetsConstants.bold),
          ),
        ],
      ),
    );
  }
}
