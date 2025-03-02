import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/providers/A%20driver/order_provider.dart';
import 'package:raynaa_app/app/providers/A%20renter/renter_shipment_provider.dart';
import 'package:raynaa_app/main_page.dart';

class RenterShipmentController extends GetxController {
  GoogleMapViewController googleMapViewController =
      Get.put(GoogleMapViewController());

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
    ShipmentScroll();
    updateStartsAt();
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

  var selectedDuration = Rxn<Duration>();
  var selectedDate = Rxn<DateTime>();
  var shipmentId = RxnInt();
  var shipmentTypeId = RxnInt();
  var truckTypeId = RxnInt();
  var startingWilayaId = RxnInt();
  var arrivalWilayaId = RxnInt();
  var startingPointLongitude = RxnDouble();
  var startingPointLatitude = RxnDouble();
  var arrivalPointLongitude = RxnDouble();
  var arrivalPointLatitude = RxnDouble();
  var distance = RxnDouble();
  var startsAt = RxnString();
  RxBool onLoadingSubmitshipment = false.obs;

  Future<void> submitshipment() async {
    RenterShipmentProvider()
        .submitShipmentRenter(
      shipmentTypeId: shipmentTypeId.value,
      truckTypeId: truckTypeId.value,
      startingWilayaId: startingWilayaId.value,
      arrivalWilayaId: arrivalWilayaId.value,
      startingPointLongitude: startingPointLongitude.value,
      startingPointLatitude: startingPointLatitude.value,
      arrivalPointLongitude: arrivalPointLongitude.value,
      arrivalPointLatitude: arrivalPointLatitude.value,
      distance: distance.value,
      startsAt: startsAt.value,
      onLoading: () => onLoadingSubmitshipment(true),
      onFinal: () => onLoadingSubmitshipment(false),
    )
        .then((value) {
      if (value) {
        print('shipment Created Successfully');
        Get.dialog(
          SubmitSuccessDialog(
            successText: 'shipment created successfully',
          ),
          barrierDismissible: false,
        ).then((_) {
          // This will execute after the dialog is dismissed
          Get.offAll(MainPage());
        });
      }
    });
  }

  var currentPageShipment = 1;
  RxBool onLoadingShipment = false.obs;
  ScrollController ShipmentScrollController = ScrollController();

  void ShipmentScroll() {
    ShipmentScrollController.addListener(() {
      double maxScroll = ShipmentScrollController.position.maxScrollExtent;
      if (ShipmentScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingShipment()) {
          if (currentPageShipment <
              (fetchedShipmentList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageShipment');
            print(
                'this is meta lastPage: ${fetchedShipmentList()?.meta?.lastPage}');
            currentPageShipment++;
            fetchShipments();
          }
        }
      }
    });
  }

  Rx<PaginationModel<ShipmentModel>?> fetchedShipmentList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchShipments() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Shipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .fetchShipmentListRenter(
      page: currentPageShipment,
      onLoading: () => onLoadingShipment(true),
      onFinal: () => onLoadingShipment(false),
    )
        .then((Shipment) {
      if (Shipment != null) {
        if (currentPageShipment == 1) {
          fetchedShipmentList(Shipment);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedShipmentList()?.data?.addAll(Shipment.data ?? []);
          fetchedShipmentList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }
  /////////////////////////////
  ///
  // RxBool onLoadingLinkShipmentWithTrip = false.obs;

  // Future<void> LinkShipmentWithTrip({required int TripId}) async {
  //   RenterShipmentProvider()
  //       .LinkShipmentWithTrip(
  //     TripId: TripId,
  //     onLoading: () => onLoadingSubmitshipment(true),
  //     onFinal: () => onLoadingSubmitshipment(false),
  //   )
  //       .then((value) {
  //     if (value) {
  //       print('shipment Linled Successfully');
  //       Get.dialog(
  //         SubmitSuccessDialog(
  //           successText: 'shipment Linked successfully',
  //         ),
  //         barrierDismissible: false,
  //       ).then((_) {
  //         // This will execute after the dialog is dismissed
  //       });
  //     }
  //   });
  // }
}
