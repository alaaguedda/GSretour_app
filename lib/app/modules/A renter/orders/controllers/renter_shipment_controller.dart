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
  var selectedDuration = Rxn<Duration>();
  var selectedDate = Rxn<DateTime>();

//////////   CREATE shipment

  var shipmentId = RxnInt();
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
ShipmentScroll();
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

  RxBool onLoadingSubmitshipment = false.obs;

  Future<void> submitshipment() async {
    ShipmentProvider()
        .submitShipment(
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

  /////////////////////////////
  ///
  RxBool onLoadingLinkShipmentWithTrip = false.obs;

  Future<void> LinkShipmentWithTrip({required int TripId}) async {
    RenterShipmentProvider()
        .LinkShipmentWithTrip(
      TripId: TripId,
      onLoading: () => onLoadingSubmitshipment(true),
      onFinal: () => onLoadingSubmitshipment(false),
    )
        .then((value) {
      if (value) {
        print('shipment Linled Successfully');
        Get.dialog(
          SubmitSuccessDialog(
            successText: 'shipment Linked successfully',
          ),
          barrierDismissible: false,
        ).then((_) {
          // This will execute after the dialog is dismissed
        });
      }
    });
  }
}
