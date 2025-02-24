import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/providers/A%20driver/trip_provider.dart';
import 'package:raynaa_app/main_page.dart';

class TripController extends GetxController {
  GoogleMapViewController googleMapViewController =
      Get.put(GoogleMapViewController());
  var selectedDuration = Rxn<Duration>();
  var selectedDate = Rxn<DateTime>();

//////////   CREATE trip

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
    if (selectedDate.value != null && selectedDuration.value != null) {
      DateTime fullDateTime = selectedDate.value!.add(selectedDuration.value!);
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
    if (googleMapViewController.startSelectedLocation.value != null) {
      startingPointLatitude.value =
          googleMapViewController.startSelectedLocation.value!.latitude;
      startingPointLongitude.value =
          googleMapViewController.startSelectedLocation.value!.longitude;
    }

    if (googleMapViewController.endSelectedLocation.value != null) {
      arrivalPointLatitude.value =
          googleMapViewController.endSelectedLocation.value!.latitude;
      arrivalPointLongitude.value =
          googleMapViewController.endSelectedLocation.value!.longitude;
    }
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
            print(
                'this is meta lastPage: ${fetchedtripList()?.meta?.lastPage}');
            currentPagetrip++;
            fetchtrips();
          }
        }
      }
    });
  }

  Rx<PaginationModel<TripModel>?> fetchedtripList =
      PaginationModel<TripModel>().obs;

  Future<void> fetchtrips() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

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
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedtripList()?.data?.addAll(trip.data ?? []);
          fetchedtripList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }


   RxBool onLoadingSubmitTrip = false.obs;

  Future<void> submitTrip() async {
    TripProvider()
        .submitTrip(
      startingWilayaId: googleMapViewController.startWilayaCode.value,
      arrivalWilayaId: googleMapViewController.endWilayaCode.value,
      // startingWilayaId: startingWilayaId.value,
      // arrivalWilayaId: arrivalWilayaId.value,
      startingPointLongitude:
          googleMapViewController.startSelectedLocation.value!.latitude,
      startingPointLatitude:
          googleMapViewController.startSelectedLocation.value!.longitude,
      arrivalPointLongitude:
          googleMapViewController.endSelectedLocation.value!.latitude,
      arrivalPointLatitude:
          googleMapViewController.endSelectedLocation.value!.longitude,
      distance: googleMapViewController.distance.value,
      // startsAt: "2025-02-27 10:10:10",
      startsAt: startsAt.value,
      onLoading: () => onLoadingSubmitTrip(true),
      onFinal: () => onLoadingSubmitTrip(false),
    )
        .then((value) {
      if (value) {
        print('trip Created Successfully');
        Get.dialog(
          SubmitSuccessDialog(
            successText: 'trip created successfully',
          ),
          barrierDismissible: false,
        ).then((_) {
          // This will execute after the dialog is dismissed
          Get.offAll(MainPage());
        });
      }
    });
  }
}
