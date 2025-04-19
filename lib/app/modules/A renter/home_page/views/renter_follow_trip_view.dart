import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/firebase_real_time.dart';
import 'package:raynaa_app/app/core/services/location_tracker_service.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class RenterFolowTripView extends StatelessWidget {
  final int driverId;
  final LocationTracker locationTracker = Get.put(LocationTracker());

  RenterFolowTripView({Key? key, required this.driverId}) : super(key: key);

  Future<void> _initializeTracking() async {
    await locationTracker.initializeUserRoleAndDriverId();

    if (locationTracker.userRole.value == 'renter') {
      locationTracker.fetchDriverLocation(driverId);
    } else {
      print("User is not renter, not fetching driver location.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(
          text: StringAssetsConstants.followTrip,
          fontSize: 30.sp,
          fontFamily: FontsFamilyAssetsConstants.extraBold,
        ),
      ),
      body: FutureBuilder<void>(
        future: _initializeTracking(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          return Obx(() {
            final position = locationTracker.position.value;
            final isLoading = locationTracker.isFetchingDriverLocation.value;

            if (position == null && isLoading) {
              return Center(child: CircularProgressIndicator());
            }

            if (position == null && !isLoading) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    placeHolderText(
                        text: StringAssetsConstants
                            .driverIsNotAllowingLocationTracking,
                        fontSize: 20.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold),
                    SizedBox(height: 20),
                    NormalButton(
                        text: StringAssetsConstants.retry,
                        onPressed: () {
                          locationTracker.fetchDriverLocation(driverId);
                        }),
                  ],
                ),
              );
            }

            return GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(position!.latitude, position.longitude),
                zoom: 14,
              ),
              markers: {
                Marker(
                  markerId: MarkerId('truck-location'),
                  position: LatLng(position.latitude, position.longitude),
                  icon: BitmapDescriptor.defaultMarker,
                  infoWindow: InfoWindow(title: 'Truck Location'),
                ),
              },
              zoomControlsEnabled: false,
              onMapCreated: (mapController) {
                mapController.animateCamera(
                  CameraUpdate.newLatLng(
                    LatLng(position.latitude, position.longitude),
                  ),
                );
              },
            );
          });
        },
      ),
    );
  }
}
