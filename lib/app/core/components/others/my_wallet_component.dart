import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/navigator_button.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/finencial_activities_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/payment_method_view.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet.controller.dart';

class MyWalletComponent extends StatelessWidget {
  final WalletController walletController = Get.put(WalletController());

  final String title1;
  final String price1;
  final String title2;
  final String price2;
  final String buttonText;

  MyWalletComponent({
    Key? key,
    required this.title1,
    required this.price1,
    required this.title2,
    required this.price2,
    required this.buttonText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190.h,
      width: 400.w,
      padding: EdgeInsets.symmetric(vertical: 32.h,horizontal: 22.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [MainColors.primaryColor, Color.fromARGB(255, 255, 197, 71)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
        borderRadius: BorderRadius.circular(32.r),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.account_balance_wallet, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    title1,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontFamily: FontsFamilyAssetsConstants.bold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Obx(() {
                if (walletController.onLoadingWalletBalance.value) {
                  return Container(
                      height: 44.h,
                      width: 66.w,
                      child: WaitAnimation(
                        color: Colors.white,
                      ));
                } else {
                  return Container(
                    height: 44.h,
                    width: 160.w,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              price1,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            placeHolderText(
                                color: Colors.white,
                                text: StringAssetsConstants.DA,
                                fontSize: 28.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold)
                          ],
                        ),
                      ],
                    ),
                  );
                }
              }),
            ],
          ),
          // SizedBox(height: 16),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Row(
          //       children: [
          //         Icon(Icons.attach_money, color: Colors.white),
          //         SizedBox(width: 8),
          //         Text(
          //           title2,
          //           style: TextStyle(
          //             color: Colors.white,
          //             fontSize: 20.sp,
          //             fontFamily: FontsFamilyAssetsConstants.bold,
          //             fontWeight: FontWeight.bold,
          //           ),
          //         ),
          //       ],
          //     ),
          //     Text(
          //       price2,
          //       style: TextStyle(
          //         color: Colors.white,
          //         fontSize: 20.sp,
          //         fontFamily: FontsFamilyAssetsConstants.bold,
          //         fontWeight: FontWeight.bold,
          //       ),
          //     ),
          //   ],
          // ),
          SizedBox(height: 12.h),
          FadedDivider(
            color: MainColors.shadeColor,
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () {
                  Get.to(FinencialActivitiesView());
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26.r),
                    color: MainColors.whiteColor,
                  ),
                  height: 50.h,
                  width: 130.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.history,size: 22.h,),
                      SizedBox(width: 2.w,),
                      placeHolderText(
                          text: StringAssetsConstants.Activities,
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold)
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  walletController.wantToDeposit.value = true;
                  walletController.wantToPayInvoice.value = false;
                  Get.to(PaymentMethodsView());
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26.r),
                    color: MainColors.whiteColor,
                  ),
                  height: 50.h,
                  width: 210.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add),
                      placeHolderText(
                          text: StringAssetsConstants.rechargeBalance,
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold)
                    ],
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
