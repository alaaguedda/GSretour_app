import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/bill_component.dart';
import 'package:raynaa_app/app/core/components/items/transaction_component.dart';
import 'package:raynaa_app/app/core/components/others/my_wallet_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/bill_details_view.dart';

class MyWalletView extends StatelessWidget {
  const MyWalletView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ToggleController controller = Get.put(ToggleController());

    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        backgroundColor: MainColors.whiteColor,
        centerTitle: true,
        title: Text(
          StringAssetsConstants.wallet,
          style: TextStyle(fontSize: 30.sp,fontFamily: FontsFamilyAssetsConstants.extraBold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Non-scrollable MyWalletComponent at the top
          Center(
            child: MyWalletComponent(
              title1: StringAssetsConstants.yourCurrentBalance,
              price1: '\$150.00',
              title2: StringAssetsConstants.adminstrationTax,
              price2: '\$20.00',
              buttonText: StringAssetsConstants.addFunds,
            ),
          ),
          SizedBox(height: 16.h),
          // Toggle for Bills and Wallets
          Obx(
            () => Container(
              height: 60.h,
              width: 390.w,
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Bills option
                  GestureDetector(
                    onTap: () => controller.isBillsSelected.value = true,
                    child: Container(
                      width: 185.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: controller.isBillsSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                          StringAssetsConstants.myTransactions,
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            fontSize: 18.sp,
                            color: controller.isBillsSelected.value
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Wallets option
                  GestureDetector(
                    onTap: () => controller.isBillsSelected.value = false,
                    child: Container(
                      width: 185.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: !controller.isBillsSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                           StringAssetsConstants.myBills,
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            fontSize: 18.sp,
                            color: !controller.isBillsSelected.value
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),
          // Scrollable list showing BillComponents or MyWalletComponents
          Obx(
            () => Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    children: controller.isBillsSelected.value
                        ? [
                            // Show 2 BillComponents if "Bills" is selected
                            AnimationAllDirection(
                              child: GestureDetector(
                                onTap:() {Get.to(BillDetailsView());},
                                child: BillComponent(
                                  date: '20 Dec 2024',
                                  title: 'Electricity Bill',
                                  description1: StringAssetsConstants.AmountDue,
                                  price1: '\$50.00',
                                  description2: StringAssetsConstants.status,
                                  status: 'done',
                                  buttonText: StringAssetsConstants.Pay,
                                  isPayed: false,
                                  
                                ),
                              ),
                            ),
                            SizedBox(height: 16.h),
                            AnimationAllDirection(
                              child: BillComponent(
                               date: '20 Dec 2024',
                                  title: 'Electricity Bill',
                                  description1: StringAssetsConstants.AmountDue,
                                  price1: '\$50.00',
                                  description2: StringAssetsConstants.status,
                                  status: 'done',
                                  buttonText: StringAssetsConstants.Pay,
                                isPayed: true,
                                
                              ),
                            ),
                            SizedBox(height: 50.h,)
                          ]
                        : [
                            // Show 2 MyWalletComponents if "Wallets" is selected
                            TransactionComponent(
                              title: 'معاملات شهر نوفمبر',
                              date: '20 december 2024',
                              from: 'نيو يورك سيتي',
                              to: 'حي الشهداء',
                              tax: 1000,
                              credit: 12000,
                              
                            ),
                            SizedBox(height: 16.h),
                            TransactionComponent(
                              title: 'معاملات شهر فيفري',
                              date: '20 december 2024',
                              from: 'نيو يورك سيتي',
                              to: 'حي الشهداء',
                              tax: 5122,
                              credit: 11564,
                              
                            ),
                            SizedBox(height: 50.h,)
                          ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ToggleController extends GetxController {
  var isBillsSelected = true.obs; // Initial selection is "Bills"
}
