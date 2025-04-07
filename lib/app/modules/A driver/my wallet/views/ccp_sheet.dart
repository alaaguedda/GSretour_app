import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/image_picker_component.dart';
import 'package:raynaa_app/app/core/components/others/image_with_title_component.dart';
import 'package:raynaa_app/app/core/components/others/multi_image_picker.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/others/success_sheet.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet.controller.dart';

class CcpSheet extends StatelessWidget {
  final WalletController walletController = Get.put(WalletController());

  CcpSheet({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool wantToPayInvoice = walletController.wantToPayInvoice.value ?? false ;
    bool wantToDeposit= walletController.wantToDeposit.value ?? false ;
    return Container(
      height: 670.h,
      padding: EdgeInsets.symmetric(horizontal: 22.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          
          children: [
            SizedBox(
              height: 20.sp,
            ),
            // Title
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  StringAssetsConstants.paymentDetails,
                  style: TextStyle(
                    fontFamily: FontsFamilyAssetsConstants.extraBold,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 22.h),

            // Wide Container with Numbers and Copy Icon
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1.r),
                borderRadius: BorderRadius.circular(15.r),
                color: Colors.grey[100],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "0888888888",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: "0888888888"));
                      SnackBarCustom(
                        gradient: LinearGradient(
                          colors: [
                            Color.fromARGB(255, 253, 181, 74), // Pale Orange
                            MainColors.primaryColor, // Orange
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        title: 'تم',
                        message: 'تم حفظ الرقم',
                      ).show();
                    },
                    child: Icon(
                      Icons.copy,
                      size: 24.sp,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Text Below Numbers
            Text(
              StringAssetsConstants.enterYourAccountHere,
              style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontFamily: FontsFamilyAssetsConstants.bold),
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ImageWithTitleComponent(
                    svgPath: ImagesConstants.sheck, title: 'هنا كيفية '),
              ],
            ),
            SizedBox(height: 16.h,),
            Text(
              StringAssetsConstants.enterYourAccountHere,
              style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontFamily: FontsFamilyAssetsConstants.bold),
            ),
            SizedBox(height: 8.h),

            // Numeric Text Field
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                border: Border.all(
                    color: const Color.fromARGB(255, 0, 0, 0), width: 1.r),
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: TextField(
                onChanged: (value) {
                  walletController.AmountFromAccount.value = value;
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(height: 32.h),
            wantToDeposit ?
            Text(
              StringAssetsConstants.enterMoneyAmount,
              style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontFamily: FontsFamilyAssetsConstants.bold),
            ):SizedBox(),
            SizedBox(height: 8.h),

            // Numeric Text Field
            wantToDeposit?
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                border: Border.all(
                    color: const Color.fromARGB(255, 0, 0, 0), width: 1.r),
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: TextField(
                onChanged: (value) {
                  walletController.RechargeAmount.value = value;
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: InputBorder.none,
                ),
              ),
            ):SizedBox(),
            SizedBox(height: 32.h),

            // Text Below Numeric Field
            Text(
              StringAssetsConstants.uploadPostalRecieptPhotHere,
              style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontFamily: FontsFamilyAssetsConstants.bold),
            ),
            SizedBox(height: 8.h),

            // Image Picker Component
            ImagePickerComponent(
              initialSvg: ImagesConstants.addImage,
              componentKey: StorageKeysConstants.goldenCardImagePicker,
              onImagePicked: (File? image) {
                walletController.CIBreceipt.value = image;
              },
            ),
            SizedBox(
              height: 80.h,
            ),
            Obx(() {
              if (walletController.onLoadingWalletdeposit.value || walletController.onLoadingPayInvoice.value) {
                return WaitAnimation();
              } else {
                return PrimaryButton(
                    text: StringAssetsConstants.finishOrder,
                    onPressed: () {
                      walletController.wantToDeposit.value! ?
                      walletController.depositCheck(context):walletController.payInvoice(context);
                    });
              }
            }),
            SizedBox(
              height: 20.sp,
            ),
          ],
        ),
      ),
    );
  }
}
