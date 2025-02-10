import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/renter_my_orders_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class RenterMyOrderView extends StatelessWidget {
  RenterMyOrderView({Key? key}) : super(key: key);

  final RenterOrderToggleController controller =
      Get.put(RenterOrderToggleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(
          text: StringAssetsConstants.myOrders,
          fontSize: 30.sp,
          fontFamily: FontsFamilyAssetsConstants.extraBold,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16.h),

          // Toggle Button (Accepted Orders & Orders in Wait)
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
                  // Accepted Orders Toggle
                  GestureDetector(
                    onTap: () => controller.isAcceptedSelected.value = true,
                    child: Container(
                      width: 185.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: controller.isAcceptedSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                          "Accepted Orders",
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            fontSize: 18.sp,
                            color: controller.isAcceptedSelected.value
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Orders in Wait Toggle
                  GestureDetector(
                    onTap: () => controller.isAcceptedSelected.value = false,
                    child: Container(
                      width: 185.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: !controller.isAcceptedSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                          "Orders in Wait",
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            fontSize: 18.sp,
                            color: !controller.isAcceptedSelected.value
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

          // List based on selection
          Obx(
            () => Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: controller.isAcceptedSelected.value
                      ? [
                          Center(child: RenterMyOrdersComponent(state: 1)),
                          SizedBox(height: 16.h),
                          Center(child: RenterMyOrdersComponent(state: 2)),
                          SizedBox(height: 16.h),
                          Center(child: RenterMyOrdersComponent(state: 3)),
                          SizedBox(height: 16.h),
                          Center(child: RenterMyOrdersComponent(state: 5)),
                          SizedBox(height: 16.h),
                          Center(child: RenterMyOrdersComponent(state: 4)),
                          SizedBox(height: 30.h),
                        ]
                      : [
                          // Different set of components for "Orders in Wait"
                          Center(
                              child: AnimationAllDirection(
                                  delay: 300,
                                  child: RenterMyOrdersComponent(state: 6))),
                          SizedBox(height: 16.h),
                          Center(
                              child: AnimationAllDirection(
                                  delay: 350,
                                  child: RenterMyOrdersComponent(state: 6))),
                          SizedBox(height: 16.h),
                          Center(
                              child: AnimationAllDirection(
                                  delay: 400,
                                  child: RenterMyOrdersComponent(state: 6))),
                          SizedBox(height: 16.h),
                          Center(
                              child: AnimationAllDirection(
                                  delay: 450,
                                  child: RenterMyOrdersComponent(state: 6))),
                        ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Toggle Controller
class RenterOrderToggleController extends GetxController {
  var isAcceptedSelected = true.obs; // Default selection is "Accepted Orders"
}
