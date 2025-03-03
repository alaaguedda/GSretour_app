import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/providers/A%20driver/trip_provider.dart';
import 'package:raynaa_app/main_page.dart';

class TripController extends GetxController {
  var selectedTime = Rxn<DateTime>();
  GoogleMapViewController googleMapViewController = Get.put(GoogleMapViewController());

  // Local variables to store values
  var selectedDate = Rxn<DateTime>();
  var tripId = RxnInt();
  var startingWilayaId = RxnInt();
  var arrivalWilayaId = RxnInt();
  var startingPointLongitude = RxnDouble();
  var startingPointLatitude = RxnDouble();
  var arrivalPointLongitude = RxnDouble();
  var arrivalPointLatitude = RxnDouble();
  var distance = RxnDouble();
  var startsAt = RxnString();



 void updateStartsAt() {
  if (selectedDate.value != null && selectedTime.value != null) {
    DateTime fullDateTime = DateTime(
      selectedDate.value!.year,
      selectedDate.value!.month,
      selectedDate.value!.day,
      selectedTime.value!.hour,
      selectedTime.value!.minute,
      0, // Ensure seconds are always zero
    );

    startsAt.value = DateFormat('yyyy-MM-dd HH:mm:ss').format(fullDateTime);
  } else {
    startsAt.value = null; // Ensure it's null if any value is missing
  }
}


  @override
  void onInit() {
    super.onInit();
    
    tripScroll();
    updateStartsAt();

    // Listen to changes in GoogleMapViewController and update local variables
    ever(googleMapViewController.startSelectedLocation, (location) {
      if (location != null) {
        startingPointLatitude.value = location.latitude;
        startingPointLongitude.value = location.longitude;
      }
    });

    ever(googleMapViewController.endSelectedLocation, (location) {
      if (location != null) {
        arrivalPointLatitude.value = location.latitude;
        arrivalPointLongitude.value = location.longitude;
      }
    });

    ever(googleMapViewController.startWilayaCode, (code) {
      startingWilayaId.value = code;
    });

    ever(googleMapViewController.endWilayaCode, (code) {
      arrivalWilayaId.value = code;
    });

    ever(googleMapViewController.distance, (dist) {
      distance.value = dist;
    });
  }

  var currentPagetrip = 1;
  RxBool onLoadingtrip = false.obs;
  ScrollController tripScrollController = ScrollController();

  void tripScroll() {
    tripScrollController.addListener(() {
      double maxScroll = tripScrollController.position.maxScrollExtent;
      if (tripScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingtrip()) {
          if (currentPagetrip < (fetchedtripList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPagetrip');
            print('this is meta lastPage: ${fetchedtripList()?.meta?.lastPage}');
            currentPagetrip++;
            fetchtrips();
          }
        }
      }
    });
  }

  Rx<PaginationModel<TripModel>?> fetchedtripList = PaginationModel<TripModel>().obs;

  Future<void> fetchtrips() async {
    print('api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TripProvider()
        .fetchTripList(
      page: currentPagetrip,
      onLoading: () => onLoadingtrip(true),
      onFinal: () => onLoadingtrip(false),
    )
        .then((trip) {
      if (trip != null) {
        if (currentPagetrip == 1) {
          fetchedtripList(trip);
          print('api Trips are fetched');
        } else {
          fetchedtripList()?.data?.addAll(trip.data ?? []);
          fetchedtripList.refresh();
        }
        
      } else {
        print('api no trips found');
      }
    });
  }

 RxBool onLoadingSubmitTrip = false.obs;

Future<void> submitTrip() async {
  onLoadingSubmitTrip(true);

  print('Starting Wilaya ID: ${startingWilayaId.value}');
  print('Arrival Wilaya ID: ${arrivalWilayaId.value}');
  print('Starting Point Longitude: ${startingPointLongitude.value}');
  print('Starting Point Latitude: ${startingPointLatitude.value}');
  print('Arrival Point Longitude: ${arrivalPointLongitude.value}');
  print('Arrival Point Latitude: ${arrivalPointLatitude.value}');
  print('Distance: ${distance.value}');
  print('Starts At: ${startsAt.value}');

  // await Future.delayed(Duration(seconds: 2)); // Simulate delay

  // onLoadingSubmitTrip(false);
  
  // print('Trip Created Successfully');
  // Get.dialog(
  //   SubmitSuccessDialog(
  //     successText: 'trip created successfully',
  //   ),
  //   barrierDismissible: false,
  // ).then((_) {
  //   Get.offAll(MainPage());
  // });

  // Commented out the provider function
  
  TripProvider()
      .submitTrip(
    startingWilayaId: startingWilayaId.value,
    arrivalWilayaId: arrivalWilayaId.value,
    startingPointLongitude: startingPointLongitude.value,
    startingPointLatitude: startingPointLatitude.value,
    arrivalPointLongitude: arrivalPointLongitude.value,
    arrivalPointLatitude: arrivalPointLatitude.value,
    distance: distance.value,
    startsAt: startsAt.value,
    onLoading: () => onLoadingSubmitTrip(true),
    onFinal: () => onLoadingSubmitTrip(false),
  )
      .then((value) {
    if (value) {
      print('trip Created Successfully');
       currentPagetrip = 1;
      fetchtrips();
      Get.dialog(
        SubmitSuccessDialog(
          successText: StringAssetsConstants.tripCreatedSeccessfully,
        ),
        barrierDismissible: false,
      ).then((_) {
        Get.offAll(MainPage());
      });
    }
  });
  
}

}