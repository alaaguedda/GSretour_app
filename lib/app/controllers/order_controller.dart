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
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/providers/A%20driver/order_provider.dart';
import 'package:raynaa_app/app/providers/A%20driver/trip_provider.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class OrderController extends GetxController {
  var tripId = RxnInt();
  var shipmentId = RxnInt();
  var selectedTripId = RxnInt(); // Track the selected trip ID
  var selectedOrderId = RxnInt(); // Track the selected trip ID

  @override
  void onInit() {
    super.onInit();
tripAcceptedOrderScroll();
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

  Rx<PaginationModel<OrderModel>?> fetchedTripOrderList =
      PaginationModel<OrderModel>().obs;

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


  ////////////////// FETCH ACCEPTED ORDER //////////////////////////

var currentPageTripAcceptedOrder = 1;
RxBool onLoadingTripAcceptedOrder = false.obs;
ScrollController tripAcceptedOrderScrollController = ScrollController();

void tripAcceptedOrderScroll() {
  tripAcceptedOrderScrollController.addListener(() {
    double maxScroll = tripAcceptedOrderScrollController.position.maxScrollExtent;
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

Rx<PaginationModel<OrderModel>?> fetchedTripAcceptedOrderList =
    PaginationModel<OrderModel>().obs;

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



////////////////////// Trip Submit //////////////////////////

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

Future<void> updateOrder(BuildContext context,int orderId,String status) async {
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
