import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/shipment_pending_incoming_order_component.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/driver_search_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/search_orders_component.dart';
import 'package:raynaa_app/app/core/components/items/transportation_type_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/raynaa_wait_animation.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/trip_to_link_with_order_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/order_filter_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class SearchView extends GetView<HomeController> {
  final RenterShipmentController renterShipmentController =
      Get.put(RenterShipmentController());
  final OrderController orderController = Get.put(OrderController());
  final GoogleMapViewController googleMapViewController =
      Get.put(GoogleMapViewController());
  SearchView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    renterShipmentController.currentPageShipment = 1;
    renterShipmentController
        .fetchedShipmentList(PaginationModel<ShipmentModel>(data: []));
    renterShipmentController.fetchShipments();
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.all(0.0.r),
        child: Column(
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
                    width: 250.w,
                    child: Center(
                      child: placeHolderText(
                          text: StringAssetsConstants.shipments,
                          fontSize: 32.sp,
                          fontFamily: FontsFamilyAssetsConstants.extraBold),
                    ),
                  ),
                  SizedBox(
                    width: 55.w,
                  )
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                googleMapViewController.resetLocationData();
                Get.to(OrderFilterView());
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0).r,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      width: 160.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                            color: MainColors.primaryColor, width: 2.w),
                      ),
                      child: Center(
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.asset(IconsConstatns.filter),
                            ),
                            placeHolderText(
                                color: MainColors.primaryColor,
                                text: 'فلتر الطلبات',
                                fontSize: 20.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Padding(
            //   padding:  EdgeInsets.only(bottom: 22.r,right: 18.r,left: 18.r),
            //   child: Row(
            //     children: [
            //       placeHolderText(
            //           text: 'جميع العروض',
            //           fontSize: 20.sp,
            //           fontFamily: FontsFamilyAssetsConstants.bold)
            //     ],
            //   ),
            // ),
            Expanded(
              child: SingleChildScrollView(
                controller: renterShipmentController.ShipmentScrollController,
                child: Column(
                  children: [
                    Obx(() {
                      // Show shimmer list while loading (only on initial load)
                      if (renterShipmentController.onLoadingShipment.value &&
                          renterShipmentController.currentPageShipment == 1) {
                        // return Column(
                        //   children: List.generate(
                        //     6, // 6 shimmer placeholders
                        //     (index) => Padding(
                        //       padding: const EdgeInsets.all(8.0),
                        //       child: ShimmerComponent(
                        //         borderRadius: 32.r,
                        //         height: 250.h,
                        //         width: 390.w,
                        //       ),
                        //     ),
                        //   ),
                        // );
                        return Column(
                          children: [
                            SizedBox(
                              height: 300.h,
                            ),
                            Center(
                              child: WaitAnimation(),
                            ),
                          ],
                        );
                      }

                      // If no trips are available, display a message
                      if (renterShipmentController
                              .fetchedShipmentList()!
                              .data!
                              .isEmpty &&
                          !renterShipmentController.onLoadingShipment.value) {
                        return Column(
                          children: [
                            SizedBox(height: 200.h),
                            Container(
                              height: 600.h,
                              width: 320.w,
                              child: Center(
                                child: RobotLottieCompoenet(
                                  text: StringAssetsConstants.notAvailable,
                                  fontsize: 21.sp,
                                ),
                              ),
                            ),
                          ],
                        );
                      }

                      // Display the list of trips once loaded
                      return Column(
                        children: [
                          ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap:
                                true, // Prevents ListView from taking infinite space
                            physics:
                                NeverScrollableScrollPhysics(), // Disable ListView scrolling
                            itemCount: renterShipmentController
                                .fetchedShipmentList()!
                                .data!
                                .length,
                            itemBuilder: (context, index) {
                              final shipmentData = renterShipmentController
                                  .fetchedShipmentList()!
                                  .data![index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: AnimationAllDirection(
                                  delay: index * 20 + 200,
                                  child: driverSearchShipmentComponent(
                                    onPressedFavorite: () {},
                                    isBookmarked:
                                        shipmentData.bookmarked ?? false,
                                    shipmentData: shipmentData,
                                    onPressedSendOrder: () {
                                      orderController.shipmentId.value =
                                          shipmentData.shipmentId;
                                      Get.to(TripToLinkWithOrderView(shipmentId: shipmentData.shipmentId,));
                                    },
                                  ),
                                ),
                              );
                            },
                          ),

                          // Show loading spinner at the bottom when fetching more data
                          if (renterShipmentController
                                  .onLoadingShipment.value &&
                              renterShipmentController.currentPageShipment > 1)
                            Padding(
                              padding: EdgeInsets.only(top: 16.h),
                              child: Center(child: WaitAnimation()),
                            ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
