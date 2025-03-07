import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/providers/A%20driver/order_provider.dart';
import 'package:raynaa_app/app/providers/A%20driver/trip_provider.dart';
import 'package:raynaa_app/main_page.dart';

class OrderController extends GetxController {
  var tripId = RxnInt();
  var shipmentId = RxnInt();

  @override
  void onInit() {
    super.onInit();

    tripOrderScroll();
  }

  /////////////////// My trip Fetch ///////////////////////////
  ///

  var currentPageTripOrder = 1;
  RxBool onLoadingTripOrder = false.obs;
  ScrollController tripOrderScrollController = ScrollController();

  void tripOrderScroll() {
    tripOrderScrollController.addListener(() {
      double maxScroll = tripOrderScrollController.position.maxScrollExtent;
      if (tripOrderScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingTripOrder()) {
          if (currentPageTripOrder <
              (fetchedTripOrderList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageTripOrder');
            print(
                'this is meta lastPage: ${fetchedTripOrderList()?.meta?.lastPage}');
            currentPageTripOrder++;
            fetchTripOrder(tripId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<ShipmentModel>?> fetchedTripOrderList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchTripOrder(int tripId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchTripOrderList(
      tripId: tripId,
      page: currentPageTripOrder,
      onLoading: () => onLoadingTripOrder(true),
      onFinal: () => onLoadingTripOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageTripOrder == 1) {
          fetchedTripOrderList(shipment);
          print('api Trips are fetched');
        } else {
          fetchedTripOrderList()?.data?.addAll(shipment.data ?? []);
          fetchedTripOrderList.refresh();
        }
      } else {
        print('api no trips found');
      }
    });
  }

////////////////////// Trip Submit //////////////////////////

  RxBool onLoadingSubmitTrip = false.obs;

  Future<void> submitOrder() async {
    onLoadingSubmitTrip(true);

    OrderProvider()
        .submitOrder(
      shipmentId: shipmentId.value,
      tripId: tripId.value,
      onLoading: () => onLoadingSubmitTrip(true),
      onFinal: () => onLoadingSubmitTrip(false),
    )
        .then((value) {
      if (value) {
        print('trip Created Successfully');
        currentPageTripOrder = 1;
        fetchTripOrder(tripId.value!);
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

  /////////////////// SHIPMENT ORDER LOGIC /////////////////////////////////

  var currentPageShipmentOrder = 1;
  RxBool onLoadingShipmentOrder = false.obs;
  ScrollController shipmentOrderScrollController = ScrollController();

  void shipmentOrderScroll() {
    shipmentOrderScrollController.addListener(() {
      double maxScroll = shipmentOrderScrollController.position.maxScrollExtent;
      if (shipmentOrderScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingShipmentOrder()) {
          if (currentPageShipmentOrder <
              (fetchedShipmentOrderList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageShipmentOrder');
            print(
                'this is meta lastPage: ${fetchedShipmentOrderList()?.meta?.lastPage}');
            currentPageShipmentOrder++;
            fetchShipmentOrder(shipmentId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<OrderModel>?> fetchedShipmentOrderList =
      PaginationModel<OrderModel>().obs;

  Future<void> fetchShipmentOrder(int shipmentId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading shipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchShipmentOrderList(
      shipmentId: shipmentId,
      page: currentPageShipmentOrder,
      onLoading: () => onLoadingShipmentOrder(true),
      onFinal: () => onLoadingShipmentOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageShipmentOrder == 1) {
          fetchedShipmentOrderList(shipment);
          print('api Shipments are fetched');
        } else {
          fetchedShipmentOrderList()?.data?.addAll(shipment.data ?? []);
          fetchedShipmentOrderList.refresh();
        }
      } else {
        print('api no shipments found');
      }
    });
  }

////////////////////// Shipment Submit //////////////////////////

  RxBool onLoadingSubmitShipment = false.obs;
}
