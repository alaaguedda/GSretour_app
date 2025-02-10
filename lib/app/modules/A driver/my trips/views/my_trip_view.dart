import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/trip_detail_view.dart';

class MyTripView extends StatelessWidget {
  MyTripView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: const Text('My Trip Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Center vertically
          crossAxisAlignment: CrossAxisAlignment.center, // Center horizontally
          children: [
            // Wrap each MyTripComponent with a Center widget
            Center(
                child: GestureDetector(
                  onTap: (){Get.to(TripDetailView());},
                    child: MyTripComponent(
              state: 1,
            ))),
            SizedBox(
                height: 16.h), // Add some vertical spacing between components
            Center(
                child: MyTripComponent(
              state: 2,
            )),
            SizedBox(height: 16.h),
            Center(
                child: MyTripComponent(
              state: 3,
            )),
            SizedBox(height: 16.h),
            Center(
                child: MyTripComponent(
              state: 5,
            )),
            SizedBox(height: 16.h),
            Center(
                child: MyTripComponent(
              state: 4,
            )),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}
