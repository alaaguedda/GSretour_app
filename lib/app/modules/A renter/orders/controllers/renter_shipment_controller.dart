import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/renter_main_page.dart';
import 'package:raynaa_app/app/providers/A%20driver/order_provider.dart';
import 'package:raynaa_app/app/providers/A%20renter/renter_shipment_provider.dart';
import 'package:raynaa_app/main_page.dart';

class RenterShipmentController extends GetxController {
  GoogleMapViewController googleMapViewController =
      Get.put(GoogleMapViewController());

  void updateShippingDate() {
    if (selectedDate.value != null) {
      DateTime fullDateTime = selectedDate.value!;
      shippingDate.value = DateFormat('yyyy-MM-dd').format(fullDateTime);
    } else {
      shippingDate.value = null; // Ensure it's null if any value is missing
    }
  }

  @override
  void onInit() {
    super.onInit();
    ShipmentScroll();
    updateShippingDate();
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
    ever(googleMapViewController.price, (prix) {
      price.value = prix;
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
  var shippingDate = RxnString();
  var price = RxnDouble();
  var waitingHours = RxnInt();
  var weight  = RxnInt();
  RxBool onLoadingSubmitshipment = false.obs;

  Future<void> submitshipment() async {
    
    RenterShipmentProvider()
        .submitShipmentRenter(
      shipmentTypeId: shipmentTypeId.value,//
      truckTypeId: truckTypeId.value,//
      startingWilayaId: startingWilayaId.value,//
      arrivalWilayaId: arrivalWilayaId.value,//
      startingPointLongitude: startingPointLongitude.value,
      startingPointLatitude: startingPointLatitude.value,
      arrivalPointLongitude: arrivalPointLongitude.value,
      arrivalPointLatitude: arrivalPointLatitude.value,
      price: price.value,
      waitingHours: waitingHours.value,
      weight: weight.value,
      distance: distance.value,
      shippingDate: shippingDate.value,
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
          Get.offAll(RenterMainPage());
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

  //////////////////  FETCH SHIPMENT TYPE ///////////////////
  ///
  var currentPageShipmentType = 1;
  RxBool onLoadingShipmentType = false.obs;
  ScrollController ShipmentTypeScrollController = ScrollController();

  void ShipmentTypeScroll() {
    ShipmentTypeScrollController.addListener(() {
      double maxScroll = ShipmentTypeScrollController.position.maxScrollExtent;
      if (ShipmentTypeScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingShipmentType()) {
          if (currentPageShipmentType <
              (fetchedShipmentTypeList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageShipmentType');
            print(
                'this is meta lastPage: ${fetchedShipmentTypeList()?.meta?.lastPage}');
            currentPageShipmentType++;
            fetchShipmentTypes();
          }
        }
      }
    });
  }

  var chosenShipmentTypeName = RxnString();
  Rx<PaginationModel<ShipmentTypeModel>?> fetchedShipmentTypeList =
      PaginationModel<ShipmentTypeModel>().obs;

  Future<void> fetchShipmentTypes() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading ShipmentTypes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .fetchShipmentType(
      
      page: currentPageShipmentType,
      onLoading: () => onLoadingShipmentType(true),
      onFinal: () => onLoadingShipmentType(false),
    )
        .then((shipmentType) {
      if (shipmentType != null) {
        if (currentPageShipmentType == 1) {
          // Reset the list when refreshing (only the first time)
          fetchedShipmentTypeList(shipmentType);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          // Append the new data for pagination
          fetchedShipmentTypeList()?.data?.addAll(shipmentType.data ?? []);
          fetchedShipmentTypeList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

  ///
  ///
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
