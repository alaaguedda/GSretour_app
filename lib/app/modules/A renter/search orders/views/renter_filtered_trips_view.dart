import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/renter_search_vehical_component.dart';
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
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/trip_to_link_with_order_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/order_filter_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_shipment_to_link_with_order_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class RenterFilteredTripsView extends StatelessWidget {
  final TripController tripController = Get.put(TripController());
  final OrderController orderController = Get.put(OrderController());
  final GoogleMapViewController googleMapViewController =
      Get.find<GoogleMapViewController>();

  RenterFilteredTripsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    tripController.currentPageFilteredTrip = 1;
    tripController.fetchedFilteredTripList(PaginationModel<TripModel>(data: []));
    tripController.fetchFilteredTrips();

    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.all(0.0.r),
        child: Column(
          children: [
            SizedBox(height: 40.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.h),
              width: double.infinity,
              color: MainColors.whiteColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.arrow_back_ios),
                  ),
                  Container(
                    width: 250.w,
                    child: Center(
                      child: placeHolderText(
                        text: StringAssetsConstants.trips,
                        fontSize: 32.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold,
                      ),
                    ),
                  ),
                  SizedBox(width: 55.w),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: tripController.filteredTripScrollController,
                child: Column(
                  children: [
                    Obx(() {
                      if (tripController.onLoadingFilteredTrip.value &&
                          tripController.currentPageFilteredTrip == 1) {
                        return Column(
                          children: [
                            SizedBox(height: 300.h),
                            Center(child: WaitAnimation()),
                          ],
                        );
                      }

                      if (tripController.fetchedFilteredTripList()!.data!.isEmpty &&
                          !tripController.onLoadingFilteredTrip.value) {
                        return Column(
                          children: [
                            SizedBox(height: 200.h),
                            SizedBox(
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

                      return Column(
                        children: [
                          ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: tripController.fetchedFilteredTripList()!.data!.length,
                            itemBuilder: (context, index) {
                              final tripData = tripController.fetchedFilteredTripList()!.data![index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: AnimationAllDirection(
                                  delay: index * 20 + 200,
                                  child: RenterSearchVehicalComponent(
                                    onPressedFavorite: () {},
                                    isBookmarked: tripData.isBookmarked ?? false,
                                    Trip: tripData, // If needed, rename this param in the component too
                                    onPressedButton: () {
                                      orderController.shipmentId.value = tripData.tripId;
                                      Get.to(RenterShipmentToLinkWithOrderView(tripId:tripData.tripId ,));
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                          if (tripController.onLoadingFilteredTrip.value &&
                              tripController.currentPageFilteredTrip > 1)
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

