import 'package:day_night_time_picker/lib/day_night_timepicker_android.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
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
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/truck_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';

class RenterAddTripView extends StatelessWidget {
  final GoogleMapViewController controller = Get.put(GoogleMapViewController());
  final TruckController truckController = Get.put(TruckController());

  @override
  Widget build(BuildContext context) {
    Get.put(CheckBoxController());
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(
            text: StringAssetsConstants.orderVehical,
            fontSize: 30.sp,
            fontFamily: FontsFamilyAssetsConstants.extraBold),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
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
                        SizedBox(height: 4.h), // Space before vertical lines
                        Column(
                          children: List.generate(
                            4, // Number of unconnected lines
                            (index) => Padding(
                              padding: EdgeInsets.symmetric(vertical: 2.h),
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
                    SizedBox(width: 8.w), // Space between box and TextField
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.bold,
                        ),
                        controller: controller.startLocationController,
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
                          controller.locationType.value =
                              0; // Set type to start location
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
                              padding: EdgeInsets.symmetric(vertical: 2.h),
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
                                color: const Color.fromARGB(255, 255, 255, 255),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                      ],
                    ),
                    SizedBox(width: 8.w), // Space between circle and TextField
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.bold,
                        ),
                        controller: controller.endLocationController,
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
                          controller.locationType.value =
                              1; // Set type to end location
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
                    placeHolderText(
                        color: MainColors.primaryColor,
                        text: '450 كلم',
                        fontSize: 20,
                        fontFamily: FontsFamilyAssetsConstants.bold),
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
                          text: StringAssetsConstants.bill,
                          fontSize: 18,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                    ),
                    placeHolderText(
                        color: MainColors.primaryColor,
                        text: '1350 دج',
                        fontSize: 20,
                        fontFamily: FontsFamilyAssetsConstants.bold),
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
                      DurationPickerWidget(),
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
              Padding(
                padding: const EdgeInsets.all(8.0).r,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(4.0).r,
                      child: placeHolderText(
                          text: StringAssetsConstants.astimatedDuration,
                          fontSize: 18,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                    ),
                    placeHolderText(
                        color: MainColors.primaryColor,
                        text: '2 day ',
                        fontSize: 20,
                        fontFamily: FontsFamilyAssetsConstants.bold),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(18.0).r,
                child: FadedDivider(
                  width: 320.w,
                  color: MainColors.dividerGrey,
                ),
              ),
              CustomDropdown<CategoryModel>(
                unClickable: truckController.onLoadingcategories.value,
                dropdownKey: "category",
                hintText: "Select Category",
                items: truckController.fetchedCategoryList.value?.data ?? [],
                getName: (category) => category.name,
                getId: (category) => category.id,
                onChanged: (selectedCategory) {
                  truckController.categoryId.value = selectedCategory.id;
                  truckController.chosenCategoryName.value.value =
                      selectedCategory.name;
                },
              ),
              SizedBox(
                height: 20.h,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0).r,
                child: CustomTextField(
                    labelText: StringAssetsConstants.writeOtherType),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0).r,
                child: CustomTextField(
                    labelText: StringAssetsConstants.writeShipmenType),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
                child: Row(
                  children: [
                    placeHolderText(
                        text: StringAssetsConstants.bill,
                        fontSize: 20.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold)
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                child: Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(6.0).w,
                        child: CheckBoxOption(
                          index: 1,
                          text: StringAssetsConstants.available,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(6.0).r,
                        child: CheckBoxOption(
                          index: 2,
                          text: StringAssetsConstants.notAvailable,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(6.0).r,
                        child: CheckBoxOption(
                          index: 3,
                          text: StringAssetsConstants.noNeed,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              FadedDivider(
                color: MainColors.dividerGrey,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
                child: Row(
                  children: [
                    placeHolderText(
                        text: StringAssetsConstants.tripSummary,
                        fontSize: 20.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold)
                  ],
                ),
              ),
              FinalOrderComponent(),
              SizedBox(
                height: 90.h,
              ),
              PrimaryButton(
                  text: StringAssetsConstants.createOrder, onPressed: () {}),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
