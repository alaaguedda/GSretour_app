import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/items/vehical_type_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20renter/add%20trip/views/renter_add_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/add%20trip/views/renter_transportation_type_view.dart';
import 'package:raynaa_app/app/modules/add%20trip/views/transportation_type_view.dart';

class VehicleTypeView extends StatelessWidget {
  VehicleTypeView({Key? key}) : super(key: key);

  // Sample data
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(text: 'اختر نوع المركبة', fontSize: 30.sp, fontFamily: FontsFamilyAssetsConstants.extraBold)
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0.r),
        child: Column(
          children: [
            // Expanded ensures the GridView takes up available space
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 items per row
                  crossAxisSpacing: 16.0.h,
                  mainAxisSpacing: 16.0.h,
                  childAspectRatio: 1, // Square items
                ),
                itemCount: 4,
                itemBuilder: (context, index) {
                  
                  return VehicleTypeComponent(
                    svgAsset: ImagesConstants.carryingGmc,
                    bottomText: 'truck',
                    index: index, // Pass the index
                  );
                },
              ),
            ),
            SizedBox(height: 16.h), // Space between GridView and button
            PrimaryButton(
              text: 'التالي', // 'Next' in Arabic
              onPressed: () {
                Get.to(RenterAddTripView());
              },
            ),
          ],
        ),
      ),
    );
  }
}
