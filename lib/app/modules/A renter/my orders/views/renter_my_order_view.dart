import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/renter_my_orders_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class RenterMyOrderView extends StatelessWidget {
  RenterMyOrderView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(text: StringAssetsConstants.myOrders, fontSize: 30.sp, fontFamily: FontsFamilyAssetsConstants.extraBold),
      ),
      body: Padding(
        padding: EdgeInsets.all(0.0.r),
        child: Expanded(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,  // Center vertically
              crossAxisAlignment: CrossAxisAlignment.center,  // Center horizontally
              children: [
                // Wrap each RenterMyOrdersComponent with a Center widget
                Center(child: RenterMyOrdersComponent(state: 1,)),
                SizedBox(height: 16.h),  // Add some vertical spacing between components
                Center(child: RenterMyOrdersComponent(state: 2,)),
                SizedBox(height: 16.h),
                Center(child: RenterMyOrdersComponent(state: 3,)),
                SizedBox(height: 16.h),
                Center(child: RenterMyOrdersComponent(state: 5,)),
                SizedBox(height: 16.h),
                Center(child: RenterMyOrdersComponent(state: 4,)),
                SizedBox(height: 30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}