import 'package:day_night_time_picker/lib/day_night_timepicker_android.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/items/date_picker_widget.dart';
import 'package:raynaa_app/app/core/components/items/day_night_time_picker.dart';
import 'package:raynaa_app/app/core/components/items/duration_picker.dart';
import 'package:raynaa_app/app/core/components/items/final_order_component.dart';
import 'package:raynaa_app/app/core/components/others/check_box_option.dart';
import 'package:raynaa_app/app/core/components/others/custom_dropdown.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/others/text_field_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/truck_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';

class RenterAddShipmentView extends StatelessWidget {
  final GoogleMapViewController googleMapViewController =
      Get.put(GoogleMapViewController());
  final TruckController truckController = Get.find<TruckController>();
  final RenterShipmentController renterShipmentController =
      Get.find<RenterShipmentController>();

  @override
  Widget build(BuildContext context) {
    Get.put(CheckBoxController());
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Column(
        children: [
          SizedBox(
            height: 40.h,
          ),
          // Fixed Row acting as an AppBar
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
                placeHolderText(
                    text: StringAssetsConstants.addingShipment,
                    fontSize: 32.sp,
                    fontFamily: FontsFamilyAssetsConstants.extraBold),
                SizedBox(
                  width: 55.w,
                )
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8).r,
                child: Column(
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    // Start Location TextField
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 22).r,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              SizedBox(
                                height: 20.h,
                              ),
                              Container(
                                height: 20.h,
                                width: 20.w,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 3.w,
                                    color: MainColors.blackColor,
                                  ),
                                ),
                              ),
                              SizedBox(
                                  height: 4.h), // Space before vertical lines
                              Column(
                                children: List.generate(
                                  4, // Number of unconnected lines
                                  (index) => Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 2.h),
                                    child: Container(
                                      height: 6.h, // Line height
                                      width: 2.w, // Line thickness
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                              width: 8.w), // Space between box and TextField
                          Expanded(
                            child: TextField(
                              style: TextStyle(
                                fontFamily: FontsFamilyAssetsConstants.bold,
                              ),
                              controller: googleMapViewController
                                  .startLocationController,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: StringAssetsConstants.startLocation,
                                labelStyle: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18.r),
                                ),
                              ),
                              onTap: () {
                                googleMapViewController.locationType.value = 0;
                                googleMapViewController.initialPosition =
                                    googleMapViewController
                                        .startSelectedLocation
                                        .value; // Set type to start location
                                Get.to(() => GoogleMapView());
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Space between start and end location rows
                    SizedBox(height: 0.h),

                    // End Location Row
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 22).r,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            children: [
                              Column(
                                children: List.generate(
                                  4, // Number of unconnected lines
                                  (index) => Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 2.h),
                                    child: Container(
                                      height: 6.h, // Line height
                                      width: 2.w, // Line thickness
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 4.h), // Space before circle
                              Container(
                                height: 20.h,
                                width: 20.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.orange,
                                ),
                                child: Center(
                                  child: Container(
                                    height: 14.h,
                                    width: 14.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: const Color.fromARGB(
                                          255, 255, 255, 255),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                            ],
                          ),
                          SizedBox(
                              width: 8.w), // Space between circle and TextField
                          Expanded(
                            child: TextField(
                              style: TextStyle(
                                fontFamily: FontsFamilyAssetsConstants.bold,
                              ),
                              controller:
                                  googleMapViewController.endLocationController,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: StringAssetsConstants.endLocation,
                                labelStyle: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18.r),
                                ),
                              ),
                              onTap: () {
                                googleMapViewController.locationType.value = 1;
                                googleMapViewController.initialPosition =
                                    googleMapViewController.endSelectedLocation
                                        .value; // Set type to end location
                                Get.to(() => GoogleMapView());
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(0.0).r,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(4.0).r,
                            child: placeHolderText(
                                text: StringAssetsConstants.astimatedDistance,
                                fontSize: 18,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                          ),
                          Obx(() {
                            return placeHolderText(
                                color: MainColors.primaryColor,
                                text: renterShipmentController.distance.value
                                        ?.toString() ??
                                    '0.0',
                                fontSize: 20.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold);
                          }),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(0.0).r,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(4.0).r,
                            child: placeHolderText(
                                text: StringAssetsConstants.price,
                                fontSize: 18,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                          ),
                          Obx(() {
                            return placeHolderText(
                              color: MainColors.primaryColor,
                              text:
                                  "${renterShipmentController.price.value != null ? (renterShipmentController.price.value!).toStringAsFixed(2) + StringAssetsConstants.DA : '0.00'} ",
                              fontSize: 20.sp,
                              fontFamily: FontsFamilyAssetsConstants.extraBold,
                            );
                          }),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    FadedDivider(
                      color: MainColors.dividerGrey,
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            placeHolderText(
                                text: StringAssetsConstants.tripDate,
                                fontSize: 20.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                            SizedBox(
                              height: 10.h,
                            ),
                            DatePickerWidget(
                              onDatePicked: (shippingDate) {
                                renterShipmentController.selectedDate.value =
                                    shippingDate;
                                renterShipmentController.updateShippingDate();
                              },
                              initialDateText: StringAssetsConstants.selectDate,
                            ),
                            SizedBox(
                              height: 0.h,
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            placeHolderText(
                                text: StringAssetsConstants.waitTime,
                                fontSize: 20.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                            SizedBox(
                              height: 10.h,
                            ),
                            DurationPickerWidget(onHoursPicked: (hours) {
                              renterShipmentController.waitingHours.value =
                                  hours;
                            }),
                            SizedBox(
                              height: 0.h,
                            )
                          ],
                        )
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    // Padding(
                    //   padding: const EdgeInsets.all(8.0).r,
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.center,
                    //     children: [
                    //       Padding(
                    //         padding: const EdgeInsets.all(4.0).r,
                    //         child: placeHolderText(
                    //             text: StringAssetsConstants.astimatedDuration,
                    //             fontSize: 18,
                    //             fontFamily: FontsFamilyAssetsConstants.bold),
                    //       ),
                    //       placeHolderText(
                    //           color: MainColors.primaryColor,
                    //           text: '2 day ',
                    //           fontSize: 20,
                    //           fontFamily: FontsFamilyAssetsConstants.bold),
                    //     ],
                    //   ),
                    // ),

                    Padding(
                      padding: const EdgeInsets.all(18.0).r,
                      child: FadedDivider(
                        width: 320.w,
                        color: MainColors.dividerGrey,
                      ),
                    ),
                    Obx(() {
                      return renterShipmentController
                              .onLoadingShipmentType.value
                          ? TextFieldShimmer()
                          : CustomDropdown<ShipmentTypeModel>(
                              unClickable: renterShipmentController
                                  .onLoadingShipmentType.value,
                              dropdownKey: "shipmentType",
                              hintText: StringAssetsConstants.shipmentType,
                              items: renterShipmentController
                                      .fetchedShipmentTypeList.value?.data ??
                                  [],
                              getName: (shipmentType) => shipmentType.name,
                              getId: (shipmentType) => shipmentType.id,
                              onChanged: (selectedshipmentType) {
                                renterShipmentController.shipmentTypeId.value =
                                    selectedshipmentType.id;

                                print(
                                    'this is the selected truck type id ${renterShipmentController.shipmentTypeId.value}');
                              },
                            );
                    }),
                    SizedBox(
                      height: 20.h,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0).r,
                      child: CustomTextField(
                        maxLength: 6,
                        keyboardType: TextInputType.number,
                        onChanged: (weight) {
                          renterShipmentController.weight.value =
                              int.tryParse(weight);
                        },
                        labelText: '${StringAssetsConstants.shipmentWeight}  ${StringAssetsConstants.kg}',
                      ),
                    ),

                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
                    //   child: Row(
                    //     children: [
                    //       placeHolderText(
                    //           text: StringAssetsConstants.bill,
                    //           fontSize: 20.sp,
                    //           fontFamily: FontsFamilyAssetsConstants.bold)
                    //     ],
                    //   ),
                    // ),
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    //   child: Container(
                    //     child: Column(
                    //       children: [
                    //         Padding(
                    //           padding: const EdgeInsets.all(6.0).w,
                    //           child: CheckBoxOption(
                    //             index: 1,
                    //             text: StringAssetsConstants.available,
                    //           ),
                    //         ),
                    //         Padding(
                    //           padding: const EdgeInsets.all(6.0).r,
                    //           child: CheckBoxOption(
                    //             index: 2,
                    //             text: StringAssetsConstants.notAvailable,
                    //           ),
                    //         ),
                    //         Padding(
                    //           padding: const EdgeInsets.all(6.0).r,
                    //           child: CheckBoxOption(
                    //             index: 3,
                    //             text: StringAssetsConstants.noNeed,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    // FadedDivider(
                    //   color: MainColors.dividerGrey,
                    // ),
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
                    //   child: Row(
                    //     children: [
                    //       placeHolderText(
                    //           text: StringAssetsConstants.tripSummary,
                    //           fontSize: 20.sp,
                    //           fontFamily: FontsFamilyAssetsConstants.bold)
                    //     ],
                    //   ),
                    // ),
                    // FinalOrderComponent(),
                    SizedBox(
                      height: 70.h,
                    ),
                    Obx(() {
                      return PrimaryButton(
                          text: renterShipmentController
                                  .onLoadingSubmitshipment.value
                              ? '...'
                              : StringAssetsConstants.next,
                          onPressed: () {
                            // Get.to(TripSammuryView());
                            if (renterShipmentController
                                    .startingWilayaId.value ==
                                null) {
                              SnackBarCustom(
                                title: StringAssetsConstants.inputError,
                                message: StringAssetsConstants
                                    .pleasePickStartLocation,
                              ).show();
                            } else if (renterShipmentController
                                    .arrivalWilayaId.value ==
                                null) {
                              SnackBarCustom(
                                title: StringAssetsConstants.inputError,
                                message: StringAssetsConstants
                                    .pleasePickArrivaltLocation,
                              ).show();
                            } else if (renterShipmentController
                                    .shippingDate.value ==
                                null) {
                              SnackBarCustom(
                                title: StringAssetsConstants.inputError,
                                message:
                                    StringAssetsConstants.shippingDateIsNotSet,
                              ).show();
                            } else if (renterShipmentController
                                    .waitingHours.value ==
                                null) {
                              SnackBarCustom(
                                title: StringAssetsConstants.inputError,
                                message:
                                    StringAssetsConstants.waithingTimeIsNotSet,
                              ).show();
                            } else if (renterShipmentController
                                    .shipmentTypeId.value ==
                                null) {
                              SnackBarCustom(
                                title: StringAssetsConstants.inputError,
                                message: StringAssetsConstants
                                    .pleaseSelectShipmentType,
                              ).show();
                            } else if (renterShipmentController.weight.value ==
                                null) {
                              SnackBarCustom(
                                title: StringAssetsConstants.inputError,
                                message: StringAssetsConstants
                                    .shipmentWeightIsNotSet,
                              ).show();
                            } else {
                              // Check if the shipping date is after the current date
                              DateTime startDateTime =
                                  DateFormat('yyyy-MM-dd').parse(
                                renterShipmentController.shippingDate.value!,
                              );
                              if (startDateTime.isBefore(DateTime.now())) {
                                SnackBarCustom(
                                  title: StringAssetsConstants.inputError,
                                  message: StringAssetsConstants
                                      .shippingDateMustBeAfterTheCurrentDate,
                                ).show();
                              } else {
                                // If all validations pass, submit the shipment
                                renterShipmentController.submitshipment();
                              }
                            }
                          });
                    }),
                    SizedBox(
                      height: 20.h,
                    ),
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
