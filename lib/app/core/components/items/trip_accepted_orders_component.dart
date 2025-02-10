import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/services/google_sign_in_service.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class TripAcceptedOrdersComponent extends StatelessWidget {
  final TripAcceptedOrdersController controller =
      Get.put(TripAcceptedOrdersController());

  


  @override
  Widget build(BuildContext context) {
    return Container(
      width: 440.w,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: Obx(
          () => Column(
            children: [
              Container(
                height: controller.items.length * 110.h,
                width: 380.w,
                child: Stack(
                  children: [
                    // Vertical Line
                    Positioned(
                      left: 10.w,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: 5.w,
                        color: MainColors.primaryColor,
                      ),
                    ),
                    // Top Circle
                    Positioned(
                      left: 0.w,
                      top: 0,
                      child: CircleAvatar(
                          radius: 10, backgroundColor: MainColors.primaryColor),
                    ),
                    // Bottom Circle
                    Positioned(
                      left: 0.w,
                      bottom: 0,
                      child: CircleAvatar(
                          radius: 10, backgroundColor: MainColors.primaryColor),
                    ),
                    // List of Containers
                    Column(
                      children: List.generate(controller.items.length, (index) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                                width: 40.w), // Space for the vertical line
                            Expanded(
                              child: ItemContainer(
                                item: controller.items[index],
                              ),
                            ),
                            // Icon Buttons
                            Container(
                              margin: EdgeInsets.only(left: 10.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 20.r,
                                    backgroundColor: Colors.grey,
                                    child: IconButton(
                                      icon: Icon(Icons.arrow_upward,
                                          color: Colors.black, size: 20.r),
                                      onPressed: index > 0
                                          ? () =>
                                              controller.swap(index, index - 1)
                                          : null,
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                  CircleAvatar(
                                    radius: 20.r,
                                    backgroundColor: Colors.grey,
                                    child: IconButton(
                                      icon: Icon(Icons.arrow_downward,
                                          color: Colors.black, size: 20.r),
                                      onPressed: index <
                                              controller.items.length - 1
                                          ? () =>
                                              controller.swap(index, index + 1)
                                          : null,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom Widget for Item Container
class ItemContainer extends StatelessWidget {
  final OrderItem item;

  const ItemContainer({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.h,
      margin: EdgeInsets.symmetric(vertical: 5.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: item.color, // Use the color from the item
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 3,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Start Location
          Container(
            padding: EdgeInsets.symmetric(horizontal: 22.0.w),
            child: Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle, color: Colors.white),
                ),
                SizedBox(width: 8.w),
                Text(item.startLocation,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 17.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold)),
              ],
            ),
          ),
          // Line
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.5.w),
            child: Container(
              width: 2.w,
              height: 15.h,
              color: Colors.white,
            ),
          ),
          // End Location
          Container(
            padding: EdgeInsets.symmetric(horizontal: 22.0.w),
            child: Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle, color: Colors.white),
                ),
                SizedBox(width: 8.w),
                Text(item.endLocation,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 17.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TripAcceptedOrdersController extends GetxController {
  var items = <OrderItem>[].obs;

  TripAcceptedOrdersController() {
    // Manually adding OrderItem instances
    items.addAll([
      OrderItem(id: 1, color: MainColors.green,startLocation: 'نيويورك سيتي, الرباح',endLocation: 'البياضة, الوادي ,الجزائر'),
      OrderItem(id: 2, color: MainColors.blue,startLocation: 'نيويورك سيتي, الرباح',endLocation: 'البياضة, الوادي ,الجزائر'),
      OrderItem(id: 3, color: MainColors.grey,startLocation: 'نيويورك سيتي, الرباح',endLocation: 'البياضة, الوادي ,الجزائر'),
      OrderItem(id: 4, color: MainColors.primaryColor,startLocation: 'نيويورك سيتي, الرباح',endLocation: 'البياضة, الوادي ,الجزائر'),
      OrderItem(id: 5, color: MainColors.red,startLocation: 'نيويورك سيتي, الرباح',endLocation: 'البياضة, الوادي ,الجزائر'),
    ]);
  }

  void swap(int firstIndex, int secondIndex) {
    if (secondIndex >= 0 && secondIndex < items.length) {
      final temp = items[firstIndex];
      items[firstIndex] = items[secondIndex];
      items[secondIndex] = temp;
    }
  }
}

class OrderItem {
  final int id;
  final Color color;
  final String startLocation;
  final String endLocation;

  OrderItem({
    required this.id,
    required this.color,
    required this.startLocation,
    required this.endLocation,
  }) : assert(startLocation != null && endLocation != null);
}

