
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class ToastComponent {
  void showToast(BuildContext context,
      {required String message, required ToastTypes type}) {
    Get.snackbar(
      '',
      '',
      snackPosition: SnackPosition.BOTTOM,
      borderRadius: 12.r,
      margin: EdgeInsets.all(10.r),
      duration: const Duration(milliseconds: 2000),
      dismissDirection: DismissDirection.horizontal,
      backgroundColor: type == ToastTypes.error
          ? Colors.red
          : type == ToastTypes.success
              ? Colors.green
              : type == ToastTypes.info
                  ? Colors.blue
                  : Colors.red,
      isDismissible: true,
      titleText: const Text(
        '',
        style: TextStyle(color: Colors.white, fontSize: 0),
      ),
      boxShadows: [
        BoxShadow(
         
          spreadRadius: 3.r,
          blurRadius: 20.r,
          offset: const Offset(0, 0),
        ),
      ],
      padding: EdgeInsets.only(
        bottom: 20.h,
        top: 10.h,
        left: 25.w,
        right: 25.w,
      ),
      messageText: Row(
        children: [
          SvgPicture.asset(
            type == ToastTypes.success
                ? IconsConstatns.raynaaLik
                : type == ToastTypes.error
                    ? IconsConstatns.noSign
                    : type == ToastTypes.info
                        ? IconsConstatns.noSign
                        : IconsConstatns.noSign,
            color: Colors.white,
            width: 20.r,
            height: 20.r,
          ),
          const SizedBox(
            width: 10,
          ),
          SizedBox(
            width: Get.width - 115,
            child: Text(
              message,
             style: TextStyle(color: MainColors.whiteColor),
              maxLines: 10,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

enum ToastTypes {
  success,
  error,
  info,
  warning,
}
