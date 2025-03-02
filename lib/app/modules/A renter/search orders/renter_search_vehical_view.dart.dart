import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/items/driver_order_component.dart';
import 'package:raynaa_app/app/core/components/items/orders_component.dart';
import 'package:raynaa_app/app/core/components/items/renter_search_vehical_component.dart';
import 'package:raynaa_app/app/core/components/items/transportation_type_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/raynaa_wait_animation.dart';
import 'package:raynaa_app/app/core/components/others/shimmer_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/home_page/controllers/renter_home_page_controller.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/order_filter_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class RenterSearchVehicalView extends GetView<RenterHomePageController> {
  final TripController tripController = Get.put(TripController());
  final RenterShipmentController renterShipmentController =
      Get.put(RenterShipmentController());
  RenterSearchVehicalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(
            text: StringAssetsConstants.searchForVehical,
            fontSize: 30.sp,
            fontFamily: FontsFamilyAssetsConstants.extraBold),
      ),
      body: Padding(
        padding: EdgeInsets.all(0.0.r),
        child: Align(
          // Center the content horizontally
          alignment: Alignment.center,
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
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
                                child:
                                    SvgPicture.asset(IconsConstatns.filter),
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
                child: Obx(() {
                  bool isLoading = tripController.onLoadingtrip.value ?? false;
                  var triplist =
                      tripController.fetchedtripList.value?.data ?? [];
                        
                  return ListView.builder(
                    controller: tripController.tripScrollController,
                    itemCount: isLoading
                        ? 5
                        : triplist.length +
                            1, // Show 5 shimmer placeholders if loading
                    itemBuilder: (context, index) {
                      if (isLoading) {
                        // Show shimmer effect
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 16.0),
                          child: ShimmerComponent(
                            child: Container(
                              height: 370.h, // Adjust height to match order card
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(32).r,
                              ),
                            ),
                          ),
                        );
                      }
                        
                      if (index < triplist.length) {
                        var trip = triplist[index];
                        return Center(
                          child: GestureDetector(
                            onTap: () {},
                            child: AnimationAllDirection(
                              delay: 50 * index + 300,
                              child: RenterSearchVehicalComponent(
                                Trip: trip,
                                onPressedButton: () {
                                  // renterShipmentController
                                  //     .LinkShipmentWithTrip(
                                  //       TripId : trip.tripId
                        
                                  //     );
                                },
                              ),
                            ),
                          ),
                        );
                      } else {
                        // Show loading indicator at the bottom
                        return tripController.onLoadingtrip.value == true
                            ? Center(child: CircularProgressIndicator())
                            : SizedBox.shrink();
                      }
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
