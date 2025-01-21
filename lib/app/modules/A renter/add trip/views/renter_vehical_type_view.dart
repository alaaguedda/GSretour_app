import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/items/vehical_type_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20renter/add%20trip/views/renter_add_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/views/add_trip_view.dart';

class RenterVehicalTypeView extends StatelessWidget {
  RenterVehicalTypeView({Key? key}) : super(key: key);

  // Sample data

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
          centerTitle: true,
          backgroundColor: MainColors.whiteColor,
          title: placeHolderText(
              text: StringAssetsConstants.chooseTransportationType,
              fontSize: 30.sp,
              fontFamily: FontsFamilyAssetsConstants.extraBold)),
      body: Padding(
        padding: EdgeInsets.all(0.0.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Expanded ensures the GridView takes up available space
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 items per row

                  childAspectRatio: 1, // Square items
                ),
                itemCount: 16,
                itemBuilder: (context, index) {
                  return VehicleTypeComponent(
                    svgAsset: ImagesConstants.carryingGmc,
                    bottomText: 'حمل الثقيل',
                    index: index, // Pass the index
                  );
                },
              ),
            ),
            SizedBox(height: 16.h), // Space between GridView and button
            PrimaryButton(
              text: StringAssetsConstants.next, // 'Next' in Arabic
              onPressed: () {
                Get.to(RenterAddTripView());
              },
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
