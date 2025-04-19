import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/shipment_to_deliver_from_sheet_component.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/trip_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/trip_pending_order_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/shimmer_component.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/driver_shipment_detail_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:raynaa_app/app/providers/A%20renter/renter_shipment_provider.dart';

class ShipmentToDeliverSheet extends StatelessWidget {
  final int tripId;
  final RenterShipmentController tripShipmentsController =
      Get.put(RenterShipmentController());

  ShipmentToDeliverSheet({super.key, required this.tripId});

  @override
  Widget build(BuildContext context) {
    tripShipmentsController.currentPageTripShipments = 1;
    tripShipmentsController.tripId.value = tripId;
    tripShipmentsController
        .fetchedTripShipmentsList(PaginationModel<ShipmentModel>(data: []));
    tripShipmentsController.fetchTripShipments(tripId);

    return SafeArea(
      child: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          tripShipmentsController.fetchedTripShipmentsList(
              PaginationModel<ShipmentModel>(data: []));
          tripShipmentsController.currentPageTripShipments = 1;
          tripShipmentsController.fetchTripShipments(tripId);
        },
        child: Column(
          children: [
            SizedBox(height: 10.h),
            // Top Sheet Handle
            Container(
              width: 40.w,
              height: 5.h,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            SizedBox(height: 16.h),

            // Fixed Title Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: (){Get.back();},
                    child: Container(
                      height: 50.h,
                      width: 50.w,
                      child: Icon(color: Colors.white, Icons.arrow_back_ios),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: placeHolderText(
                        color: Colors.white,
                        text: StringAssetsConstants.YouHaveUndeliveredShipments,
                        fontSize: 24.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold,
                      ),
                    ),
                  ),
                  SizedBox(width: 20.w), // To balance the back button
                ],
              ),
            ),
            SizedBox(height: 12.h),

            // Body Content
            Expanded(
              child: SingleChildScrollView(
                controller:
                    tripShipmentsController.TripShipmentsScrollController,
                physics: AlwaysScrollableScrollPhysics(),
                child: Obx(() {
                  if (tripShipmentsController.onLoadingTripShipments.value &&
                      tripShipmentsController.currentPageTripShipments == 1) {
                    return Padding(
                      padding: EdgeInsets.only(top: 150.h),
                      child: Center(child: WaitAnimation()),
                    );
                  }

                  final shipments = tripShipmentsController
                          .fetchedTripShipmentsList()
                          ?.data ??
                      [];

                  if (shipments.isEmpty &&
                      !tripShipmentsController.onLoadingTripShipments.value) {
                    return Padding(
                      padding: EdgeInsets.only(top: 120.h),
                      child: Center(
                        child: RobotLottieCompoenet(
                          text: StringAssetsConstants.notAvailable,
                          fontsize: 21.sp,
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: [
                      ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: 0.w),
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: shipments.length,
                        itemBuilder: (context, index) {
                          final shipment = shipments[index];
                          return Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: ShipmentToDeliverFromSheetComponent(
                                  shipmentData: shipment,
                                  onPressedUpdate: () async {
                                    tripShipmentsController.shipmentToUpdateId
                                          .value = shipment.shipmentId;
                                    // First, update the shipment with the new status
                                    final result = await tripShipmentsController
                                        .updateShipmentFromSheet(
                                            shipment.shipmentId,
                                            shipment.status == "pending"
                                                ? "shipped"
                                                : "delivered");

                                    // Check if the update was successful
                                    if (result ==
                                        ShipmentUpdateResult.success) {
                                      // Update the shipmentToUpdateId value
                                      

                                      // Fetch the trip shipments after a successful update
                                      await tripShipmentsController
                                          .fetchTripShipments(tripId);
                                    }
                                  },
                                ),
                              ),
                              if (index != shipments.length - 1)
                                FadedDivider(
                                  thickness: 1.h,
                                  width: 380.w,
                                  color: Colors.white,
                                ), // Add divider except after last item
                            ],
                          );
                        },
                      ),
                      if (tripShipmentsController
                              .onLoadingTripShipments.value &&
                          tripShipmentsController.currentPageTripShipments > 1)
                        Padding(
                          padding: EdgeInsets.only(top: 16.h),
                          child: Center(child: WaitAnimation()),
                        ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showShipmentToDeliverSheet(BuildContext context, int tripId) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
    ),
    builder: (_) {
      return Container(
        constraints: BoxConstraints(
          maxHeight: 0.52.sh, // Optional: keeps it within screen height
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF1F2233),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25.r),
            topRight: Radius.circular(25.r),
          ),
        ),
        child: ShipmentToDeliverSheet(tripId: tripId),
      );
    },
  );
}
