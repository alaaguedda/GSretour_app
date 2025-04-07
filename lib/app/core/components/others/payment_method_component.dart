import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/baridy_mob_sheet.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/ccp_sheet.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/golden_card_sheet.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/wallet_amount_sheet.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet.controller.dart';

class PaymentMethodController extends GetxController {
  
  final WalletController walletController = Get.put(WalletController());
  var selectedIndex = (-1).obs;

  void selectMethod(int index) {
    selectedIndex.value = index;
  }
}

class PaymentMethodComponent extends StatelessWidget {

  final WalletController walletController = Get.put(WalletController());

  final int index;
  final String text;
  final String svgPath;
  final PaymentMethodController controller;

  PaymentMethodComponent({
    Key? key,
    required this.index,
    required this.text,
    required this.svgPath,
    required this.controller,
  }) : super(key: key);

  void showBaridyMobsheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return BaridyMobSheet();
      },
    );
  }

  void showGolderCardSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return GoldenCardSheet();
      },
    );
  }

  void showCcpSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return CcpSheet();
      },
    );
  }

  void showWalletAmountSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return WalletAmountSheet();
      },
    );
  }

  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedIndex.value == index;

      return GestureDetector(
        onTap: () {
          walletController.AmountFromAccount.value = null;
          walletController.RechargeAmount.value = null;
          walletController.baridiMobReceipt.value = null;
          walletController.CIBreceipt.value = null;

          controller.selectMethod(index);

          if (index == 0) {
            walletController.paymentMethod.value = "baridi";
            showBaridyMobsheet(context);
          } else if (index == 1) {
            walletController.paymentMethod.value = "golden_card";

            showGolderCardSheet(context);
          } else if (index == 2) {
            walletController.paymentMethod.value = "ccp";

            // Do something else for index 2
            showCcpSheet(context);
          } else if (index == 3 &&
              (walletController.wantToPayInvoice.value ?? false)) {
            walletController.paymentMethod.value = "wallet";
            showWalletAmountSheet(context);
          }
        },
        child: Container(
          width: 388.w,
          height: 70.h,
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected
                  ? Colors.orange
                  : const Color.fromARGB(255, 201, 201, 201),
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
              Image.asset(svgPath, height: 28.h, width: 28.w),
              SizedBox(width: 12.w),
              Text(
                text,
                style: TextStyle(
                    fontSize: 19.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: FontsFamilyAssetsConstants.bold),
              ),
            ],
          ),
        ),
      );
    });
  }
}
