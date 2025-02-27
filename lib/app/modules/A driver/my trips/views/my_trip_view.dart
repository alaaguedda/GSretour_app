import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/shimmer_component.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/trip_detail_view.dart';

class MyTripView extends StatelessWidget {
  final TripController tripController = Get.put(TripController());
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
      body: Obx(() {
        bool isLoading = tripController.onLoadingtrip.value ?? false;
        var tripList = tripController.fetchedtripList.value?.data ?? [];

        return ListView.builder(
          controller: tripController.tripScrollController,
          itemCount: isLoading
              ? 5
              : tripList.length + 1, // Show 5 shimmer placeholders if loading
          itemBuilder: (context, index) {
            if (isLoading) {
              // Show shimmer effect
              return Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                child: ShimmerComponent(
                  child: Container(
                    height: 210, // Adjust height to match trip card
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(32).r,
                    ),
                  ),
                ),
              );
            }

            if (index < tripList.length) {
              var trip = tripList[index];
              return Center(
                child: GestureDetector(
                  onTap: () {
                    Get.to(() => TripDetailView(), arguments: trip);
                  },
                  child: AnimationAllDirection(
                    delay: 50 * index + 300,
                    child: MyTripComponent(tripData: trip, state: index),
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
    );
  }
}
