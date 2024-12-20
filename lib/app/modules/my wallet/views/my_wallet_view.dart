import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/bill_component.dart';
import 'package:raynaa_app/app/core/components/others/my_wallet_component.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class MyWalletView extends StatelessWidget {
  const MyWalletView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ToggleController controller = Get.put(ToggleController());

    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        title: Text(
          'My Wallet & Bills',
          style: TextStyle(fontSize: 18.sp),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Non-scrollable MyWalletComponent at the top
          Center(
            child: MyWalletComponent(
              title1: 'Wallet Balance',
              price1: '\$150.00',
              title2: 'Pending Amount',
              price2: '\$20.00',
              buttonText: 'Add Funds',
            ),
          ),
          SizedBox(height: 16.h),
          // Toggle for Bills and Wallets
          Obx(
            () => Container(
              height: 60.h,
              width: 240.w,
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
                      width: 110.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: controller.isBillsSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                          'Bills',
                          style: TextStyle(
                            fontSize: 16.sp,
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
                      width: 110.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: !controller.isBillsSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                          'Wallets',
                          style: TextStyle(
                            fontSize: 16.sp,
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
          Expanded(
            child: Obx(
              () => SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    children: controller.isBillsSelected.value
                        ? [
                            // Show 2 BillComponents if "Bills" is selected
                            AnimationAllDirection(
                              child: BillComponent(
                                date: '20 Dec 2024',
                                title: 'Electricity Bill',
                                description1: 'Usage Charges',
                                price1: '\$50.00',
                                description2: 'Taxes & Fees',
                                price2: '\$5.00',
                                buttonText: 'Pay Now',
                                
                              ),
                            ),
                            SizedBox(height: 16.h),
                            AnimationAllDirection(
                              child: BillComponent(
                                date: '15 Dec 2024',
                                title: 'Water Bill',
                                description1: 'Water Usage',
                                price1: '\$30.00',
                                description2: 'Service Charges',
                                price2: '\$3.00',
                                buttonText: 'Pay Now',
                                
                              ),
                            ),
                          ]
                        : [
                            // Show 2 MyWalletComponents if "Wallets" is selected
                            MyWalletComponent(
                              title1: 'Main Wallet',
                              price1: '\$200.00',
                              title2: 'Savings Wallet',
                              price2: '\$50.00',
                              buttonText: 'Add Funds',
                            ),
                            SizedBox(height: 16.h),
                            MyWalletComponent(
                              title1: 'Gift Wallet',
                              price1: '\$100.00',
                              title2: 'Rewards Wallet',
                              price2: '\$30.00',
                              buttonText: 'Redeem Points',
                            ),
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
