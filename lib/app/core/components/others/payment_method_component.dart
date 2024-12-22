import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentMethodController extends GetxController {
  var selectedIndex = (-1).obs;

  void selectMethod(int index) {
    selectedIndex.value = index;
  }
}

class PaymentMethodComponent extends StatelessWidget {
  final int index;
  final String text;
  final String svgPath;
  final PaymentMethodController controller;

  const PaymentMethodComponent({
    Key? key,
    required this.index,
    required this.text,
    required this.svgPath,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedIndex.value == index;

      return GestureDetector(
        onTap: () => controller.selectMethod(index),
        child: Container(
          height: 70.h,
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? Colors.orange : const Color.fromARGB(255, 201, 201, 201),
              width: isSelected ? 2.w : 1.w,
            ),
            borderRadius: BorderRadius.circular(25.r),
          ),
          padding: EdgeInsets.all(12.w),
          child: Row(
            children: [
              Container(
                height: 28.h,
                width: 28.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.orange,
                    width: 2.w,
                  ),
                ),
                child: isSelected
                    ? Container(
                        margin: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      )
                    : null,
              ),
              SizedBox(width: 12.w),
              SvgPicture.asset(svgPath, height: 28.h, width: 28.w),
              SizedBox(width: 12.w),
              Text(
                text,
                style: TextStyle(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
