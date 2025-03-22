import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_state_component.dart';
import 'package:raynaa_app/app/core/components/items/trip_state_component.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class DriverShipmentDetailView extends StatelessWidget {
  final int shipmentId;
  final int tripId;
  final RenterShipmentController shipmentController =
      Get.put(RenterShipmentController());

  DriverShipmentDetailView({
    super.key,
    required this.shipmentId,
    required this.tripId,
  });

  @override
  Widget build(BuildContext context) {
    // shipmentController.tripId.value = tripId;
    shipmentController.fetchShipmentDetail(shipmentId);
    return RefreshIndicator(
      onRefresh: () async {},
      child: Scaffold(
        backgroundColor: MainColors.whiteColor,
        body: Obx(() {
          if (shipmentController.onLoadingShipmentDetail.value) {
            return Center(child: WaitAnimation()); // Show loading
          }

          // ✅ Ensure data is available before accessing properties
          if (shipmentController.currentShipmentDetail.value == null) {
            return Center(child: Text("No trip details available"));
          }
          final shipment = shipmentController.currentShipmentDetail.value!;
          final String ShipmentState =
              shipmentController.currentShipmentDetail.value?.status ??
                  "unknown";

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                SizedBox(
                  height: 40.h,
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.h),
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
                              text: StringAssetsConstants.tripDetails,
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
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 20.h,
                        ),

                        SizedBox(
                          height: 6.sp,
                        ),
                        ShipmentState != null
                            ? Padding(
                                padding: const EdgeInsets.all(12.0).r,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 450,
                                      child: ShipmentStateComponent(
                                        state: ShipmentState,
                                        showAnimation:
                                            ShipmentState == "pending",
                                        onPressedNextStage: () {
                                          shipmentController.updateShipment(
                                              shipmentId, "shipped");
                                          shipmentController
                                              .fetchTripShipments(tripId);
                                        },
                                        stateActivatable:
                                            ShipmentState == "pending",
                                        height: ShipmentState == "pending"
                                            ? 66.h
                                            : 50.h,
                                        width: ShipmentState == "pending"
                                            ? 66.w
                                            : 50.w,
                                        text: StringAssetsConstants.onWaiting,
                                        icon: IconsConstatns.clock,
                                        circleColor: ShipmentState == "pending"
                                            ? MainColors.primaryColor
                                            : MainColors.grey,
                                      ),
                                    ),
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 350,
                                      child: ShipmentStateComponent(
                                        state: ShipmentState,
                                        showAnimation:
                                            ShipmentState == "shipped",
                                        onPressedNextStage: () {
                                          
                                          shipmentController.updateShipment(
                                              shipmentId, "delivered");
                                              shipmentController
                                              .fetchTripShipments(tripId);
                                        },
                                        stateActivatable:
                                            ShipmentState == "shipped",
                                        height: ShipmentState == "shipped"
                                            ? 66.h
                                            : 50.h,
                                        width: ShipmentState == "shipped"
                                            ? 66.w
                                            : 50.w,
                                        text: StringAssetsConstants.onDoing,
                                        icon: IconsConstatns.onDoing,
                                        circleColor: ShipmentState == "shipped"
                                            ? MainColors.blue
                                            : MainColors.grey,
                                      ),
                                    ),
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 300,
                                      child: ShipmentStateComponent(
                                        state: ShipmentState,
                                        showAnimation:
                                            ShipmentState == "delivered",
                                        stateActivatable:
                                            ShipmentState == "delivered",
                                        height: ShipmentState == "delivered"
                                            ? 66.h
                                            : 50.h,
                                        width: ShipmentState == "delivered"
                                            ? 66.w
                                            : 50.w,
                                        text: StringAssetsConstants.delivered,
                                        icon: IconsConstatns.tickSquar,
                                        circleColor:
                                            ShipmentState == "delivered"
                                                ? MainColors.green
                                                : MainColors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : SizedBox(), // Return an empty widget if ShipmentState is null

                        SizedBox(
                          height: 10.h,
                        ),
                        ShipmentState == "pending" || ShipmentState == "paused"
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  NormalButton(
                                    height: 50.h,
                                    width: 150.w,
                                    text: StringAssetsConstants.cancelTrip,
                                    onPressed: () {},
                                    color1: Color.fromARGB(197, 244, 67, 54),
                                    color2:
                                        const Color.fromARGB(255, 156, 38, 30),
                                    shadowColor:
                                        const Color.fromARGB(255, 109, 23, 16),
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  NormalButton(
                                    height: 50.h,
                                    width: 150.w,
                                    text: StringAssetsConstants.pause,
                                    onPressed: () {},
                                    color1: Color.fromARGB(197, 244, 67, 54),
                                    color2:
                                        const Color.fromARGB(255, 156, 38, 30),
                                    shadowColor:
                                        const Color.fromARGB(255, 109, 23, 16),
                                  ),
                                ],
                              ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
