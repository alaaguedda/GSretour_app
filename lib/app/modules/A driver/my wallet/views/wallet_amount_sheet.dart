import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/image_picker_component.dart';
import 'package:raynaa_app/app/core/components/others/multi_image_picker.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/others/success_sheet.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet.controller.dart';

class WalletAmountSheet extends StatelessWidget {
  final WalletController walletController = Get.put(WalletController());
  WalletAmountSheet({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool wantToPayInvoice = walletController.wantToPayInvoice.value ?? false;
    bool wantToDeposit = walletController.wantToDeposit.value ?? false;
    return Container(
      height: 400.h,
      width: 420.w,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 20.w,
            ),
            Container(
              height: 90.h,
              decoration: BoxDecoration(
                color: MainColors.primaryColor.withOpacity(0.8),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: IntrinsicWidth(
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 6.h).r,
                  child: Column(
                    children: [
                      placeHolderText(
                        color: Colors.white,
                        text:
                            '${StringAssetsConstants.yourCurrentBalance + ' : '}',
                        fontSize: 22.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            size: 26.h,
                            color: const Color.fromARGB(255, 255, 255, 255),
                            Icons.account_balance_wallet,
                          ),
                          SizedBox(width: 4.w),
                          placeHolderText(
                            color: const Color.fromARGB(255, 255, 255, 255),
                            text:
                                '${walletController.walletData.value.balance ?? 0}',
                            fontSize: 40.sp,
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                          ),
                          SizedBox(width: 8.w),
                          placeHolderText(
                            color: const Color.fromARGB(255, 255, 255, 255),
                            text: StringAssetsConstants.DA,
                            fontSize: 30.sp,
                            fontFamily: FontsFamilyAssetsConstants.bold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Title

            SizedBox(
              height: 30.w,
            ),
            placeHolderText(
                text: "${StringAssetsConstants.AmountDue + ' : '} ",
                fontSize: 22.sp,
                fontFamily: FontsFamilyAssetsConstants.bold),
            // Title
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                placeHolderText(
                    color: const Color.fromARGB(255, 255, 1, 1),
                    text:
                        '${'    ' + walletController.amountToPay.value.toString() + ' ' + StringAssetsConstants.DA + '  -  '}',
                    fontSize: 50.sp,
                    fontFamily: FontsFamilyAssetsConstants.extraBold),
                SizedBox(
                  width: 8.w,
                ),
              ],
            ),
            SizedBox(
              height: 90.h,
            ),

            Obx(() {
              if (walletController.onLoadingPayInvoice.value) {
                return WaitAnimation();
              } else {
                return PrimaryButton(
                    text: StringAssetsConstants.Pay,
                    onPressed: () {
                      walletController.payInvoiceCheck(context);
                    });
              }
            }),
            SizedBox(
              height: 20.h,
            ),
          ],
        ),
      ),
    );
  }
}
