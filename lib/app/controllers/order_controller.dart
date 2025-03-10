import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/others/success_sheet.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';
import 'package:raynaa_app/app/providers/A%20driver/order_provider.dart';
import 'package:raynaa_app/app/providers/A%20driver/trip_provider.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';
import 'package:flutter/services.dart';

class OrderController extends GetxController {
  var tripId = RxnInt();
  var shipmentId = RxnInt();
  var selectedTripId = RxnInt(); // Track the selected trip ID
  var selectedShipmentId = RxnInt(); // Track the selected trip ID
  var selectedOrderId = RxnInt(); // Track the selected trip ID

  @override
  void onInit() {
    super.onInit();
    tripAcceptedOrderScroll();
    tripPendingOrderScroll();
  }

  /////////////////// My trip Fetch ///////////////////////////
  ///

  var currentPageTripPendingOrder = 1;
  RxBool onLoadingTripPendingOrder = false.obs;
  ScrollController tripPendingOrderScrollController = ScrollController();

  void tripPendingOrderScroll() {
    tripPendingOrderScrollController.addListener(() {
      double maxScroll =
          tripPendingOrderScrollController.position.maxScrollExtent;
      if (tripPendingOrderScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingTripPendingOrder()) {
          if (currentPageTripPendingOrder <
              (fetchedTripPendingOrderList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageTripPendingOrder');
            print(
                'this is meta lastPage: ${fetchedTripPendingOrderList()?.meta?.lastPage}');
            currentPageTripPendingOrder++;
            fetchTripPendingOrder(tripId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<OrderModel>?> fetchedTripPendingOrderList =
      PaginationModel<OrderModel>().obs;

  Future<void> fetchTripPendingOrder(int tripId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchTripPendingOrderList(
      tripId: tripId,
      page: currentPageTripPendingOrder,
      onLoading: () => onLoadingTripPendingOrder(true),
      onFinal: () => onLoadingTripPendingOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageTripPendingOrder == 1) {
          fetchedTripPendingOrderList(shipment);
          print('api Trips are fetched');
        } else {
          fetchedTripPendingOrderList()?.data?.addAll(shipment.data ?? []);
          fetchedTripPendingOrderList.refresh();
        }
      } else {
        print('api no trips found');
      }
    });
  }

  ////////////////// FETCH ACCEPTED ORDER //////////////////////////

  var currentPageTripAcceptedOrder = 1;
  RxBool onLoadingTripAcceptedOrder = false.obs;
  ScrollController tripAcceptedOrderScrollController = ScrollController();

  void tripAcceptedOrderScroll() {
    tripAcceptedOrderScrollController.addListener(() {
      double maxScroll =
          tripAcceptedOrderScrollController.position.maxScrollExtent;
      if (tripAcceptedOrderScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingTripAcceptedOrder()) {
          if (currentPageTripAcceptedOrder <
              (fetchedTripAcceptedOrderList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageTripAcceptedOrder');
            print(
                'this is meta lastPage: ${fetchedTripAcceptedOrderList()?.meta?.lastPage}');
            currentPageTripAcceptedOrder++;
            fetchTripAcceptedOrder(tripId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<ShipmentModel>?> fetchedTripAcceptedOrderList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchTripAcceptedOrder(int tripId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading accepted trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchTripAcceptedOrderList(
      tripId: tripId,
      page: currentPageTripAcceptedOrder,
      onLoading: () => onLoadingTripAcceptedOrder(true),
      onFinal: () => onLoadingTripAcceptedOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageTripAcceptedOrder == 1) {
          fetchedTripAcceptedOrderList(shipment);
          print('api Accepted Trips are fetched');
        } else {
          fetchedTripAcceptedOrderList()?.data?.addAll(shipment.data ?? []);
          fetchedTripAcceptedOrderList.refresh();
        }
      } else {
        print('api no accepted trips found');
      }
    });
  }

////////////////////// Order Submit //////////////////////////

  RxBool onLoadingSubmitOrder = false.obs;

  Future<void> submitOrder(BuildContext context) async {
    onLoadingSubmitOrder(true);

    OrderProvider()
        .submitOrder(
      shipmentId: shipmentId.value,
      tripId: tripId.value,
      onLoading: () => onLoadingSubmitOrder(true),
      onFinal: () => onLoadingSubmitOrder(false),
    )
        .then((value) {
      if (value) {
        print('order Created Successfully');
        
        SuccessSheet.show(context);
      }
    });
  }

  ////////////////////// Trip Submit //////////////////////////

  RxBool onLoadingUpdateOrder = false.obs;

  Future<void> updateOrder(
      BuildContext context, int orderId, String status) async {
    onLoadingUpdateOrder(true);

    OrderProvider()
        .UpdateOrder(
      orderId: orderId,
      status: status,
      onLoading: () => onLoadingUpdateOrder(true),
      onFinal: () => onLoadingUpdateOrder(false),
    )
        .then((value) {
      if (value) {
        print('Order Updated Successfully');
        Get.back();

        SuccessSheet.show(context);
      }
    });
  }

  /////////////////// SHIPMENT ORDER LOGIC /////////////////////////////////

  var currentPageShipmentPendingOrder = 1;
  RxBool onLoadingShipmentPendingOrder = false.obs;
  ScrollController shipmentPendingOrderScrollController = ScrollController();

  void shipmentPendingOrderScroll() {
    shipmentPendingOrderScrollController.addListener(() {
      double maxScroll =
          shipmentPendingOrderScrollController.position.maxScrollExtent;
      if (shipmentPendingOrderScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingShipmentPendingOrder()) {
          if (currentPageShipmentPendingOrder <
              (fetchedShipmentPendingOrderList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageShipmentPendingOrder');
            print(
                'this is meta lastPage: ${fetchedShipmentPendingOrderList()?.meta?.lastPage}');
            currentPageShipmentPendingOrder++;
            fetchShipmentPendingOrder(shipmentId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<OrderModel>?> fetchedShipmentPendingOrderList =
      PaginationModel<OrderModel>().obs;

  Future<void> fetchShipmentPendingOrder(int shipmentId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading shipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchShipmentPendingOrderList(
      shipmentId: shipmentId,
      page: currentPageShipmentPendingOrder,
      onLoading: () => onLoadingShipmentPendingOrder(true),
      onFinal: () => onLoadingShipmentPendingOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageShipmentPendingOrder == 1) {
          fetchedShipmentPendingOrderList(shipment);
          print('api Shipments are fetched');
        } else {
          fetchedShipmentPendingOrderList()?.data?.addAll(shipment.data ?? []);
          fetchedShipmentPendingOrderList.refresh();
        }
      } else {
        print('api no shipments found');
      }
    });
  }

////////////////////// Shipment Submit //////////////////////////
}
