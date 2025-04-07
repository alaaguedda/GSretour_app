import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/payment_method_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet.controller.dart';

class PaymentMethodsView extends StatelessWidget {
  final int? AmountToCut;
  final WalletController walletController = Get.put(WalletController());

  final PaymentMethodController controller = Get.put(PaymentMethodController());

  PaymentMethodsView({Key? key,
   this.AmountToCut}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool wantToPayInvoice = walletController.wantToPayInvoice.value ?? false;
    bool wantToDeposit = walletController.wantToDeposit.value ?? false;
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Column(
        children: [
          SizedBox(
            height: 40.h,
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.h),
            width: double.infinity,
            color: MainColors.whiteColor,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(Icons.arrow_back_ios)),
                ),
                Container(
                  width: 290.w,
                  child: Center(
                    child: placeHolderText(
                        text: StringAssetsConstants.choosePaymentMethod,
                        fontSize: 29.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                  ),
                ),
                SizedBox(
                  width: 30.w,
                )
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  PaymentMethodComponent(
                   
                    index: 0,
                    text: StringAssetsConstants.baridymob,
                    svgPath: IconsConstatns.baridymob,
                    controller: controller,
                  ),
                  const SizedBox(height: 16),
                  PaymentMethodComponent(
                    index: 1,
                    text: StringAssetsConstants.goldenCard,
                    svgPath: IconsConstatns.goldenCard,
                    controller: controller,
                  ),
                  const SizedBox(height: 16),
                  PaymentMethodComponent(
                    index: 2,
                    text: StringAssetsConstants.postAlgeria,
                    svgPath: IconsConstatns.postAlgeria,
                    controller: controller,
                  ),
                  const SizedBox(height: 16),
                  wantToPayInvoice ? 
                  PaymentMethodComponent(
                    index: 3,
                    text: StringAssetsConstants.wallet,
                    svgPath: IconsConstatns.postAlgeria,
                    controller: controller,
                  ): SizedBox(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
